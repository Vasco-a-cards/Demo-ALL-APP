// lib/features/profile/data/datasources/firebase_medical_profile_datasource.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/profile/domain/entities/medical_condition.dart';
import 'package:app/features/profile/domain/entities/allergy.dart';
import 'package:app/features/profile/domain/entities/emergency_contact.dart';

class FirebaseMedicalProfileDatasource {
  final FirebaseFirestore _firestore;

  // Collection names
  static const String _medicalConditionsCollection = 'medicalConditions';
  static const String _allergiesCollection = 'allergies';
  static const String _emergencyContactsCollection = 'emergencyContacts';

  FirebaseMedicalProfileDatasource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  // ==================== MEDICAL CONDITIONS ====================

  /// Create a new medical condition
  Future<MedicalCondition> createMedicalCondition(
      MedicalCondition condition) async {
    try {
      final docRef = _firestore.collection(_medicalConditionsCollection).doc();
      final now = DateTime.now();

      final data = condition.copyWith(
        id: docRef.id,
        createdAt: now,
        updatedAt: now,
      ).toJson();

      await docRef.set(data);
      return condition.copyWith(
        id: docRef.id,
        createdAt: now,
        updatedAt: now,
      );
    } catch (e) {
      throw Exception('Failed to create medical condition: $e');
    }
  }

  /// Update an existing medical condition
  Future<void> updateMedicalCondition(MedicalCondition condition) async {
    try {
      if (condition.id == null) {
        throw Exception('Cannot update condition without ID');
      }

      final data = condition.copyWith(
        updatedAt: DateTime.now(),
      ).toJson();

      await _firestore
          .collection(_medicalConditionsCollection)
          .doc(condition.id)
          .update(data);
    } catch (e) {
      throw Exception('Failed to update medical condition: $e');
    }
  }

  /// Delete a medical condition
  Future<void> deleteMedicalCondition(String conditionId) async {
    try {
      await _firestore
          .collection(_medicalConditionsCollection)
          .doc(conditionId)
          .delete();
    } catch (e) {
      throw Exception('Failed to delete medical condition: $e');
    }
  }

