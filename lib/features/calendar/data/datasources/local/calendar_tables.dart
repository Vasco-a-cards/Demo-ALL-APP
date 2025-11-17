// lib/features/calendar/data/datasources/local/calendar_tables.dart

import 'package:drift/drift.dart';

/// Enum for sync status of local records
enum SyncStatus {
  synced, // In sync with remote
  pending, // Local changes not yet synced
  conflict, // Conflict detected between local and remote
}

/// Local table for medications (templates)
@DataClassName('LocalMedicationData')
class LocalMedications extends Table {
  @override
  String get tableName => 'local_medications';

  // Primary key
  TextColumn get id => text()();

  // Medication data
  TextColumn get name => text()();
  TextColumn get type => text()();
  TextColumn get groupId => text()();
  TextColumn get frequencyJson => text()(); // Store Frequency as JSON
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get startDate => dateTime()();
  TextColumn get timeZone => text()();
  DateTimeColumn get occurrencesGeneratedUntil => dateTime().nullable()();

  // Optional fields
  DateTimeColumn get endDate => dateTime().nullable()();
  IntColumn get reminderMinutesBefore => integer().withDefault(const Constant(15))();
  BoolColumn get useAlarm => boolean().withDefault(const Constant(false))();
  TextColumn get foodTiming => text().withDefault(const Constant('anytime'))();
  TextColumn get foodTimingNotes => text().nullable()();

  // Sync metadata
  DateTimeColumn get lastSyncedAt => dateTime()();
  BoolColumn get isDirty => boolean().withDefault(const Constant(false))();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Local table for medication occurrences
@DataClassName('LocalMedicationOccurrenceData')
class LocalMedicationOccurrences extends Table {
  @override
  String get tableName => 'local_medication_occurrences';

  // Primary key
  TextColumn get id => text()();

  // Occurrence data
  TextColumn get medicationId => text()();
  TextColumn get groupId => text()();
  TextColumn get medicationName => text()();
  TextColumn get medicationType => text()();
  DateTimeColumn get scheduledTime => dateTime()();
  RealColumn get quantity => real()();
  TextColumn get status => text().withDefault(const Constant('scheduled'))();

  // Food timing
  TextColumn get foodTiming => text().withDefault(const Constant('anytime'))();
  TextColumn get foodTimingNotes => text().nullable()();

  // Multi-user confirmations (stored as JSON array)
  TextColumn get confirmationsJson => text().withDefault(const Constant('[]'))();

  // Cancellation (stored as JSON object)
  TextColumn get cancellationJson => text().nullable()();

  // Reschedule (stored as JSON object)
  TextColumn get rescheduleJson => text().nullable()();

  // Legacy fields
  DateTimeColumn get confirmedAt => dateTime().nullable()();
  DateTimeColumn get takenAt => dateTime().nullable()();

  // Sync metadata
  DateTimeColumn get lastSyncedAt => dateTime()();
  BoolColumn get isDirty => boolean().withDefault(const Constant(false))();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Local table for events (templates)
@DataClassName('LocalEventData')
class LocalEvents extends Table {
  @override
  String get tableName => 'local_events';

  // Primary key
  TextColumn get id => text()();

  // Event data
  TextColumn get title => text()();
  TextColumn get category => text()();
  TextColumn get groupId => text()();
  TextColumn get frequencyJson => text()(); // Store EventFrequency as JSON
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get timeZone => text()();
  DateTimeColumn get occurrencesGeneratedUntil => dateTime().nullable()();

  // Optional fields
  TextColumn get description => text().nullable()();
  TextColumn get location => text().nullable()();
  TextColumn get participantsJson => text().withDefault(const Constant('[]'))();
  IntColumn get reminderMinutesBefore => integer().withDefault(const Constant(15))();
  BoolColumn get useAlarm => boolean().withDefault(const Constant(false))();

  // Metadata
  TextColumn get createdBy => text()();

  // Sync metadata
  DateTimeColumn get lastSyncedAt => dateTime()();
  BoolColumn get isDirty => boolean().withDefault(const Constant(false))();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Local table for event occurrences
@DataClassName('LocalEventOccurrenceData')
class LocalEventOccurrences extends Table {
  @override
  String get tableName => 'local_event_occurrences';

  // Primary key
  TextColumn get id => text()();

