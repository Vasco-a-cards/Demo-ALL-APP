// lib/features/calendar/data/datasources/local/calendar_database.dart

import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'calendar_tables.dart';

part 'calendar_database.g.dart';

/// Main database class for calendar local storage
///
/// This database uses Drift (formerly Moor) for type-safe SQL operations.
/// It stores local copies of calendar data for offline-first functionality
/// and improved performance.
///
/// Key features:
/// - Offline-first: Works without internet connection
/// - Type-safe: Compile-time checked SQL queries
/// - Real-time sync: Keeps data synchronized with Firestore
/// - Conflict resolution: Handles multi-user changes gracefully
@DriftDatabase(tables: [
  LocalMedications,
  LocalMedicationOccurrences,
  LocalEvents,
  LocalEventOccurrences,
  LocalRoutines,
  LocalRoutineOccurrences,
])
class CalendarDatabase extends _$CalendarDatabase {
  // Private constructor for singleton pattern
  CalendarDatabase._internal() : super(_openConnection());

  // Singleton instance
  static final CalendarDatabase _instance = CalendarDatabase._internal();

  // Factory constructor returns singleton
  factory CalendarDatabase() => _instance;

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        // Handle future schema migrations here
        // Example:
        // if (from < 2) {
        //   await m.addColumn(localMedications, localMedications.newColumn);
        // }
      },
      beforeOpen: (details) async {
        // Enable foreign keys
        await customStatement('PRAGMA foreign_keys = ON');

        // Optional: Enable WAL mode for better concurrent access
        await customStatement('PRAGMA journal_mode = WAL');
      },
    );
  }

  // MARK: - Medication Queries

  /// Get all medications for a specific group
  Future<List<LocalMedicationData>> getMedicationsByGroup(String groupId) {
    return (select(localMedications)
          ..where((med) => med.groupId.equals(groupId))
          ..where((med) => med.isActive.equals(true))
          ..orderBy([(med) => OrderingTerm(expression: med.name)]))
        .get();
  }

  /// Get a single medication by ID
  Future<LocalMedicationData?> getMedicationById(String medicationId) {
    return (select(localMedications)
          ..where((med) => med.id.equals(medicationId)))
        .getSingleOrNull();
  }

  /// Insert or update a medication
  Future<void> upsertMedication(LocalMedicationData medication) {
    return into(localMedications).insertOnConflictUpdate(medication);
  }

  /// Mark a medication as inactive (soft delete)
  Future<void> deleteMedication(String medicationId) {
    return (update(localMedications)
          ..where((med) => med.id.equals(medicationId)))
        .write(LocalMedicationsCompanion(
      isActive: const Value(false),
      lastSyncedAt: Value(DateTime.now()),
    ));
  }

  /// Watch medications for a group (real-time updates)
  Stream<List<LocalMedicationData>> watchMedicationsByGroup(String groupId) {
    return (select(localMedications)
          ..where((med) => med.groupId.equals(groupId))
          ..where((med) => med.isActive.equals(true))
          ..orderBy([(med) => OrderingTerm(expression: med.name)]))
        .watch();
  }

  // MARK: - Medication Occurrence Queries

  /// Get medication occurrences for a specific group and date
  Future<List<LocalMedicationOccurrenceData>> getMedicationOccurrencesByGroupAndDate({
    required String groupId,
    required DateTime date,
  }) {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return (select(localMedicationOccurrences)
          ..where((occ) => occ.groupId.equals(groupId))
          ..where((occ) => occ.scheduledTime.isBiggerOrEqualValue(startOfDay))
          ..where((occ) => occ.scheduledTime.isSmallerThanValue(endOfDay))
          ..orderBy([(occ) => OrderingTerm(expression: occ.scheduledTime)]))
        .get();
  }

  /// Get a single medication occurrence by ID
  Future<LocalMedicationOccurrenceData?> getMedicationOccurrenceById(String occurrenceId) {
    return (select(localMedicationOccurrences)
          ..where((occ) => occ.id.equals(occurrenceId)))
        .getSingleOrNull();
  }

  /// Insert or update a medication occurrence
  Future<void> upsertMedicationOccurrence(LocalMedicationOccurrenceData occurrence) {
    return into(localMedicationOccurrences).insertOnConflictUpdate(occurrence);
  }

  /// Batch insert or update medication occurrences (for bulk sync)
  Future<void> batchUpsertMedicationOccurrences(
    List<LocalMedicationOccurrenceData> occurrences,
  ) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(localMedicationOccurrences, occurrences);
    });
  }

  /// Watch medication occurrences for a group and date (real-time updates)
  Stream<List<LocalMedicationOccurrenceData>> watchMedicationOccurrencesByGroupAndDate({
    required String groupId,
    required DateTime date,
  }) {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return (select(localMedicationOccurrences)
          ..where((occ) => occ.groupId.equals(groupId))
          ..where((occ) => occ.scheduledTime.isBiggerOrEqualValue(startOfDay))
          ..where((occ) => occ.scheduledTime.isSmallerThanValue(endOfDay))
          ..orderBy([(occ) => OrderingTerm(expression: occ.scheduledTime)]))
        .watch();
  }

  // MARK: - Event Queries

  /// Get all events for a specific group
  Future<List<LocalEventData>> getEventsByGroup(String groupId) {
    return (select(localEvents)
          ..where((evt) => evt.groupId.equals(groupId))
          ..where((evt) => evt.isActive.equals(true))
          ..orderBy([(evt) => OrderingTerm(expression: evt.title)]))
        .get();
  }

  /// Get a single event by ID
  Future<LocalEventData?> getEventById(String eventId) {
    return (select(localEvents)..where((evt) => evt.id.equals(eventId)))
        .getSingleOrNull();
  }

  /// Insert or update an event
  Future<void> upsertEvent(LocalEventData event) {
    return into(localEvents).insertOnConflictUpdate(event);
  }

  /// Mark an event as inactive (soft delete)
  Future<void> deleteEvent(String eventId) {
    return (update(localEvents)..where((evt) => evt.id.equals(eventId)))
        .write(LocalEventsCompanion(
      isActive: const Value(false),
      lastSyncedAt: Value(DateTime.now()),
    ));
  }

  /// Watch events for a group (real-time updates)
  Stream<List<LocalEventData>> watchEventsByGroup(String groupId) {
    return (select(localEvents)
          ..where((evt) => evt.groupId.equals(groupId))
          ..where((evt) => evt.isActive.equals(true))
          ..orderBy([(evt) => OrderingTerm(expression: evt.title)]))
        .watch();
  }

  // MARK: - Event Occurrence Queries

  /// Get event occurrences for a specific group and date
  Future<List<LocalEventOccurrenceData>> getEventOccurrencesByGroupAndDate({
    required String groupId,
    required DateTime date,
  }) {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59);

    return (select(localEventOccurrences)
          ..where((occ) => occ.groupId.equals(groupId))
          ..where((occ) => occ.scheduledTime.isBiggerOrEqualValue(startOfDay))
          ..where((occ) => occ.scheduledTime.isSmallerOrEqualValue(endOfDay))
          ..orderBy([(occ) => OrderingTerm(expression: occ.scheduledTime)]))
        .get();
  }

  /// Get a single event occurrence by ID
  Future<LocalEventOccurrenceData?> getEventOccurrenceById(String occurrenceId) {
    return (select(localEventOccurrences)
          ..where((occ) => occ.id.equals(occurrenceId)))
        .getSingleOrNull();
  }

  /// Insert or update an event occurrence
  Future<void> upsertEventOccurrence(LocalEventOccurrenceData occurrence) {
    return into(localEventOccurrences).insertOnConflictUpdate(occurrence);
  }

  /// Batch insert or update event occurrences
  Future<void> batchUpsertEventOccurrences(
    List<LocalEventOccurrenceData> occurrences,
  ) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(localEventOccurrences, occurrences);
    });
  }

  /// Watch event occurrences for a group and date (real-time updates)
  Stream<List<LocalEventOccurrenceData>> watchEventOccurrencesByGroupAndDate({
    required String groupId,
    required DateTime date,
  }) {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59);

    return (select(localEventOccurrences)
          ..where((occ) => occ.groupId.equals(groupId))
          ..where((occ) => occ.scheduledTime.isBiggerOrEqualValue(startOfDay))
          ..where((occ) => occ.scheduledTime.isSmallerOrEqualValue(endOfDay))
          ..orderBy([(occ) => OrderingTerm(expression: occ.scheduledTime)]))
        .watch();
  }

  // MARK: - Routine Queries

  /// Get all routines for a specific group
  Future<List<LocalRoutineData>> getRoutinesByGroup(String groupId) {
    return (select(localRoutines)
          ..where((routine) => routine.groupId.equals(groupId))
          ..where((routine) => routine.isActive.equals(true))
          ..orderBy([(routine) => OrderingTerm(expression: routine.title)]))
        .get();
  }

  /// Get a single routine by ID
  Future<LocalRoutineData?> getRoutineById(String routineId) {
    return (select(localRoutines)..where((routine) => routine.id.equals(routineId)))
        .getSingleOrNull();
  }

  /// Insert or update a routine
  Future<void> upsertRoutine(LocalRoutineData routine) {
    return into(localRoutines).insertOnConflictUpdate(routine);
  }

  /// Mark a routine as inactive (soft delete)
  Future<void> deleteRoutine(String routineId) {
    return (update(localRoutines)..where((routine) => routine.id.equals(routineId)))
        .write(LocalRoutinesCompanion(
      isActive: const Value(false),
      lastSyncedAt: Value(DateTime.now()),
    ));
  }

  /// Watch routines for a group (real-time updates)
  Stream<List<LocalRoutineData>> watchRoutinesByGroup(String groupId) {
    return (select(localRoutines)
          ..where((routine) => routine.groupId.equals(groupId))
          ..where((routine) => routine.isActive.equals(true))
          ..orderBy([(routine) => OrderingTerm(expression: routine.title)]))
        .watch();
  }

  // MARK: - Routine Occurrence Queries

  /// Get routine occurrences for a specific group and date
  Future<List<LocalRoutineOccurrenceData>> getRoutineOccurrencesByGroupAndDate({
    required String groupId,
    required DateTime date,
  }) {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59);

    return (select(localRoutineOccurrences)
          ..where((occ) => occ.groupId.equals(groupId))
          ..where((occ) => occ.scheduledTime.isBiggerOrEqualValue(startOfDay))
          ..where((occ) => occ.scheduledTime.isSmallerOrEqualValue(endOfDay))
          ..orderBy([(occ) => OrderingTerm(expression: occ.scheduledTime)]))
        .get();
  }

  /// Get a single routine occurrence by ID
  Future<LocalRoutineOccurrenceData?> getRoutineOccurrenceById(String occurrenceId) {
    return (select(localRoutineOccurrences)
          ..where((occ) => occ.id.equals(occurrenceId)))
        .getSingleOrNull();
  }

  /// Insert or update a routine occurrence
  Future<void> upsertRoutineOccurrence(LocalRoutineOccurrenceData occurrence) {
    return into(localRoutineOccurrences).insertOnConflictUpdate(occurrence);
  }

  /// Batch insert or update routine occurrences
  Future<void> batchUpsertRoutineOccurrences(
    List<LocalRoutineOccurrenceData> occurrences,
  ) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(localRoutineOccurrences, occurrences);
    });
  }

  /// Watch routine occurrences for a group and date (real-time updates)
  Stream<List<LocalRoutineOccurrenceData>> watchRoutineOccurrencesByGroupAndDate({
    required String groupId,
    required DateTime date,
  }) {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59);

    return (select(localRoutineOccurrences)
          ..where((occ) => occ.groupId.equals(groupId))
          ..where((occ) => occ.scheduledTime.isBiggerOrEqualValue(startOfDay))
          ..where((occ) => occ.scheduledTime.isSmallerOrEqualValue(endOfDay))
          ..orderBy([(occ) => OrderingTerm(expression: occ.scheduledTime)]))
        .watch();
  }

  // MARK: - Utility Methods

  /// Clear all data for a specific group (useful when user leaves group)
  Future<void> clearGroupData(String groupId) async {
    await transaction(() async {
      await (delete(localMedications)..where((t) => t.groupId.equals(groupId))).go();
      await (delete(localMedicationOccurrences)..where((t) => t.groupId.equals(groupId))).go();
      await (delete(localEvents)..where((t) => t.groupId.equals(groupId))).go();
      await (delete(localEventOccurrences)..where((t) => t.groupId.equals(groupId))).go();
      await (delete(localRoutines)..where((t) => t.groupId.equals(groupId))).go();
      await (delete(localRoutineOccurrences)..where((t) => t.groupId.equals(groupId))).go();
    });
  }

  /// Clear all calendar data (useful for logout or data reset)
  Future<void> clearAllData() async {
    await transaction(() async {
      await delete(localMedications).go();
      await delete(localMedicationOccurrences).go();
      await delete(localEvents).go();
      await delete(localEventOccurrences).go();
      await delete(localRoutines).go();
      await delete(localRoutineOccurrences).go();
    });
  }

  /// Get count of dirty (unsynced) records for sync status
  Future<Map<String, int>> getDirtyCounts() async {
    final medCount = await (select(localMedications)
          ..where((t) => t.isDirty.equals(true)))
        .get()
        .then((list) => list.length);

    final medOccCount = await (select(localMedicationOccurrences)
          ..where((t) => t.isDirty.equals(true)))
        .get()
        .then((list) => list.length);

    final eventCount = await (select(localEvents)
          ..where((t) => t.isDirty.equals(true)))
        .get()
        .then((list) => list.length);

    final eventOccCount = await (select(localEventOccurrences)
          ..where((t) => t.isDirty.equals(true)))
        .get()
        .then((list) => list.length);

    final routineCount = await (select(localRoutines)
          ..where((t) => t.isDirty.equals(true)))
        .get()
        .then((list) => list.length);

    final routineOccCount = await (select(localRoutineOccurrences)
          ..where((t) => t.isDirty.equals(true)))
        .get()
        .then((list) => list.length);

    return {
      'medications': medCount,
      'medicationOccurrences': medOccCount,
      'events': eventCount,
      'eventOccurrences': eventOccCount,
      'routines': routineCount,
      'routineOccurrences': routineOccCount,
    };
  }
}

/// Helper function to create the database connection
QueryExecutor _openConnection() {
  return driftDatabase(name: 'calendar_database');
}
