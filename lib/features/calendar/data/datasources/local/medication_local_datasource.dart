// lib/features/calendar/data/datasources/local/medication_local_datasource.dart

import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/datasources/local/calendar_database.dart';
import 'package:app/features/calendar/data/models/medication_model.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'exceptions.dart';

/// Local data source for medications using Drift
class MedicationLocalDataSource {
  final CalendarDatabase _db;

  MedicationLocalDataSource(this._db);

  // ============================================================================
  // MEDICATION METHODS
  // ============================================================================

  /// Get all medications for a group
  Future<List<Medication>> getMedicationsByGroup(String groupId) async {
    final localMedications = await _db.getMedicationsByGroup(groupId);
    return localMedications.map(_medicationFromLocal).toList();
  }

  /// Get medication by ID
  Future<Medication?> getMedicationById(String id) async {
    final localMedication = await _db.getMedicationById(id);
    return localMedication != null ? _medicationFromLocal(localMedication) : null;
  }

  /// Save or update medication
  Future<void> saveMedication(Medication medication) async {
    final localData = _medicationToLocal(medication);
    await _db.upsertMedication(localData);
  }

  /// Delete medication (soft delete)
  Future<void> deleteMedication(String id) async {
    await _db.deleteMedication(id);
  }

  /// Watch medications for a group (real-time stream)
  Stream<List<Medication>> watchMedicationsByGroup(String groupId) {
    return _db.watchMedicationsByGroup(groupId).map(
          (localMeds) => localMeds.map(_medicationFromLocal).toList(),
        );
  }

  // ============================================================================
  // MEDICATION OCCURRENCE METHODS
  // ============================================================================

  /// Get medication occurrences for a group and date
  Future<List<MedicationOccurrence>> getMedicationOccurrencesByGroupAndDate({
    required String groupId,
    required DateTime date,
  }) async {
    final localOccurrences = await _db.getMedicationOccurrencesByGroupAndDate(
      groupId: groupId,
      date: date,
    );
    return localOccurrences.map(_medicationOccurrenceFromLocal).toList();
  }

  /// Get medication occurrence by ID
  Future<MedicationOccurrence?> getMedicationOccurrenceById(String id) async {
    final localOccurrence = await _db.getMedicationOccurrenceById(id);
    return localOccurrence != null
        ? _medicationOccurrenceFromLocal(localOccurrence)
        : null;
  }

  /// Save or update medication occurrence
  Future<void> saveMedicationOccurrence(MedicationOccurrence occurrence) async {
    final localData = _medicationOccurrenceToLocal(occurrence);
    await _db.upsertMedicationOccurrence(localData);
  }

  /// Batch save medication occurrences
  Future<void> batchSaveMedicationOccurrences(
    List<MedicationOccurrence> occurrences,
  ) async {
    final localOccurrences =
        occurrences.map(_medicationOccurrenceToLocal).toList();
    await _db.batchUpsertMedicationOccurrences(localOccurrences);
  }

  /// Watch medication occurrences for a group and date (real-time stream)
  Stream<List<MedicationOccurrence>> watchMedicationOccurrencesByGroupAndDate({
    required String groupId,
    required DateTime date,
  }) {
    return _db
        .watchMedicationOccurrencesByGroupAndDate(
      groupId: groupId,
      date: date,
    )
        .map(
          (localOccs) =>
              localOccs.map(_medicationOccurrenceFromLocal).toList(),
        );
  }

  // ============================================================================
  // CONVERTERS: Medication
  // ============================================================================

