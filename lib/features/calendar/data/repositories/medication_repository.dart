// lib/features/calendar/data/repositories/medication_repository.dart

import 'dart:async';
import 'package:app/features/calendar/data/datasources/remote/firebase_medication_datasource.dart';
import 'package:app/features/calendar/data/datasources/local/medication_local_datasource.dart';
import 'package:app/features/calendar/data/models/medication_model.dart';
import 'package:rxdart/rxdart.dart';

/// Repository with dual-source pattern (Local + Remote)
///
/// Strategy:
/// - Reads: Local-first (fast) → Fallback to Firebase if empty
/// - Writes: Firebase (source of truth) → Update local cache
/// - Streams: Merge Firebase stream with local cache for offline-first UX
///
/// IMPORTANT: Call dispose() when repository is no longer needed to prevent memory leaks
class MedicationRepository {
  final FirebaseMedicationDatasource _remoteDataSource;
  final MedicationLocalDataSource _localDataSource;
  final List<StreamSubscription> _subscriptions = [];

  MedicationRepository({
    required FirebaseMedicationDatasource remoteDataSource,
    required MedicationLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  /// Create a new medication
  /// Returns the generated medication ID
  ///
  /// Flow: Write to Firebase → Update local cache
  Future<String> createMedication(Medication medication) async {
    // 1. Create in Firebase (source of truth)
    final medicationId = await _remoteDataSource.createMedication(medication);

    // 2. Cache locally for offline access
    final medicationWithId = medication.copyWith(id: medicationId);
    await _localDataSource.saveMedication(medicationWithId);

    return medicationId;
  }

  /// Update an existing medication
  ///
  /// Flow: Write to Firebase → Update local cache
  Future<void> updateMedication(Medication medication) async {
    // 1. Update in Firebase
    await _remoteDataSource.updateMedication(medication);

    // 2. Update local cache
    await _localDataSource.saveMedication(medication);
  }

  /// Delete a medication (soft delete)
  ///
  /// Flow: Delete in Firebase → Update local cache
  Future<void> deleteMedication(String medicationId) async {
    // 1. Soft delete in Firebase
    await _remoteDataSource.deleteMedication(medicationId);

    // 2. Soft delete in local cache
    await _localDataSource.deleteMedication(medicationId);
  }

  /// Get all active medications for a group
  ///
  /// Returns a stream that:
  /// 1. Emits local data immediately (fast, works offline)
  /// 2. Listens to Firebase for real-time updates
  /// 3. Updates local cache when Firebase emits new data
  Stream<List<Medication>> getMedicationsByGroup(String groupId) {
    // Firebase stream (real-time updates)
    final remoteStream = _remoteDataSource.getMedicationsByGroup(groupId);

    // Local stream (offline-first)
    final localStream = _localDataSource.watchMedicationsByGroup(groupId);

    // Update local cache when Firebase emits (store subscription for cleanup)
    final syncSubscription = remoteStream.listen((remoteMedications) {
      for (final medication in remoteMedications) {
        _localDataSource.saveMedication(medication);
      }
    });
    _subscriptions.add(syncSubscription);

    // Start with local data, then switch to Firebase when available
    return Rx.concat([
      localStream.take(1), // Emit local data immediately
      remoteStream, // Then stream from Firebase
    ]).distinct((prev, next) {
      // Avoid duplicate emissions - compare by ID and basic fields
      if (prev.length != next.length) return false;

      // Create hash of IDs and key fields for comparison
      String hash(List<Medication> list) {
        return list.map((m) => '${m.id}_${m.name}_${m.isActive}').join('|');
      }

      return hash(prev) == hash(next);
    });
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

  /// Get a single medication by id
  ///
  /// Strategy: Try local first (fast), fallback to Firebase
  Future<Medication?> getMedicationById(String medicationId) async {
    // 1. Try local cache first (fast)
    final localMedication = await _localDataSource.getMedicationById(medicationId);

    if (localMedication != null) {
      return localMedication;
    }

    // 2. If not in cache, fetch from Firebase
    final remoteMedication = await _remoteDataSource.getMedicationById(medicationId);

    // 3. Cache for next time
    if (remoteMedication != null) {
      await _localDataSource.saveMedication(remoteMedication);
    }

    return remoteMedication;
  }
}
