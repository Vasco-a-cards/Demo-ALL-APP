// lib/features/calendar/data/datasources/remote/firebase_medication_datasource.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/models/medication_model.dart';

class FirebaseMedicationDatasource {
  final FirebaseFirestore _firestore;
  static const String _collection = 'medications';

  FirebaseMedicationDatasource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Create a new medication
  Future<String> createMedication(Medication medication) async {
    try {
      final docRef = await _firestore.collection(_collection).add(
            medication.toJson(),
          );
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to create medication: $e');
    }
  }

  /// Update an existing medication
  Future<void> updateMedication(Medication medication) async {
    if (medication.id == null) {
      throw Exception('Cannot update medication without id');
    }

    try {
      await _firestore
          .collection(_collection)
          .doc(medication.id)
          .update(medication.toJson());
    } catch (e) {
      throw Exception('Failed to update medication: $e');
    }
  }

  /// Delete a medication (soft delete by setting isActive = false)
  Future<void> deleteMedication(String medicationId) async {
    try {
      await _firestore.collection(_collection).doc(medicationId).update({
        'isActive': false,
      });
    } catch (e) {
      throw Exception('Failed to delete medication: $e');
    }
  }

  /// Get all medications for a group
  Stream<List<Medication>> getMedicationsByGroup(String groupId) {
    return _firestore
        .collection(_collection)
        .where('groupId', isEqualTo: groupId)
        .where('isActive', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Medication.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  /// Get a single medication by id
  Future<Medication?> getMedicationById(String medicationId) async {
    try {
      final doc =
          await _firestore.collection(_collection).doc(medicationId).get();

      if (!doc.exists) {
        return null;
      }

      return Medication.fromJson({...doc.data()!, 'id': doc.id});
    } catch (e) {
      throw Exception('Failed to get medication: $e');
    }
  }
}
