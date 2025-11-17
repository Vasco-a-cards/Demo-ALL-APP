// lib/features/calendar/data/datasources/local/routine_local_datasource.dart

import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/datasources/local/calendar_database.dart';
import 'package:app/features/calendar/data/models/routine_model.dart';
import 'package:app/features/calendar/data/models/routine_occurrence_model.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'exceptions.dart';

/// Local data source for routines using Drift
class RoutineLocalDataSource {
  final CalendarDatabase _db;

  RoutineLocalDataSource(this._db);

  // ============================================================================
  // ROUTINE METHODS
  // ============================================================================

  /// Get all routines for a group
  Future<List<Routine>> getRoutinesByGroup(String groupId) async {
    final localRoutines = await _db.getRoutinesByGroup(groupId);
    return localRoutines.map(_routineFromLocal).toList();
  }

  /// Get routine by ID
  Future<Routine?> getRoutineById(String id) async {
    final localRoutine = await _db.getRoutineById(id);
    return localRoutine != null ? _routineFromLocal(localRoutine) : null;
  }

  /// Save or update routine
  Future<void> saveRoutine(Routine routine) async {
    final localData = _routineToLocal(routine);
    await _db.upsertRoutine(localData);
  }

  /// Delete routine (soft delete)
  Future<void> deleteRoutine(String id) async {
    await _db.deleteRoutine(id);
  }

  /// Watch routines for a group (real-time stream)
  Stream<List<Routine>> watchRoutinesByGroup(String groupId) {
    return _db.watchRoutinesByGroup(groupId).map(
          (localRoutines) => localRoutines.map(_routineFromLocal).toList(),
        );
  }

  // ============================================================================
  // ROUTINE OCCURRENCE METHODS
  // ============================================================================

  /// Get routine occurrences for a group and date
  Future<List<RoutineOccurrence>> getRoutineOccurrencesByGroupAndDate({
    required String groupId,
    required DateTime date,
  }) async {
    final localOccurrences = await _db.getRoutineOccurrencesByGroupAndDate(
      groupId: groupId,
      date: date,
    );
    return localOccurrences.map(_routineOccurrenceFromLocal).toList();
  }

  /// Get routine occurrence by ID
  Future<RoutineOccurrence?> getRoutineOccurrenceById(String id) async {
    final localOccurrence = await _db.getRoutineOccurrenceById(id);
    return localOccurrence != null
        ? _routineOccurrenceFromLocal(localOccurrence)
        : null;
  }

  /// Save or update routine occurrence
  Future<void> saveRoutineOccurrence(RoutineOccurrence occurrence) async {
    final localData = _routineOccurrenceToLocal(occurrence);
    await _db.upsertRoutineOccurrence(localData);
  }

  /// Batch save routine occurrences
  Future<void> batchSaveRoutineOccurrences(
    List<RoutineOccurrence> occurrences,
  ) async {
    final localOccurrences =
        occurrences.map(_routineOccurrenceToLocal).toList();
    await _db.batchUpsertRoutineOccurrences(localOccurrences);
  }

  /// Watch routine occurrences for a group and date (real-time stream)
  Stream<List<RoutineOccurrence>> watchRoutineOccurrencesByGroupAndDate({
    required String groupId,
    required DateTime date,
  }) {
    return _db
        .watchRoutineOccurrencesByGroupAndDate(
      groupId: groupId,
      date: date,
    )
        .map(
          (localOccs) => localOccs.map(_routineOccurrenceFromLocal).toList(),
        );
  }

  // ============================================================================
  // CONVERTERS: Routine
  // ============================================================================

