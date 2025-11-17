// lib/features/calendar/data/datasources/remote/firebase_routine_datasource.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/models/routine_model.dart';

class FirebaseRoutineDatasource {
  final FirebaseFirestore _firestore;
  static const String _collection = 'routines';

  FirebaseRoutineDatasource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Create a new routine
  Future<String> createRoutine(Routine routine) async {
    try {
      final docRef = await _firestore.collection(_collection).add(
            routine.toJson(),
          );
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to create routine: $e');
    }
  }

  /// Update an existing routine
  Future<void> updateRoutine(Routine routine) async {
    if (routine.id == null) {
      throw Exception('Cannot update routine without id');
    }

    try {
      await _firestore
          .collection(_collection)
          .doc(routine.id)
          .update(routine.toJson());
    } catch (e) {
      throw Exception('Failed to update routine: $e');
    }
  }

  /// Delete a routine (soft delete by setting isActive = false)
  Future<void> deleteRoutine(String routineId) async {
    try {
      await _firestore.collection(_collection).doc(routineId).update({
        'isActive': false,
      });
    } catch (e) {
      throw Exception('Failed to delete routine: $e');
    }
  }

  /// Get all routines for a group
  Stream<List<Routine>> getRoutinesByGroup(String groupId) {
    return _firestore
        .collection(_collection)
        .where('groupId', isEqualTo: groupId)
        .where('isActive', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Routine.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  /// Get a single routine by id
  Future<Routine?> getRoutineById(String routineId) async {
    try {
      final doc =
          await _firestore.collection(_collection).doc(routineId).get();

      if (!doc.exists) {
        return null;
      }

      return Routine.fromJson({...doc.data()!, 'id': doc.id});
    } catch (e) {
      throw Exception('Failed to get routine: $e');
    }
  }
}
