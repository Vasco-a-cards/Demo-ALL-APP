// lib/features/profile/data/repositories/medical_profile_repository_impl.dart

import 'package:app/features/profile/domain/entities/medical_condition.dart';
import 'package:app/features/profile/domain/entities/allergy.dart';
import 'package:app/features/profile/domain/entities/emergency_contact.dart';
import 'package:app/features/profile/domain/repositories/medical_profile_repository.dart';
import 'package:app/features/profile/data/datasources/firebase_medical_profile_datasource.dart';

/// Implementation of MedicalProfileRepository using Firebase
class MedicalProfileRepositoryImpl implements MedicalProfileRepository {
  final FirebaseMedicalProfileDatasource _datasource;

  MedicalProfileRepositoryImpl({
    required FirebaseMedicalProfileDatasource datasource,
  }) : _datasource = datasource;

  // ==================== MEDICAL CONDITIONS ====================

  @override
  Future<MedicalCondition> createMedicalCondition(
      MedicalCondition condition) async {
    try {
      return await _datasource.createMedicalCondition(condition);
    } catch (e) {
      throw Exception('Failed to create medical condition: $e');
    }
  }

  @override
  Future<void> updateMedicalCondition(MedicalCondition condition) async {
    try {
      await _datasource.updateMedicalCondition(condition);
    } catch (e) {
      throw Exception('Failed to update medical condition: $e');
    }
  }

  @override
  Future<void> deleteMedicalCondition(String conditionId) async {
    try {
      await _datasource.deleteMedicalCondition(conditionId);
    } catch (e) {
      throw Exception('Failed to delete medical condition: $e');
    }
  }

  @override
  Stream<List<MedicalCondition>> getMedicalConditions(String patientId) {
    return _datasource.streamMedicalConditions(patientId);
  }

  @override
  Stream<List<MedicalCondition>> getGroupMedicalConditions(String groupId) {
    return _datasource.streamGroupMedicalConditions(groupId);
  }

  @override
  Future<MedicalCondition?> getMedicalConditionById(String conditionId) async {
    try {
      return await _datasource.getMedicalCondition(conditionId);
    } catch (e) {
      throw Exception('Failed to get medical condition: $e');
    }
  }

  // ==================== ALLERGIES ====================

  @override
  Future<Allergy> createAllergy(Allergy allergy) async {
    try {
      return await _datasource.createAllergy(allergy);
    } catch (e) {
      throw Exception('Failed to create allergy: $e');
    }
  }

  @override
  Future<void> updateAllergy(Allergy allergy) async {
    try {
      await _datasource.updateAllergy(allergy);
    } catch (e) {
      throw Exception('Failed to update allergy: $e');
    }
  }

  @override
  Future<void> deleteAllergy(String allergyId) async {
    try {
      await _datasource.deleteAllergy(allergyId);
    } catch (e) {
      throw Exception('Failed to delete allergy: $e');
    }
  }

  @override
  Stream<List<Allergy>> getAllergies(String patientId) {
    return _datasource.streamAllergies(patientId);
  }

  @override
  Stream<List<Allergy>> getGroupAllergies(String groupId) {
    return _datasource.streamGroupAllergies(groupId);
  }

  @override
  Stream<List<Allergy>> getCriticalAllergies(String patientId) {
    return _datasource.streamCriticalAllergies(patientId);
  }

  @override
  Future<Allergy?> getAllergyById(String allergyId) async {
    try {
      return await _datasource.getAllergy(allergyId);
    } catch (e) {
      throw Exception('Failed to get allergy: $e');
    }
  }

  // ==================== EMERGENCY CONTACTS ====================

  @override
  Future<EmergencyContact> createEmergencyContact(
      EmergencyContact contact) async {
    try {
      return await _datasource.createEmergencyContact(contact);
    } catch (e) {
      throw Exception('Failed to create emergency contact: $e');
    }
  }

  @override
  Future<void> updateEmergencyContact(EmergencyContact contact) async {
    try {
      await _datasource.updateEmergencyContact(contact);
    } catch (e) {
      throw Exception('Failed to update emergency contact: $e');
    }
  }

  @override
  Future<void> deleteEmergencyContact(String contactId) async {
    try {
      await _datasource.deleteEmergencyContact(contactId);
    } catch (e) {
      throw Exception('Failed to delete emergency contact: $e');
    }
  }

  @override
  Stream<List<EmergencyContact>> getEmergencyContacts(String patientId) {
    return _datasource.streamEmergencyContacts(patientId);
  }

  @override
  Stream<List<EmergencyContact>> getGroupEmergencyContacts(String groupId) {
    return _datasource.streamGroupEmergencyContacts(groupId);
  }

  @override
  Stream<EmergencyContact?> getPrimaryContact(String patientId) {
    return _datasource.streamPrimaryContact(patientId);
  }

  @override
  Future<EmergencyContact?> getEmergencyContactById(String contactId) async {
    try {
      return await _datasource.getEmergencyContact(contactId);
    } catch (e) {
      throw Exception('Failed to get emergency contact: $e');
    }
  }

  // ==================== SUMMARY/AGGREGATE ====================

  @override
  Future<Map<String, dynamic>> getMedicalProfileSummary(
      String patientId) async {
    try {
      // Get all data concurrently
      final conditionsFuture =
          _datasource.streamMedicalConditions(patientId).first;
      final allergiesFuture = _datasource.streamAllergies(patientId).first;
      final contactsFuture =
          _datasource.streamEmergencyContacts(patientId).first;

      final results = await Future.wait([
        conditionsFuture,
        allergiesFuture,
        contactsFuture,
      ]);

      return {
        'conditions': results[0],
        'allergies': results[1],
        'emergencyContacts': results[2],
      };
    } catch (e) {
      throw Exception('Failed to get medical profile summary: $e');
    }
  }

  @override
  Future<Map<String, int>> getCriticalItemsCounts(String patientId) async {
    try {
      // Get counts concurrently
      final conditionsCountFuture =
          _datasource.streamMedicalConditions(patientId).first.then((list) => list.length);
      final criticalAllergiesCountFuture = _datasource
          .streamCriticalAllergies(patientId)
          .first
          .then((list) => list.length);
      final contactsCountFuture = _datasource
          .streamEmergencyContacts(patientId)
          .first
          .then((list) => list.length);

      final results = await Future.wait([
        conditionsCountFuture,
        criticalAllergiesCountFuture,
        contactsCountFuture,
      ]);

      return {
        'activeConditions': results[0],
        'criticalAllergies': results[1],
        'emergencyContacts': results[2],
      };
    } catch (e) {
      throw Exception('Failed to get critical items counts: $e');
    }
  }
}