  /// Stream all medical conditions for a patient
  Stream<List<MedicalCondition>> streamMedicalConditions(String patientId) {
    return _firestore
        .collection(_medicalConditionsCollection)
        .where('patientId', isEqualTo: patientId)
        .where('isActive', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => MedicalCondition.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  /// Stream all medical conditions for a group
  Stream<List<MedicalCondition>> streamGroupMedicalConditions(String groupId) {
    return _firestore
        .collection(_medicalConditionsCollection)
        .where('groupId', isEqualTo: groupId)
        .where('isActive', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => MedicalCondition.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  /// Get a single medical condition
  Future<MedicalCondition?> getMedicalCondition(String conditionId) async {
    try {
      final doc = await _firestore
          .collection(_medicalConditionsCollection)
          .doc(conditionId)
          .get();

      if (!doc.exists) return null;

      return MedicalCondition.fromJson({...doc.data()!, 'id': doc.id});
    } catch (e) {
      throw Exception('Failed to get medical condition: $e');
    }
  }

  // ==================== ALLERGIES ====================

  /// Create a new allergy
  Future<Allergy> createAllergy(Allergy allergy) async {
    try {
      final docRef = _firestore.collection(_allergiesCollection).doc();
      final now = DateTime.now();

      final data = allergy.copyWith(
        id: docRef.id,
        createdAt: now,
        updatedAt: now,
      ).toJson();

      await docRef.set(data);
      return allergy.copyWith(
        id: docRef.id,
        createdAt: now,
        updatedAt: now,
      );
    } catch (e) {
      throw Exception('Failed to create allergy: $e');
    }
  }

  /// Update an existing allergy
  Future<void> updateAllergy(Allergy allergy) async {
    try {
      if (allergy.id == null) {
        throw Exception('Cannot update allergy without ID');
      }

      final data = allergy.copyWith(
        updatedAt: DateTime.now(),
      ).toJson();

      await _firestore
          .collection(_allergiesCollection)
          .doc(allergy.id)
          .update(data);
    } catch (e) {
      throw Exception('Failed to update allergy: $e');
    }
  }

  /// Delete an allergy
  Future<void> deleteAllergy(String allergyId) async {
    try {
      await _firestore.collection(_allergiesCollection).doc(allergyId).delete();
    } catch (e) {
      throw Exception('Failed to delete allergy: $e');
    }
  }

  /// Stream all allergies for a patient
  Stream<List<Allergy>> streamAllergies(String patientId) {
    return _firestore
        .collection(_allergiesCollection)
        .where('patientId', isEqualTo: patientId)
        .where('isActive', isEqualTo: true)
        .orderBy('severity', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Allergy.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  /// Stream all allergies for a group
  Stream<List<Allergy>> streamGroupAllergies(String groupId) {
    return _firestore
        .collection(_allergiesCollection)
        .where('groupId', isEqualTo: groupId)
        .where('isActive', isEqualTo: true)
        .orderBy('severity', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Allergy.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  /// Get critical allergies (life-threatening) for a patient
  Stream<List<Allergy>> streamCriticalAllergies(String patientId) {
    return _firestore
        .collection(_allergiesCollection)
        .where('patientId', isEqualTo: patientId)
        .where('isActive', isEqualTo: true)
        .where('severity', isEqualTo: 'life_threatening')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Allergy.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  /// Get a single allergy
  Future<Allergy?> getAllergy(String allergyId) async {
    try {
      final doc =
          await _firestore.collection(_allergiesCollection).doc(allergyId).get();

      if (!doc.exists) return null;

      return Allergy.fromJson({...doc.data()!, 'id': doc.id});
    } catch (e) {
      throw Exception('Failed to get allergy: $e');
    }
  }

  // ==================== EMERGENCY CONTACTS ====================

  /// Create a new emergency contact
  Future<EmergencyContact> createEmergencyContact(
      EmergencyContact contact) async {
    try {
      final docRef = _firestore.collection(_emergencyContactsCollection).doc();
      final now = DateTime.now();

      final data = contact.copyWith(
        id: docRef.id,
        createdAt: now,
        updatedAt: now,
      ).toJson();

      await docRef.set(data);
      return contact.copyWith(
        id: docRef.id,
        createdAt: now,
        updatedAt: now,
      );
    } catch (e) {
      throw Exception('Failed to create emergency contact: $e');
    }
  }

  /// Update an existing emergency contact
  Future<void> updateEmergencyContact(EmergencyContact contact) async {
    try {
      if (contact.id == null) {
        throw Exception('Cannot update contact without ID');
      }

      final data = contact.copyWith(
        updatedAt: DateTime.now(),
      ).toJson();

      await _firestore
          .collection(_emergencyContactsCollection)
          .doc(contact.id)
          .update(data);
    } catch (e) {
      throw Exception('Failed to update emergency contact: $e');
    }
  }

  /// Delete an emergency contact
  Future<void> deleteEmergencyContact(String contactId) async {
    try {
      await _firestore
          .collection(_emergencyContactsCollection)
          .doc(contactId)
          .delete();
    } catch (e) {
      throw Exception('Failed to delete emergency contact: $e');
    }
  }

  /// Stream all emergency contacts for a patient
  Stream<List<EmergencyContact>> streamEmergencyContacts(String patientId) {
    return _firestore
        .collection(_emergencyContactsCollection)
        .where('patientId', isEqualTo: patientId)
        .where('isActive', isEqualTo: true)
        .orderBy('priority', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) =>
              EmergencyContact.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  /// Stream all emergency contacts for a group
  Stream<List<EmergencyContact>> streamGroupEmergencyContacts(String groupId) {
    return _firestore
        .collection(_emergencyContactsCollection)
        .where('groupId', isEqualTo: groupId)
        .where('isActive', isEqualTo: true)
        .orderBy('priority', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) =>
              EmergencyContact.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  /// Get primary emergency contact for a patient
  Stream<EmergencyContact?> streamPrimaryContact(String patientId) {
    return _firestore
        .collection(_emergencyContactsCollection)
        .where('patientId', isEqualTo: patientId)
        .where('isActive', isEqualTo: true)
        .where('priority', isEqualTo: 1)
        .limit(1)
        .snapshots()
        .map((snapshot) {
      if (snapshot.docs.isEmpty) return null;
      return EmergencyContact.fromJson(
          {...snapshot.docs.first.data(), 'id': snapshot.docs.first.id});
    });
  }

  /// Get a single emergency contact
  Future<EmergencyContact?> getEmergencyContact(String contactId) async {
    try {
      final doc = await _firestore
          .collection(_emergencyContactsCollection)
          .doc(contactId)
          .get();

      if (!doc.exists) return null;

      return EmergencyContact.fromJson({...doc.data()!, 'id': doc.id});
    } catch (e) {
      throw Exception('Failed to get emergency contact: $e');
    }
  }
}
