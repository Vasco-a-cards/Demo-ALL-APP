// lib/features/calendar/data/datasources/remote/firebase_occurrence_datasource.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';

class FirebaseOccurrenceDatasource {
  final FirebaseFirestore _firestore;
  static const String _collection = 'medicationOccurrences';

  FirebaseOccurrenceDatasource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Get occurrences for a specific group and date
  Stream<List<MedicationOccurrence>> getOccurrencesByGroupAndDate({
    required String groupId,
    required DateTime date,
  }) {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return _firestore
        .collection(_collection)
        .where('groupId', isEqualTo: groupId)
        .where('scheduledTime',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('scheduledTime', isLessThan: Timestamp.fromDate(endOfDay))
        .orderBy('scheduledTime')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) =>
              MedicationOccurrence.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  /// Update occurrence status to "taken"
  Future<void> markAsTaken({
    required String occurrenceId,
    required Timestamp confirmedAt,
    required Timestamp takenAt,
  }) async {
    try {
      await _firestore.collection(_collection).doc(occurrenceId).update({
        'status': 'taken',
        'confirmedAt': confirmedAt,
        'takenAt': takenAt,
      });
    } catch (e) {
      throw Exception('Failed to mark occurrence as taken: $e');
    }
  }

  /// Update occurrence status to "skipped"
  Future<void> markAsSkipped({
    required String occurrenceId,
    required Timestamp confirmedAt,
  }) async {
    try {
      await _firestore.collection(_collection).doc(occurrenceId).update({
        'status': 'skipped',
        'confirmedAt': confirmedAt,
      });
    } catch (e) {
      throw Exception('Failed to mark occurrence as skipped: $e');
    }
  }

  /// Get a single occurrence by id
  Future<MedicationOccurrence?> getOccurrenceById(String occurrenceId) async {
    try {
      final doc =
          await _firestore.collection(_collection).doc(occurrenceId).get();

      if (!doc.exists) {
        return null;
      }

      return MedicationOccurrence.fromJson({...doc.data()!, 'id': doc.id});
    } catch (e) {
      throw Exception('Failed to get occurrence: $e');
    }
  }

  /// Stream a single occurrence by id (real-time updates)
  Stream<MedicationOccurrence?> streamOccurrenceById(String occurrenceId) {
    return _firestore
        .collection(_collection)
        .doc(occurrenceId)
        .snapshots()
        .map((snapshot) {
      if (!snapshot.exists || snapshot.data() == null) {
        return null;
      }
      return MedicationOccurrence.fromJson({
        ...snapshot.data()!,
        'id': snapshot.id,
      });
    }).handleError((error) {
      throw Exception('Failed to stream occurrence: $error');
    });
  }

  /// Add a confirmation to an occurrence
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
      throw Exception('Failed to add confirmation: $e');
    }
  }

  /// Cancel an occurrence with a reason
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
      throw Exception('Failed to cancel occurrence: $e');
    }
  }

  /// Reschedule an occurrence with new date/time/dosage/foodTiming
  Future<void> rescheduleOccurrence({
    required String occurrenceId,
    required OccurrenceReschedule reschedule,
  }) async {
    try {
      await _firestore.collection(_collection).doc(occurrenceId).update({
        'reschedule': reschedule.toJson(),
      });
    } catch (e) {
      throw Exception('Failed to reschedule occurrence: $e');
    }
  }

  Stream<List<MedicationOccurrence>> getOccurrencesByMedication(
      String medicationId) {
    return _firestore
        .collection(_collection)
        .where('medicationId', isEqualTo: medicationId)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) =>
              MedicationOccurrence.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }
}