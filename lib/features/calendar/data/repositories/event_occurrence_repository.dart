// lib/features/calendar/data/repositories/event_occurrence_repository.dart

import 'dart:async';
import 'package:app/features/calendar/data/models/event_occurrence_model.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'package:app/features/calendar/data/datasources/remote/firebase_event_occurrence_datasource.dart';
import 'package:app/features/calendar/data/datasources/local/event_local_datasource.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rxdart/rxdart.dart';

/// Repository with dual-source pattern for Event Occurrences
///
/// IMPORTANT: Call dispose() when repository is no longer needed to prevent memory leaks
class EventOccurrenceRepository {
  final FirebaseEventOccurrenceDatasource _remoteDataSource;
  final EventLocalDataSource _localDataSource;
  final List<StreamSubscription> _subscriptions = [];

  EventOccurrenceRepository({
    FirebaseEventOccurrenceDatasource? remoteDataSource,
    required EventLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource ?? FirebaseEventOccurrenceDatasource(),
        _localDataSource = localDataSource;

  Stream<List<EventOccurrence>> getOccurrencesByGroupAndDate(
    String groupId,
    DateTime date,
  ) {
    final remoteStream = _remoteDataSource.getOccurrencesByGroupAndDate(groupId, date);
    final localStream = _localDataSource.watchEventOccurrencesByGroupAndDate(
      groupId: groupId,
      date: date,
    );

    // Sync remote to local (store subscription for cleanup)
    final syncSubscription = remoteStream.listen((remoteOccurrences) {
      _localDataSource.batchSaveEventOccurrences(remoteOccurrences);
    });
    _subscriptions.add(syncSubscription);

    return Rx.concat([
      localStream.take(1),
      remoteStream,
    ]).distinct((prev, next) {
      if (prev.length != next.length) return false;
      String hash(List<EventOccurrence> list) => list.map((o) => '${o.occurrenceId}_${o.status.name}').join('|');
      return hash(prev) == hash(next);
    });
  }

  Future<EventOccurrence?> getOccurrenceById(String occurrenceId) async {
    final localOccurrence = await _localDataSource.getEventOccurrenceById(occurrenceId);
    if (localOccurrence != null) return localOccurrence;

    final remoteOccurrence = await _remoteDataSource.getOccurrenceById(occurrenceId);
    if (remoteOccurrence != null) {
      await _localDataSource.saveEventOccurrence(remoteOccurrence);
    }
    return remoteOccurrence;
  }

  /// Mark event occurrence as completed (with optimistic update)
  Future<void> markAsCompleted({
    required String occurrenceId,
    required Timestamp completedAt,
    required String userId,
    required String userName,
  }) async {
    // 1. Get current state for potential rollback
    final originalOccurrence = await _localDataSource.getEventOccurrenceById(occurrenceId);

    if (originalOccurrence == null) {
      throw Exception('Event occurrence $occurrenceId not found in local cache');
    }

    // 2. OPTIMISTIC UPDATE: Update local FIRST (instant UI feedback)
    final confirmation = OccurrenceConfirmation(
      userId: userId,
      userName: userName,
      confirmedAt: completedAt,
    );
    final optimisticOccurrence = originalOccurrence.copyWith(
      status: OccurrenceStatus.taken,
      completedAt: completedAt,
      confirmations: [...originalOccurrence.confirmations, confirmation],
    );
    await _localDataSource.saveEventOccurrence(optimisticOccurrence);

    // 3. Sync to Firebase (with error handling and rollback)
    try {
      await _remoteDataSource.markAsCompleted(
        occurrenceId: occurrenceId,
        completedAt: completedAt,
        userId: userId,
        userName: userName,
      );
    } catch (e) {
      // ROLLBACK: Restore original state on Firebase error
      print('❌ Failed to sync markAsCompleted to Firebase: $e');
      print('   Rolling back to original state');
      await _localDataSource.saveEventOccurrence(originalOccurrence);
      rethrow;
    }
  }

  /// Cancel event occurrence (with optimistic update)
  Future<void> cancelOccurrence({
    required String occurrenceId,
    required OccurrenceCancellation cancellation,
  }) async {
    // 1. Get current state for potential rollback
    final originalOccurrence = await _localDataSource.getEventOccurrenceById(occurrenceId);

    if (originalOccurrence == null) {
      throw Exception('Event occurrence $occurrenceId not found in local cache');
    }

    // 2. OPTIMISTIC UPDATE: Update local FIRST (instant UI feedback)
    final optimisticOccurrence = originalOccurrence.copyWith(
      status: OccurrenceStatus.cancelled,
      cancellation: cancellation,
    );
    await _localDataSource.saveEventOccurrence(optimisticOccurrence);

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
      await _localDataSource.saveEventOccurrence(originalOccurrence);
      rethrow;
    }
  }

  /// Reschedule event occurrence (with optimistic update)
  Future<void> rescheduleOccurrence({
    required String occurrenceId,
    required EventOccurrenceReschedule reschedule,
  }) async {
    // 1. Get current state for potential rollback
    final originalOccurrence = await _localDataSource.getEventOccurrenceById(occurrenceId);

    if (originalOccurrence == null) {
      throw Exception('Event occurrence $occurrenceId not found in local cache');
    }

    // 2. OPTIMISTIC UPDATE: Update local FIRST (instant UI feedback)
    final optimisticOccurrence = originalOccurrence.copyWith(
      reschedule: reschedule,
    );
    await _localDataSource.saveEventOccurrence(optimisticOccurrence);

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
      await _localDataSource.saveEventOccurrence(originalOccurrence);
      rethrow;
    }
  }

  Stream<List<EventOccurrence>> getOccurrencesByEvent(String eventId) {
    final remoteStream = _remoteDataSource.getOccurrencesByEvent(eventId);

    final syncSubscription = remoteStream.listen((occurrences) {
      _localDataSource.batchSaveEventOccurrences(occurrences);
    });
    _subscriptions.add(syncSubscription);

    return remoteStream;
  }

  /// Dispose of all resources to prevent memory leaks
  void dispose() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    _subscriptions.clear();
  }
}
