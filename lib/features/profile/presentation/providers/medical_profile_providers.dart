// lib/features/profile/presentation/providers/medical_profile_providers.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/profile/data/datasources/firebase_medical_profile_datasource.dart';
import 'package:app/features/profile/data/repositories/medical_profile_repository_impl.dart';
import 'package:app/features/profile/domain/repositories/medical_profile_repository.dart';
import 'package:app/features/profile/domain/entities/medical_condition.dart';
import 'package:app/features/profile/domain/entities/allergy.dart';
import 'package:app/features/profile/domain/entities/emergency_contact.dart';

part 'medical_profile_providers.g.dart';

// ==================== Datasource ====================

/// Firebase Medical Profile Datasource Provider
@riverpod
FirebaseMedicalProfileDatasource firebaseMedicalProfileDatasource(
  FirebaseMedicalProfileDatasourceRef ref,
) {
  return FirebaseMedicalProfileDatasource(
    firestore: FirebaseFirestore.instance,
  );
}

// ==================== Repository ====================

/// Medical Profile Repository Provider
@riverpod
MedicalProfileRepository medicalProfileRepository(
  MedicalProfileRepositoryRef ref,
) {
  return MedicalProfileRepositoryImpl(
    datasource: ref.watch(firebaseMedicalProfileDatasourceProvider),
  );
}

// ==================== MEDICAL CONDITIONS Providers ====================

/// Stream medical conditions for a patient
@riverpod
Stream<List<MedicalCondition>> medicalConditions(
  MedicalConditionsRef ref,
  String patientId,
) {
  final repository = ref.watch(medicalProfileRepositoryProvider);
  return repository.getMedicalConditions(patientId);
}

/// Stream medical conditions for a group
@riverpod
Stream<List<MedicalCondition>> groupMedicalConditions(
  GroupMedicalConditionsRef ref,
  String groupId,
) {
  final repository = ref.watch(medicalProfileRepositoryProvider);
  return repository.getGroupMedicalConditions(groupId);
}

/// Get single medical condition by ID
@riverpod
Future<MedicalCondition?> medicalConditionById(
  MedicalConditionByIdRef ref,
  String conditionId,
) {
  final repository = ref.watch(medicalProfileRepositoryProvider);
  return repository.getMedicalConditionById(conditionId);
}

// ==================== ALLERGIES Providers ====================

/// Stream allergies for a patient
@riverpod
Stream<List<Allergy>> allergies(
  AllergiesRef ref,
  String patientId,
) {
  final repository = ref.watch(medicalProfileRepositoryProvider);
  return repository.getAllergies(patientId);
}

/// Stream allergies for a group
@riverpod
Stream<List<Allergy>> groupAllergies(
  GroupAllergiesRef ref,
  String groupId,
) {
  final repository = ref.watch(medicalProfileRepositoryProvider);
  return repository.getGroupAllergies(groupId);
}

/// Stream critical/life-threatening allergies for a patient
@riverpod
Stream<List<Allergy>> criticalAllergies(
  CriticalAllergiesRef ref,
  String patientId,
) {
  final repository = ref.watch(medicalProfileRepositoryProvider);
  return repository.getCriticalAllergies(patientId);
}

/// Get single allergy by ID
@riverpod
Future<Allergy?> allergyById(
  AllergyByIdRef ref,
  String allergyId,
) {
  final repository = ref.watch(medicalProfileRepositoryProvider);
  return repository.getAllergyById(allergyId);
}

// ==================== EMERGENCY CONTACTS Providers ====================

/// Stream emergency contacts for a patient
@riverpod
Stream<List<EmergencyContact>> emergencyContacts(
  EmergencyContactsRef ref,
  String patientId,
) {
  final repository = ref.watch(medicalProfileRepositoryProvider);
  return repository.getEmergencyContacts(patientId);
}

/// Stream emergency contacts for a group
@riverpod
Stream<List<EmergencyContact>> groupEmergencyContacts(
  GroupEmergencyContactsRef ref,
  String groupId,
) {
  final repository = ref.watch(medicalProfileRepositoryProvider);
  return repository.getGroupEmergencyContacts(groupId);
}

/// Stream primary emergency contact for a patient
@riverpod
Stream<EmergencyContact?> primaryContact(
  PrimaryContactRef ref,
  String patientId,
) {
  final repository = ref.watch(medicalProfileRepositoryProvider);
  return repository.getPrimaryContact(patientId);
}

/// Get single emergency contact by ID
@riverpod
Future<EmergencyContact?> emergencyContactById(
  EmergencyContactByIdRef ref,
  String contactId,
) {
  final repository = ref.watch(medicalProfileRepositoryProvider);
  return repository.getEmergencyContactById(contactId);
}

// ==================== SUMMARY Providers ====================

/// Get complete medical profile summary for a patient
@riverpod
Future<Map<String, dynamic>> medicalProfileSummary(
  MedicalProfileSummaryRef ref,
  String patientId,
) {
  final repository = ref.watch(medicalProfileRepositoryProvider);
  return repository.getMedicalProfileSummary(patientId);
}

/// Get critical items counts
@riverpod
Future<Map<String, int>> criticalItemsCounts(
  CriticalItemsCountsRef ref,
  String patientId,
) {
  final repository = ref.watch(medicalProfileRepositoryProvider);
  return repository.getCriticalItemsCounts(patientId);
}

// ==================== NOTIFIER for Create/Update/Delete Operations ====================

/// Medical Profile Notifier for CRUD operations
@riverpod
class MedicalProfileNotifier extends _$MedicalProfileNotifier {
  @override
  FutureOr<void> build() {
    // No initial state needed
  }

  // === Medical Conditions CRUD ===

  Future<void> createMedicalCondition(MedicalCondition condition) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(medicalProfileRepositoryProvider);
      await repository.createMedicalCondition(condition);
    });
  }

  Future<void> updateMedicalCondition(MedicalCondition condition) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(medicalProfileRepositoryProvider);
      await repository.updateMedicalCondition(condition);
    });
  }

  Future<void> deleteMedicalCondition(String conditionId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(medicalProfileRepositoryProvider);
      await repository.deleteMedicalCondition(conditionId);
    });
  }

  // === Allergies CRUD ===

  Future<void> createAllergy(Allergy allergy) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(medicalProfileRepositoryProvider);
      await repository.createAllergy(allergy);
    });
  }

  Future<void> updateAllergy(Allergy allergy) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(medicalProfileRepositoryProvider);
      await repository.updateAllergy(allergy);
    });
  }

  Future<void> deleteAllergy(String allergyId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(medicalProfileRepositoryProvider);
      await repository.deleteAllergy(allergyId);
    });
  }

  // === Emergency Contacts CRUD ===

  Future<void> createEmergencyContact(EmergencyContact contact) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(medicalProfileRepositoryProvider);
      await repository.createEmergencyContact(contact);
    });
  }

  Future<void> updateEmergencyContact(EmergencyContact contact) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(medicalProfileRepositoryProvider);
      await repository.updateEmergencyContact(contact);
    });
  }

  Future<void> deleteEmergencyContact(String contactId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(medicalProfileRepositoryProvider);
      await repository.deleteEmergencyContact(contactId);
    });
  }
}
