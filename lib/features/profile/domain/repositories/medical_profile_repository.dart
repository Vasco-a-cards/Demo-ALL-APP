// lib/features/profile/domain/repositories/medical_profile_repository.dart

import 'package:app/features/profile/domain/entities/medical_condition.dart';
import 'package:app/features/profile/domain/entities/allergy.dart';
import 'package:app/features/profile/domain/entities/emergency_contact.dart';

/// Medical Profile Repository Interface
///
/// Provides access to patient medical profile data including:
/// - Medical Conditions (chronic/active conditions)
/// - Allergies (food, medication, environmental)
/// - Emergency Contacts (prioritized contacts)
abstract class MedicalProfileRepository {
  // ==================== MEDICAL CONDITIONS ====================

  /// Create a new medical condition
  Future<MedicalCondition> createMedicalCondition(MedicalCondition condition);

  /// Update an existing medical condition
  Future<void> updateMedicalCondition(MedicalCondition condition);

  /// Delete a medical condition
  Future<void> deleteMedicalCondition(String conditionId);

  /// Stream all active medical conditions for a patient
  Stream<List<MedicalCondition>> getMedicalConditions(String patientId);

  /// Stream all medical conditions for a group (all patients)
  Stream<List<MedicalCondition>> getGroupMedicalConditions(String groupId);

  /// Get a single medical condition by ID
  Future<MedicalCondition?> getMedicalConditionById(String conditionId);

  // ==================== ALLERGIES ====================

  /// Create a new allergy
  Future<Allergy> createAllergy(Allergy allergy);

  /// Update an existing allergy
  Future<void> updateAllergy(Allergy allergy);

  /// Delete an allergy
  Future<void> deleteAllergy(String allergyId);

  /// Stream all active allergies for a patient
  Stream<List<Allergy>> getAllergies(String patientId);

  /// Stream all allergies for a group (all patients)
  Stream<List<Allergy>> getGroupAllergies(String groupId);

  /// Stream critical/life-threatening allergies for quick access
  Stream<List<Allergy>> getCriticalAllergies(String patientId);

  /// Get a single allergy by ID
  Future<Allergy?> getAllergyById(String allergyId);

  // ==================== EMERGENCY CONTACTS ====================

  /// Create a new emergency contact
  Future<EmergencyContact> createEmergencyContact(EmergencyContact contact);

  /// Update an existing emergency contact
  Future<void> updateEmergencyContact(EmergencyContact contact);

  /// Delete an emergency contact
  Future<void> deleteEmergencyContact(String contactId);

  /// Stream all active emergency contacts for a patient (ordered by priority)
  Stream<List<EmergencyContact>> getEmergencyContacts(String patientId);

  /// Stream all emergency contacts for a group
  Stream<List<EmergencyContact>> getGroupEmergencyContacts(String groupId);

  /// Stream the primary emergency contact (priority 1)
  Stream<EmergencyContact?> getPrimaryContact(String patientId);

  /// Get a single emergency contact by ID
  Future<EmergencyContact?> getEmergencyContactById(String contactId);

  // ==================== SUMMARY/AGGREGATE ====================

  /// Get a complete medical profile summary for a patient
  /// Returns map with conditions, allergies, and emergency contacts
  Future<Map<String, dynamic>> getMedicalProfileSummary(String patientId);

  /// Get count of critical/important items (life-threatening allergies, active conditions)
  Future<Map<String, int>> getCriticalItemsCounts(String patientId);
}
