// lib/features/calendar/data/repositories/routine_occurrence_repository.dart

import 'dart:async';
import 'package:app/features/calendar/data/models/routine_occurrence_model.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'package:app/features/calendar/data/datasources/remote/firebase_routine_occurrence_datasource.dart';
import 'package:app/features/calendar/data/datasources/local/routine_local_datasource.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rxdart/rxdart.dart';

/// Repository with dual-source pattern for Routine Occurrences
///
/// IMPORTANT: Call dispose() when repository is no longer needed to prevent memory leaks
class RoutineOccurrenceRepository {
  final FirebaseRoutineOccurrenceDatasource _remoteDataSource;
  final RoutineLocalDataSource _localDataSource;
  final List<StreamSubscription> _subscriptions = [];

  RoutineOccurrenceRepository({
    FirebaseRoutineOccurrenceDatasource? remoteDataSource,
    required RoutineLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource ?? FirebaseRoutineOccurrenceDatasource(),
        _localDataSource = localDataSource;

  Stream<List<RoutineOccurrence>> getOccurrencesByGroupAndDate(
    String groupId,
    DateTime date,
  ) {
    final remoteStream = _remoteDataSource.getOccurrencesByGroupAndDate(groupId, date);
    final localStream = _localDataSource.watchRoutineOccurrencesByGroupAndDate(
      groupId: groupId,
      date: date,
    );

    final syncSubscription = remoteStream.listen((remoteOccurrences) {
      _localDataSource.batchSaveRoutineOccurrences(remoteOccurrences);
    });
    _subscriptions.add(syncSubscription);

    return Rx.concat([
      localStream.take(1),
      remoteStream,
    ]).distinct((prev, next) {
      if (prev.length != next.length) return false;
      String hash(List<RoutineOccurrence> list) => list.map((o) => '${o.occurrenceId}_${o.status.name}').join('|');
      return hash(prev) == hash(next);
    });
  }

  Future<RoutineOccurrence?> getOccurrenceById(String occurrenceId) async {
    final localOccurrence = await _localDataSource.getRoutineOccurrenceById(occurrenceId);
    if (localOccurrence != null) return localOccurrence;

    final remoteOccurrence = await _remoteDataSource.getOccurrenceById(occurrenceId);
    if (remoteOccurrence != null) {
      await _localDataSource.saveRoutineOccurrence(remoteOccurrence);
    }
    return remoteOccurrence;
  }

  /// Mark routine occurrence as completed (with optimistic update)
  Future<void> markAsCompleted({
    required String occurrenceId,
    required Timestamp completedAt,
    required String userId,
    required String userName,
  }) async {
    final originalOccurrence = await _localDataSource.getRoutineOccurrenceById(occurrenceId);

    if (originalOccurrence == null) {
      throw Exception('Routine occurrence $occurrenceId not found in local cache');
    }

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
    await _localDataSource.saveRoutineOccurrence(optimisticOccurrence);

    try {
      await _remoteDataSource.markAsCompleted(
        occurrenceId: occurrenceId,
        completedAt: completedAt,
        userId: userId,
        userName: userName,
      );
    } catch (e) {
      print('❌ Failed to sync markAsCompleted to Firebase: $e');
      print('   Rolling back to original state');
      await _localDataSource.saveRoutineOccurrence(originalOccurrence);
      rethrow;
    }
  }

  /// Cancel routine occurrence (with optimistic update)
  Future<void> cancelOccurrence({
    required String occurrenceId,
    required OccurrenceCancellation cancellation,
  }) async {
    final originalOccurrence = await _localDataSource.getRoutineOccurrenceById(occurrenceId);

    if (originalOccurrence == null) {
      throw Exception('Routine occurrence $occurrenceId not found in local cache');
    }

    final optimisticOccurrence = originalOccurrence.copyWith(
      status: OccurrenceStatus.cancelled,
      cancellation: cancellation,
    );
    await _localDataSource.saveRoutineOccurrence(optimisticOccurrence);

    try {
      await _remoteDataSource.cancelOccurrence(
        occurrenceId: occurrenceId,
        cancellation: cancellation,
      );
    } catch (e) {
      print('❌ Failed to sync cancelOccurrence to Firebase: $e');
      print('   Rolling back to original state');
      await _localDataSource.saveRoutineOccurrence(originalOccurrence);
      rethrow;
    }
  }

  /// Reschedule routine occurrence (with optimistic update)
  Future<void> rescheduleOccurrence({
    required String occurrenceId,
    required RoutineOccurrenceReschedule reschedule,
  }) async {
    final originalOccurrence = await _localDataSource.getRoutineOccurrenceById(occurrenceId);

    if (originalOccurrence == null) {
      throw Exception('Routine occurrence $occurrenceId not found in local cache');
    }

    final optimisticOccurrence = originalOccurrence.copyWith(
      reschedule: reschedule,
    );
    await _localDataSource.saveRoutineOccurrence(optimisticOccurrence);

    try {
      await _remoteDataSource.rescheduleOccurrence(
        occurrenceId: occurrenceId,
        reschedule: reschedule,
      );
    } catch (e) {
      print('❌ Failed to sync rescheduleOccurrence to Firebase: $e');
      print('   Rolling back to original state');
      await _localDataSource.saveRoutineOccurrence(originalOccurrence);
      rethrow;
    }
  }

  /// Add confirmation to routine occurrence (with optimistic update)
  Future<void> addConfirmation({
    required String occurrenceId,
    required OccurrenceConfirmation confirmation,
  }) async {
    final originalOccurrence = await _localDataSource.getRoutineOccurrenceById(occurrenceId);

    if (originalOccurrence == null) {
      throw Exception('Routine occurrence $occurrenceId not found in local cache');
    }

    final optimisticOccurrence = originalOccurrence.copyWith(
      confirmations: [...originalOccurrence.confirmations, confirmation],
    );
    await _localDataSource.saveRoutineOccurrence(optimisticOccurrence);

    try {
      await _remoteDataSource.addConfirmation(
        occurrenceId: occurrenceId,
        confirmation: confirmation,
      );
    } catch (e) {
      print('❌ Failed to sync addConfirmation to Firebase: $e');
      print('   Rolling back to original state');
      await _localDataSource.saveRoutineOccurrence(originalOccurrence);
      rethrow;
    }
  }

  Stream<List<RoutineOccurrence>> getOccurrencesByRoutine(String routineId) {
    final remoteStream = _remoteDataSource.getOccurrencesByRoutine(routineId);

    final syncSubscription = remoteStream.listen((occurrences) {
      _localDataSource.batchSaveRoutineOccurrences(occurrences);
    });
    _subscriptions.add(syncSubscription);

    return remoteStream;
  }

  Future<Map<String, int>> getAdherenceMetrics({
    required String routineId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    return await _remoteDataSource.getAdherenceMetrics(
      routineId: routineId,
      startDate: startDate,
      endDate: endDate,
    );
  }

  /// Dispose of all resources to prevent memory leaks
  void dispose() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    _subscriptions.clear();
  }
}
