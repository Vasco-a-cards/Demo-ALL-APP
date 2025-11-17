// lib/features/calendar/data/datasources/remote/firebase_event_occurrence_datasource.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/models/event_occurrence_model.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';

class FirebaseEventOccurrenceDatasource {
  final FirebaseFirestore _firestore;
  static const String _collection = 'eventOccurrences';

  FirebaseEventOccurrenceDatasource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Get all event occurrences for a specific group and date
  Stream<List<EventOccurrence>> getOccurrencesByGroupAndDate(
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
              EventOccurrence.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  /// Get a single occurrence by ID
  Future<EventOccurrence?> getOccurrenceById(String occurrenceId) async {
    try {
      final doc = await _firestore.collection(_collection).doc(occurrenceId).get();

      if (!doc.exists) {
        return null;
      }

      return EventOccurrence.fromJson({...doc.data()!, 'id': doc.id});
    } catch (e) {
      throw Exception('Failed to get event occurrence: $e');
    }
  }

  /// Mark an occurrence as completed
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
        'status': 'taken', // Using 'taken' for consistency with medication
        'confirmations': FieldValue.arrayUnion([confirmation.toJson()]),
        'completedAt': completedAt,
      });
    } catch (e) {
      throw Exception('Failed to mark event occurrence as completed: $e');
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
      throw Exception('Failed to cancel event occurrence: $e');
    }
  }

  /// Reschedule an occurrence with new date/time
  Future<void> rescheduleOccurrence({
    required String occurrenceId,
    required EventOccurrenceReschedule reschedule,
  }) async {
    try {
      await _firestore.collection(_collection).doc(occurrenceId).update({
        'reschedule': reschedule.toJson(),
      });
    } catch (e) {
      throw Exception('Failed to reschedule event occurrence: $e');
    }
  }

  /// Get all occurrences for a specific event
  Stream<List<EventOccurrence>> getOccurrencesByEvent(String eventId) {
    return _firestore
        .collection(_collection)
        .where('eventId', isEqualTo: eventId)
        .orderBy('scheduledTime', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) =>
              EventOccurrence.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }
}