  /// Convert local medication data to domain model
  Medication _medicationFromLocal(LocalMedicationData local) {
    try {
      return Medication(
        id: local.id,
        name: local.name,
        type: local.type,
        groupId: local.groupId,
        frequency: _safeParseFrequency(local.frequencyJson, local.id),
        isActive: local.isActive,
        createdAt: Timestamp.fromDate(local.createdAt),
        startDate: Timestamp.fromDate(local.startDate),
        timeZone: local.timeZone,
        occurrencesGeneratedUntil: local.occurrencesGeneratedUntil != null
            ? Timestamp.fromDate(local.occurrencesGeneratedUntil!)
            : null,
        endDate: local.endDate != null
            ? Timestamp.fromDate(local.endDate!)
            : null,
        reminderMinutesBefore: local.reminderMinutesBefore,
        useAlarm: local.useAlarm,
        foodTiming: _foodTimingFromString(local.foodTiming),
        foodTimingNotes: local.foodTimingNotes,
      );
    } catch (e, stackTrace) {
      throw LocalDataCorruptionException(
        'Failed to parse medication from local data',
        entityId: local.id,
        entityType: 'Medication',
        originalError: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Convert domain medication model to local data
  LocalMedicationData _medicationToLocal(Medication medication) {
    return LocalMedicationData(
      id: medication.id ?? '',
      name: medication.name,
      type: medication.type,
      groupId: medication.groupId,
      frequencyJson: jsonEncode(medication.frequency.toJson()),
      isActive: medication.isActive,
      createdAt: medication.createdAt.toDate(),
      startDate: medication.startDate.toDate(),
      timeZone: medication.timeZone,
      occurrencesGeneratedUntil: medication.occurrencesGeneratedUntil?.toDate(),
      endDate: medication.endDate?.toDate(),
      reminderMinutesBefore: medication.reminderMinutesBefore,
      useAlarm: medication.useAlarm,
      foodTiming: medication.foodTiming.name,
      foodTimingNotes: medication.foodTimingNotes,
      lastSyncedAt: DateTime.now(),
      isDirty: false,
      syncStatus: 'synced',
    );
  }

  // ============================================================================
  // CONVERTERS: MedicationOccurrence
  // ============================================================================

  /// Convert local medication occurrence data to domain model
  MedicationOccurrence _medicationOccurrenceFromLocal(
    LocalMedicationOccurrenceData local,
  ) {
    try {
      return MedicationOccurrence(
        occurrenceId: local.id,
        medicationId: local.medicationId,
        groupId: local.groupId,
        medicationName: local.medicationName,
        medicationType: local.medicationType,
        scheduledTime: Timestamp.fromDate(local.scheduledTime),
        quantity: local.quantity,
        status: _occurrenceStatusFromString(local.status),
        foodTiming: _foodTimingFromString(local.foodTiming),
        foodTimingNotes: local.foodTimingNotes,
        confirmations: _safeParseConfirmations(local.confirmationsJson, local.id),
        cancellation: _safeParseCancellation(local.cancellationJson, local.id),
        reschedule: _safeParseReschedule(local.rescheduleJson, local.id),
        confirmedAt: local.confirmedAt != null
            ? Timestamp.fromDate(local.confirmedAt!)
            : null,
        takenAt: local.takenAt != null
            ? Timestamp.fromDate(local.takenAt!)
            : null,
      );
    } catch (e, stackTrace) {
      throw LocalDataCorruptionException(
        'Failed to parse medication occurrence from local data',
        entityId: local.id,
        entityType: 'MedicationOccurrence',
        originalError: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Convert domain medication occurrence model to local data
  LocalMedicationOccurrenceData _medicationOccurrenceToLocal(
    MedicationOccurrence occurrence,
  ) {
    return LocalMedicationOccurrenceData(
      id: occurrence.occurrenceId,
      medicationId: occurrence.medicationId,
      groupId: occurrence.groupId,
      medicationName: occurrence.medicationName,
      medicationType: occurrence.medicationType,
      scheduledTime: occurrence.scheduledTime.toDate(),
      quantity: occurrence.quantity,
      status: occurrence.status.name,
      foodTiming: occurrence.foodTiming.name,
      foodTimingNotes: occurrence.foodTimingNotes,
      confirmationsJson: jsonEncode(
        occurrence.confirmations.map((c) => c.toJson()).toList(),
      ),
      cancellationJson: occurrence.cancellation != null
          ? jsonEncode(occurrence.cancellation!.toJson())
          : null,
      rescheduleJson: occurrence.reschedule != null
          ? jsonEncode(occurrence.reschedule!.toJson())
          : null,
      confirmedAt: occurrence.confirmedAt?.toDate(),
      takenAt: occurrence.takenAt?.toDate(),
      lastSyncedAt: DateTime.now(),
      isDirty: false,
      syncStatus: 'synced',
    );
  }

  // ============================================================================
  // HELPER METHODS WITH ERROR HANDLING
  // ============================================================================

  /// Safely parse frequency JSON with fallback to default
  Frequency _safeParseFrequency(String frequencyJson, String medicationId) {
    try {
      final decoded = jsonDecode(frequencyJson);
      return Frequency.fromJson(decoded);
    } catch (e) {
      print('⚠️ Invalid frequency JSON for medication $medicationId: $e');
      print('   Using default frequency (every day)');
      // Return a safe default frequency
      return const Frequency.everyDay(dosages: []);
    }
  }

  /// Safely parse confirmations JSON with fallback to empty list
  List<OccurrenceConfirmation> _safeParseConfirmations(
    String confirmationsJson,
    String occurrenceId,
  ) {
    try {
      final List<dynamic> list = jsonDecode(confirmationsJson);
      return list
          .map((item) => OccurrenceConfirmation.fromJson(item))
          .toList();
    } catch (e) {
      print('⚠️ Invalid confirmations JSON for occurrence $occurrenceId: $e');
      print('   Using empty confirmations list');
      return [];
    }
  }

  /// Safely parse cancellation JSON with fallback to null
  OccurrenceCancellation? _safeParseCancellation(
    String? cancellationJson,
    String occurrenceId,
  ) {
    if (cancellationJson == null) return null;

    try {
      final decoded = jsonDecode(cancellationJson);
      return OccurrenceCancellation.fromJson(decoded);
    } catch (e) {
      print('⚠️ Invalid cancellation JSON for occurrence $occurrenceId: $e');
      print('   Ignoring cancellation data');
      return null;
    }
  }

  /// Safely parse reschedule JSON with fallback to null
  OccurrenceReschedule? _safeParseReschedule(
    String? rescheduleJson,
    String occurrenceId,
  ) {
    if (rescheduleJson == null) return null;

    try {
      final decoded = jsonDecode(rescheduleJson);
      return OccurrenceReschedule.fromJson(decoded);
    } catch (e) {
      print('⚠️ Invalid reschedule JSON for occurrence $occurrenceId: $e');
      print('   Ignoring reschedule data');
      return null;
    }
  }

  FoodTiming _foodTimingFromString(String value) {
    return FoodTiming.values.firstWhere(
      (e) => e.name == value,
      orElse: () => FoodTiming.anytime,
    );
  }

  OccurrenceStatus _occurrenceStatusFromString(String value) {
    return OccurrenceStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => OccurrenceStatus.scheduled,
    );
  }
}
