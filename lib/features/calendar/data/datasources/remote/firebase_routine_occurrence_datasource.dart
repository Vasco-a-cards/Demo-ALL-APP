// lib/features/calendar/data/datasources/remote/firebase_routine_occurrence_datasource.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/models/routine_occurrence_model.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';

class FirebaseRoutineOccurrenceDatasource {
  final FirebaseFirestore _firestore;
  static const String _collection = 'routineOccurrences';

  FirebaseRoutineOccurrenceDatasource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Get all routine occurrences for a specific group and date
  Stream<List<RoutineOccurrence>> getOccurrencesByGroupAndDate(
    String groupId,
    DateTime date,
  ) {
    // Normalize date to start and end of day
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59);

    return _firestore
        .collection(_collection)
        .where('groupId', isEqualTo: groupId)
        .where('scheduledTime',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('scheduledTime', isLessThanOrEqualTo: Timestamp.fromDate(endOfDay))
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) =>
              RoutineOccurrence.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  /// Get a single occurrence by ID
  Future<RoutineOccurrence?> getOccurrenceById(String occurrenceId) async {
    try {
      final doc = await _firestore.collection(_collection).doc(occurrenceId).get();

      if (!doc.exists) {
        return null;
      }

      return RoutineOccurrence.fromJson({...doc.data()!, 'id': doc.id});
    } catch (e) {
      throw Exception('Failed to get routine occurrence: $e');
    }
  }

  /// Mark an occurrence as completed (for adherence tracking)
  Future<void> markAsCompleted({
    required String occurrenceId,
    required Timestamp completedAt,
    required String userId,
    required String userName,
  }) async {
    try {
      final confirmation = OccurrenceConfirmation(
        userId: userId,
        userName: userName,
        confirmedAt: completedAt,
        takenAt: completedAt,
      );

      await _firestore.collection(_collection).doc(occurrenceId).update({
        'status': 'taken',
        'confirmations': FieldValue.arrayUnion([confirmation.toJson()]),
        'completedAt': completedAt,
      });
    } catch (e) {
      throw Exception('Failed to mark routine occurrence as completed: $e');
    }
  }

  /// Cancel an occurrence
  Future<void> cancelOccurrence({
    required String occurrenceId,
    required OccurrenceCancellation cancellation,
  }) async {
    try {
      await _firestore.collection(_collection).doc(occurrenceId).update({
        'status': 'cancelled',
        'cancellation': cancellation.toJson(),
      });
    } catch (e) {
      throw Exception('Failed to cancel routine occurrence: $e');
    }
  }

  /// Reschedule an occurrence with new date/time
  Future<void> rescheduleOccurrence({
    required String occurrenceId,
    required RoutineOccurrenceReschedule reschedule,
  }) async {
    try {
      await _firestore.collection(_collection).doc(occurrenceId).update({
        'reschedule': reschedule.toJson(),
      });
    } catch (e) {
      throw Exception('Failed to reschedule routine occurrence: $e');
    }
  }

  /// Add a confirmation to an occurrence (multi-user confirmation support)
  Future<void> addConfirmation({
    required String occurrenceId,
    required OccurrenceConfirmation confirmation,
  }) async {
    try {
      await _firestore.collection(_collection).doc(occurrenceId).update({
        'confirmations': FieldValue.arrayUnion([confirmation.toJson()]),
        'status': 'taken',
      });
    } catch (e) {
      throw Exception('Failed to add confirmation to routine occurrence: $e');
    }
  }

  /// Get all occurrences for a specific routine
  Stream<List<RoutineOccurrence>> getOccurrencesByRoutine(String routineId) {
    return _firestore
        .collection(_collection)
        .where('routineId', isEqualTo: routineId)
        .orderBy('scheduledTime', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) =>
              RoutineOccurrence.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  /// Get adherence metrics for a routine (completed vs scheduled)
  Future<Map<String, int>> getAdherenceMetrics({
    required String routineId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final occurrences = await _firestore
          .collection(_collection)
          .where('routineId', isEqualTo: routineId)
          .where('scheduledTime',
              isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
          .where('scheduledTime', isLessThanOrEqualTo: Timestamp.fromDate(endDate))
          .get();

      int total = occurrences.docs.length;
      int completed = occurrences.docs
          .where((doc) => doc.data()['status'] == 'taken')
          .length;

      return {
        'total': total,
        'completed': completed,
        'adherencePercent': total > 0 ? ((completed / total) * 100).round() : 0,
      };
    } catch (e) {
      throw Exception('Failed to get adherence metrics: $e');
    }
  }
}