  /// Convert local routine data to domain model
  Routine _routineFromLocal(LocalRoutineData local) {
    try {
      return Routine(
        id: local.id,
        groupId: local.groupId,
        patientId: local.patientId,
        title: local.title,
        goal: local.goal,
        category: _routineCategoryFromString(local.category),
        steps: _safeParseSteps(local.stepsJson, local.id),
        frequency: _safeParseRoutineFrequency(local.frequencyJson, local.id),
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
        participants: _safeParseParticipants(local.participantsJson, local.id),
        positiveReinforcement: local.positiveReinforcement,
        reminderMinutesBefore: local.reminderMinutesBefore,
        useAlarm: local.useAlarm,
        createdBy: local.createdBy,
      );
    } catch (e, stackTrace) {
      throw LocalDataCorruptionException(
        'Failed to parse routine from local data',
        entityId: local.id,
        entityType: 'Routine',
        originalError: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Convert domain routine model to local data
  LocalRoutineData _routineToLocal(Routine routine) {
    return LocalRoutineData(
      id: routine.id ?? '',
      groupId: routine.groupId,
      patientId: routine.patientId,
      title: routine.title,
      goal: routine.goal,
      category: routine.category.name,
      stepsJson: jsonEncode(routine.steps.map((s) => s.toJson()).toList()),
      frequencyJson: jsonEncode(routine.frequency.toJson()),
      isActive: routine.isActive,
      createdAt: routine.createdAt.toDate(),
      startDate: routine.startDate.toDate(),
      timeZone: routine.timeZone,
      occurrencesGeneratedUntil: routine.occurrencesGeneratedUntil?.toDate(),
      endDate: routine.endDate?.toDate(),
      participantsJson: jsonEncode(routine.participants),
      positiveReinforcement: routine.positiveReinforcement,
      reminderMinutesBefore: routine.reminderMinutesBefore,
      useAlarm: routine.useAlarm,
      createdBy: routine.createdBy,
      lastSyncedAt: DateTime.now(),
      isDirty: false,
      syncStatus: 'synced',
    );
  }

  // ============================================================================
  // CONVERTERS: RoutineOccurrence
  // ============================================================================

  /// Convert local routine occurrence data to domain model
  RoutineOccurrence _routineOccurrenceFromLocal(
    LocalRoutineOccurrenceData local,
  ) {
    try {
      return RoutineOccurrence(
        occurrenceId: local.id,
        routineId: local.routineId,
        groupId: local.groupId,
        patientId: local.patientId,
        routineTitle: local.routineTitle,
        routineCategory: _routineCategoryFromString(local.routineCategory),
        scheduledTime: Timestamp.fromDate(local.scheduledTime),
        status: _occurrenceStatusFromString(local.status),
        goal: local.goal,
        participants: _safeParseParticipants(local.participantsJson, local.id),
        positiveReinforcement: local.positiveReinforcement,
        confirmations: _safeParseConfirmations(local.confirmationsJson, local.id),
        cancellation: _safeParseCancellation(local.cancellationJson, local.id),
        reschedule: _safeParseRoutineReschedule(local.rescheduleJson, local.id),
        confirmedAt: local.confirmedAt != null
            ? Timestamp.fromDate(local.confirmedAt!)
            : null,
        completedAt: local.completedAt != null
            ? Timestamp.fromDate(local.completedAt!)
            : null,
      );
    } catch (e, stackTrace) {
      throw LocalDataCorruptionException(
        'Failed to parse routine occurrence from local data',
        entityId: local.id,
        entityType: 'RoutineOccurrence',
        originalError: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Convert domain routine occurrence model to local data
  LocalRoutineOccurrenceData _routineOccurrenceToLocal(
    RoutineOccurrence occurrence,
  ) {
    return LocalRoutineOccurrenceData(
      id: occurrence.occurrenceId,
      routineId: occurrence.routineId,
      groupId: occurrence.groupId,
      patientId: occurrence.patientId,
      routineTitle: occurrence.routineTitle,
      routineCategory: occurrence.routineCategory.name,
      scheduledTime: occurrence.scheduledTime.toDate(),
      status: occurrence.status.name,
      goal: occurrence.goal,
      participantsJson: jsonEncode(occurrence.participants),
      positiveReinforcement: occurrence.positiveReinforcement,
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
      completedAt: occurrence.completedAt?.toDate(),
      lastSyncedAt: DateTime.now(),
      isDirty: false,
      syncStatus: 'synced',
    );
  }

  // ============================================================================
  // HELPER METHODS WITH ERROR HANDLING
  // ============================================================================

  /// Safely parse routine frequency JSON with fallback to default
  RoutineFrequency _safeParseRoutineFrequency(String frequencyJson, String routineId) {
    try {
      final decoded = jsonDecode(frequencyJson);
      return RoutineFrequency.fromJson(decoded);
    } catch (e) {
      print('⚠️ Invalid frequency JSON for routine $routineId: $e');
      print('   Using default frequency (every day)');
      return const RoutineFrequency.everyDay(time: '09:00');
    }
  }

  /// Safely parse routine steps JSON with fallback to empty list
  List<RoutineStep> _safeParseSteps(String stepsJson, String routineId) {
    try {
      final List<dynamic> list = jsonDecode(stepsJson);
      return list.map((item) => RoutineStep.fromJson(item)).toList();
    } catch (e) {
      print('⚠️ Invalid steps JSON for routine $routineId: $e');
      print('   Using empty steps list');
      return [];
    }
  }

  /// Safely parse participants JSON with fallback to empty list
  List<String> _safeParseParticipants(String participantsJson, String entityId) {
    try {
      final List<dynamic> list = jsonDecode(participantsJson);
      return list.cast<String>();
    } catch (e) {
      print('⚠️ Invalid participants JSON for $entityId: $e');
      print('   Using empty participants list');
      return [];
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

  /// Safely parse routine reschedule JSON with fallback to null
  RoutineOccurrenceReschedule? _safeParseRoutineReschedule(
    String? rescheduleJson,
    String occurrenceId,
  ) {
    if (rescheduleJson == null) return null;

    try {
      final decoded = jsonDecode(rescheduleJson);
      return RoutineOccurrenceReschedule.fromJson(decoded);
    } catch (e) {
      print('⚠️ Invalid reschedule JSON for occurrence $occurrenceId: $e');
      print('   Ignoring reschedule data');
      return null;
    }
  }

  RoutineCategory _routineCategoryFromString(String value) {
    return RoutineCategory.values.firstWhere(
      (e) => e.name == value,
      orElse: () => RoutineCategory.personalCare,
    );
  }

  OccurrenceStatus _occurrenceStatusFromString(String value) {
    return OccurrenceStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => OccurrenceStatus.scheduled,
    );
  }
}