  // Occurrence data
  TextColumn get eventId => text()();
  TextColumn get groupId => text()();
  TextColumn get eventTitle => text()();
  TextColumn get eventCategory => text()();
  DateTimeColumn get scheduledTime => dateTime()();
  BoolColumn get isAllDay => boolean().withDefault(const Constant(false))();
  TextColumn get status => text().withDefault(const Constant('scheduled'))();

  // Optional fields
  TextColumn get description => text().nullable()();
  TextColumn get location => text().nullable()();
  TextColumn get participantsJson => text().withDefault(const Constant('[]'))();

  // Multi-user confirmations (stored as JSON array)
  TextColumn get confirmationsJson => text().withDefault(const Constant('[]'))();

  // Cancellation (stored as JSON object)
  TextColumn get cancellationJson => text().nullable()();

  // Reschedule (stored as JSON object)
  TextColumn get rescheduleJson => text().nullable()();

  // Legacy fields
  DateTimeColumn get confirmedAt => dateTime().nullable()();
  DateTimeColumn get completedAt => dateTime().nullable()();

  // Sync metadata
  DateTimeColumn get lastSyncedAt => dateTime()();
  BoolColumn get isDirty => boolean().withDefault(const Constant(false))();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Local table for routines (templates)
@DataClassName('LocalRoutineData')
class LocalRoutines extends Table {
  @override
  String get tableName => 'local_routines';

  // Primary key
  TextColumn get id => text()();

  // Routine data
  TextColumn get groupId => text()();
  TextColumn get patientId => text()();
  TextColumn get title => text()();
  TextColumn get goal => text().nullable()();
  TextColumn get category => text().withDefault(const Constant('personalCare'))();

  // Routine structure (steps stored as JSON)
  TextColumn get stepsJson => text().withDefault(const Constant('[]'))();

  // Scheduling
  TextColumn get frequencyJson => text()(); // Store RoutineFrequency as JSON
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get startDate => dateTime()();
  TextColumn get timeZone => text()();
  DateTimeColumn get occurrencesGeneratedUntil => dateTime().nullable()();
  DateTimeColumn get endDate => dateTime().nullable()();

  // People and reinforcement
  TextColumn get participantsJson => text().withDefault(const Constant('[]'))();
  TextColumn get positiveReinforcement => text().nullable()();

  // Optional fields
  IntColumn get reminderMinutesBefore => integer().withDefault(const Constant(15))();
  BoolColumn get useAlarm => boolean().withDefault(const Constant(false))();

  // Metadata
  TextColumn get createdBy => text()();

  // Sync metadata
  DateTimeColumn get lastSyncedAt => dateTime()();
  BoolColumn get isDirty => boolean().withDefault(const Constant(false))();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Local table for routine occurrences
@DataClassName('LocalRoutineOccurrenceData')
class LocalRoutineOccurrences extends Table {
  @override
  String get tableName => 'local_routine_occurrences';

  // Primary key
  TextColumn get id => text()();

  // Occurrence data
  TextColumn get routineId => text()();
  TextColumn get groupId => text()();
  TextColumn get patientId => text()();
  TextColumn get routineTitle => text()();
  TextColumn get routineCategory => text()();
  DateTimeColumn get scheduledTime => dateTime()();
  TextColumn get status => text().withDefault(const Constant('scheduled'))();

  // Optional fields
  TextColumn get goal => text().nullable()();
  TextColumn get participantsJson => text().withDefault(const Constant('[]'))();
  TextColumn get positiveReinforcement => text().nullable()();

  // Multi-user confirmations (stored as JSON array)
  TextColumn get confirmationsJson => text().withDefault(const Constant('[]'))();

  // Cancellation (stored as JSON object)
  TextColumn get cancellationJson => text().nullable()();

  // Reschedule (stored as JSON object)
  TextColumn get rescheduleJson => text().nullable()();

  // Legacy fields
  DateTimeColumn get confirmedAt => dateTime().nullable()();
  DateTimeColumn get completedAt => dateTime().nullable()();

  // Sync metadata
  DateTimeColumn get lastSyncedAt => dateTime()();
  BoolColumn get isDirty => boolean().withDefault(const Constant(false))();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();

  @override
  Set<Column> get primaryKey => {id};
}
