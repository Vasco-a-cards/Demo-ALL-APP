// lib/features/calendar/data/repositories/occurrence_repository.dart

import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/datasources/remote/firebase_occurrence_datasource.dart';
import 'package:app/features/calendar/data/datasources/local/medication_local_datasource.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'package:rxdart/rxdart.dart';

/// Repository with dual-source pattern for Medication Occurrences
///
/// Strategy:
/// - Reads: Local-first → Firebase real-time updates
/// - Writes: Firebase → Update local cache
/// - Multi-user sync: Firebase streams automatically update all devices
///
/// IMPORTANT: Call dispose() when repository is no longer needed to prevent memory leaks
class OccurrenceRepository {
  final FirebaseOccurrenceDatasource _remoteDataSource;
  final MedicationLocalDataSource _localDataSource;
  final List<StreamSubscription> _subscriptions = [];

  OccurrenceRepository({
    required FirebaseOccurrenceDatasource remoteDataSource,
    required MedicationLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  /// Get occurrences for a specific group and date
  ///
  /// Returns a stream that:
  /// 1. Emits local data immediately
  /// 2. Syncs with Firebase real-time updates
  Stream<List<MedicationOccurrence>> getOccurrencesByGroupAndDate({
    required String groupId,
    required DateTime date,
  }) {
    // Firebase stream (real-time updates)
    final remoteStream = _remoteDataSource.getOccurrencesByGroupAndDate(
      groupId: groupId,
      date: date,
    );

    // Local stream (offline-first)
    final localStream = _localDataSource.watchMedicationOccurrencesByGroupAndDate(
      groupId: groupId,
      date: date,
    );

    // Update local cache when Firebase emits (store subscription for cleanup)
    final syncSubscription = remoteStream.listen((remoteOccurrences) {
      _localDataSource.batchSaveMedicationOccurrences(remoteOccurrences);
    });
    _subscriptions.add(syncSubscription);

    // Start with local data, then switch to Firebase when available
    return Rx.concat([
      localStream.take(1), // Emit local data immediately
      remoteStream, // Then stream from Firebase
    ]).distinct((prev, next) {
      if (prev.length != next.length) return false;

      // Create hash for better comparison
      String hash(List<MedicationOccurrence> list) {
        return list.map((o) => '${o.occurrenceId}_${o.status.name}').join('|');
      }

      return hash(prev) == hash(next);
    });
  }

  /// Mark an occurrence as taken (with optimistic update)
  /// [takenAt] defaults to [confirmedAt] if not provided
  ///
  /// Flow: Update local FIRST (instant UI) → Firebase (with rollback on error)
  Future<void> markAsTaken({
    required String occurrenceId,
    Timestamp? takenAt,
  }) async {
    final confirmedAt = Timestamp.now();
    final effectiveTakenAt = takenAt ?? confirmedAt;

    // 1. Get current state for potential rollback
    final originalOccurrence = await _localDataSource.getMedicationOccurrenceById(occurrenceId);

    if (originalOccurrence == null) {
      throw Exception('Occurrence $occurrenceId not found in local cache');
    }

    // 2. OPTIMISTIC UPDATE: Update local FIRST (instant UI feedback)
    final optimisticOccurrence = originalOccurrence.copyWith(
      status: OccurrenceStatus.taken,
      confirmedAt: confirmedAt,
      takenAt: effectiveTakenAt,
    );
    await _localDataSource.saveMedicationOccurrence(optimisticOccurrence);

    // 3. Sync to Firebase (with error handling and rollback)
    try {
      await _remoteDataSource.markAsTaken(
        occurrenceId: occurrenceId,
        confirmedAt: confirmedAt,
        takenAt: effectiveTakenAt,
      );
    } catch (e) {
      // ROLLBACK: Restore original state on Firebase error
      print('❌ Failed to sync markAsTaken to Firebase: $e');
      print('   Rolling back to original state');
      await _localDataSource.saveMedicationOccurrence(originalOccurrence);
      rethrow; // Propagate error to UI
    }
  }

  /// Mark an occurrence as skipped (with optimistic update)
  ///
  /// Flow: Update local FIRST (instant UI) → Firebase (with rollback on error)
  Future<void> markAsSkipped({
    required String occurrenceId,
  }) async {
    final confirmedAt = Timestamp.now();

    // 1. Get current state for potential rollback
    final originalOccurrence = await _localDataSource.getMedicationOccurrenceById(occurrenceId);

    if (originalOccurrence == null) {
      throw Exception('Occurrence $occurrenceId not found in local cache');
    }

    // 2. OPTIMISTIC UPDATE: Update local FIRST (instant UI feedback)
    final optimisticOccurrence = originalOccurrence.copyWith(
      status: OccurrenceStatus.skipped,
      confirmedAt: confirmedAt,
    );
    await _localDataSource.saveMedicationOccurrence(optimisticOccurrence);

    // 3. Sync to Firebase (with error handling and rollback)
    try {
      await _remoteDataSource.markAsSkipped(
        occurrenceId: occurrenceId,
        confirmedAt: confirmedAt,
      );
    } catch (e) {
      // ROLLBACK: Restore original state on Firebase error
      print('❌ Failed to sync markAsSkipped to Firebase: $e');
      print('   Rolling back to original state');
      await _localDataSource.saveMedicationOccurrence(originalOccurrence);
      rethrow; // Propagate error to UI
    }
  }

  /// Get a single occurrence by id
  ///
  /// Strategy: Try local first, fallback to Firebase
  Future<MedicationOccurrence?> getOccurrenceById(String occurrenceId) async {
    // 1. Try local cache first
    final localOccurrence = await _localDataSource.getMedicationOccurrenceById(occurrenceId);

    if (localOccurrence != null) {
      return localOccurrence;
    }

    // 2. If not in cache, fetch from Firebase
    final remoteOccurrence = await _remoteDataSource.getOccurrenceById(occurrenceId);

    // 3. Cache for next time
    if (remoteOccurrence != null) {
      await _localDataSource.saveMedicationOccurrence(remoteOccurrence);
    }

    return remoteOccurrence;
  }

  /// Stream a single occurrence by id with real-time updates
  Stream<MedicationOccurrence?> streamOccurrenceById(String occurrenceId) {
    // Firebase stream for real-time updates
    final remoteStream = _remoteDataSource.streamOccurrenceById(occurrenceId);

    // Update local cache when Firebase emits (store subscription for cleanup)
    final syncSubscription = remoteStream.listen((occurrence) {
      if (occurrence != null) {
        _localDataSource.saveMedicationOccurrence(occurrence);
      }
    });
    _subscriptions.add(syncSubscription);

    return remoteStream;
  }

  /// Add a confirmation to an occurrence (with optimistic update)
  ///
  /// Flow: Update local FIRST (instant UI) → Firebase (with rollback on error)
  Future<void> addConfirmation({
    required String occurrenceId,
    required OccurrenceConfirmation confirmation,
  }) async {
    // 1. Get current state for potential rollback
    final originalOccurrence = await _localDataSource.getMedicationOccurrenceById(occurrenceId);

    if (originalOccurrence == null) {
      throw Exception('Occurrence $occurrenceId not found in local cache');
    }

    // 2. OPTIMISTIC UPDATE: Update local FIRST (instant UI feedback)
    final updatedConfirmations = [...originalOccurrence.confirmations, confirmation];
    final optimisticOccurrence = originalOccurrence.copyWith(
      confirmations: updatedConfirmations,
    );
    await _localDataSource.saveMedicationOccurrence(optimisticOccurrence);

    // 3. Sync to Firebase (with error handling and rollback)
    try {
      await _remoteDataSource.addConfirmation(
        occurrenceId: occurrenceId,
        confirmation: confirmation,
      );
    } catch (e) {
      // ROLLBACK: Restore original state on Firebase error
      print('❌ Failed to sync addConfirmation to Firebase: $e');
      print('   Rolling back to original state');
      await _localDataSource.saveMedicationOccurrence(originalOccurrence);
      rethrow; // Propagate error to UI
    }
  }

  /// Cancel an occurrence with a reason (with optimistic update)
  ///
  /// Flow: Update local FIRST (instant UI) → Firebase (with rollback on error)
  Future<void> cancelOccurrence({
    required String occurrenceId,
    required OccurrenceCancellation cancellation,
  }) async {
    // 1. Get current state for potential rollback
    final originalOccurrence = await _localDataSource.getMedicationOccurrenceById(occurrenceId);

    if (originalOccurrence == null) {
      throw Exception('Occurrence $occurrenceId not found in local cache');
    }

    // 2. OPTIMISTIC UPDATE: Update local FIRST (instant UI feedback)
    final optimisticOccurrence = originalOccurrence.copyWith(
      status: OccurrenceStatus.cancelled,
      cancellation: cancellation,
    );
    await _localDataSource.saveMedicationOccurrence(optimisticOccurrence);

    // 3. Sync to Firebase (with error handling and rollback)
    try {
      await _remoteDataSource.cancelOccurrence(
        occurrenceId: occurrenceId,
        cancellation: cancellation,
      );
    } catch (e) {
      // ROLLBACK: Restore original state on Firebase error
      print('❌ Failed to sync cancelOccurrence to Firebase: $e');
      print('   Rolling back to original state');
      await _localDataSource.saveMedicationOccurrence(originalOccurrence);
      rethrow; // Propagate error to UI
    }
  }

  /// Reschedule an occurrence with new date/time/dosage/foodTiming (with optimistic update)
  ///
  /// Flow: Update local FIRST (instant UI) → Firebase (with rollback on error)
  Future<void> rescheduleOccurrence({
    required String occurrenceId,
    required OccurrenceReschedule reschedule,
  }) async {
    // 1. Get current state for potential rollback
    final originalOccurrence = await _localDataSource.getMedicationOccurrenceById(occurrenceId);

    if (originalOccurrence == null) {
      throw Exception('Occurrence $occurrenceId not found in local cache');
    }

    // 2. OPTIMISTIC UPDATE: Update local FIRST (instant UI feedback)
    // Note: status remains 'scheduled', the reschedule field indicates it's been rescheduled
    final optimisticOccurrence = originalOccurrence.copyWith(
      reschedule: reschedule,
    );
    await _localDataSource.saveMedicationOccurrence(optimisticOccurrence);

    // 3. Sync to Firebase (with error handling and rollback)
    try {
      await _remoteDataSource.rescheduleOccurrence(
        occurrenceId: occurrenceId,
        reschedule: reschedule,
      );
    } catch (e) {
      // ROLLBACK: Restore original state on Firebase error
      print('❌ Failed to sync rescheduleOccurrence to Firebase: $e');
      print('   Rolling back to original state');
      await _localDataSource.saveMedicationOccurrence(originalOccurrence);
      rethrow; // Propagate error to UI
    }
  }

  /// Get all occurrences for a specific medication
  Stream<List<MedicationOccurrence>> getOccurrencesByMedication(
    String medicationId,
  ) {
    // For now, only use Firebase stream as this is less commonly used
    // and filtering by medicationId in local DB would require additional index
    final remoteStream = _remoteDataSource.getOccurrencesByMedication(medicationId);

    // Still cache the results (store subscription for cleanup)
    final syncSubscription = remoteStream.listen((occurrences) {
      _localDataSource.batchSaveMedicationOccurrences(occurrences);
    });
    _subscriptions.add(syncSubscription);

    return remoteStream;
  }

  /// Dispose of all resources to prevent memory leaks
  ///
  /// IMPORTANT: Call this method when the repository is no longer needed
  /// (e.g., when disposing a Provider or closing a screen)
  void dispose() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    _subscriptions.clear();
  }
}