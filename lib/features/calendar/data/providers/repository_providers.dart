// lib/features/calendar/data/providers/repository_providers.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:app/features/calendar/data/datasources/remote/firebase_medication_datasource.dart';
import 'package:app/features/calendar/data/datasources/remote/firebase_occurrence_datasource.dart';
import 'package:app/features/calendar/data/datasources/remote/firebase_event_datasource.dart';
import 'package:app/features/calendar/data/datasources/remote/firebase_event_occurrence_datasource.dart';
import 'package:app/features/calendar/data/datasources/remote/firebase_routine_datasource.dart';
import 'package:app/features/calendar/data/datasources/remote/firebase_routine_occurrence_datasource.dart';
import 'package:app/features/calendar/data/datasources/local/calendar_database.dart';
import 'package:app/features/calendar/data/datasources/local/medication_local_datasource.dart';
import 'package:app/features/calendar/data/datasources/local/event_local_datasource.dart';
import 'package:app/features/calendar/data/datasources/local/routine_local_datasource.dart';
import 'package:app/features/calendar/data/repositories/medication_repository.dart';
import 'package:app/features/calendar/data/repositories/occurrence_repository.dart';
import 'package:app/features/calendar/data/repositories/event_repository.dart';
import 'package:app/features/calendar/data/repositories/event_occurrence_repository.dart';
import 'package:app/features/calendar/data/repositories/routine_repository.dart';
import 'package:app/features/calendar/data/repositories/routine_occurrence_repository.dart';

part 'repository_providers.g.dart';

/// Provider for CalendarDatabase instance (singleton)
@riverpod
CalendarDatabase calendarDatabase(Ref ref) {
  return CalendarDatabase();
}

/// Provider for FirebaseFirestore instance
@riverpod
FirebaseFirestore firestore(Ref ref) {
  return FirebaseFirestore.instance;
}

// ============================================================================
// REMOTE DATASOURCE PROVIDERS
// ============================================================================

/// Provider for FirebaseMedicationDatasource
@riverpod
FirebaseMedicationDatasource medicationRemoteDatasource(Ref ref) {
  final firestore = ref.watch(firestoreProvider);
  return FirebaseMedicationDatasource(firestore: firestore);
}

/// Provider for FirebaseOccurrenceDatasource
@riverpod
FirebaseOccurrenceDatasource occurrenceRemoteDatasource(Ref ref) {
  final firestore = ref.watch(firestoreProvider);
  return FirebaseOccurrenceDatasource(firestore: firestore);
}

// ============================================================================
// LOCAL DATASOURCE PROVIDERS
// ============================================================================

/// Provider for MedicationLocalDataSource
@riverpod
MedicationLocalDataSource medicationLocalDatasource(Ref ref) {
  final db = ref.watch(calendarDatabaseProvider);
  return MedicationLocalDataSource(db);
}

// ============================================================================
// REPOSITORY PROVIDERS
// ============================================================================

/// Provider for MedicationRepository
@riverpod
MedicationRepository medicationRepository(Ref ref) {
  final remoteDataSource = ref.watch(medicationRemoteDatasourceProvider);
  final localDataSource = ref.watch(medicationLocalDatasourceProvider);
  return MedicationRepository(
    remoteDataSource: remoteDataSource,
    localDataSource: localDataSource,
  );
}

/// Provider for OccurrenceRepository
@riverpod
OccurrenceRepository occurrenceRepository(Ref ref) {
  final remoteDataSource = ref.watch(occurrenceRemoteDatasourceProvider);
  final localDataSource = ref.watch(medicationLocalDatasourceProvider);
  return OccurrenceRepository(
    remoteDataSource: remoteDataSource,
    localDataSource: localDataSource,
  );
}

/// Provider for FirebaseEventDatasource
@riverpod
FirebaseEventDatasource eventRemoteDatasource(Ref ref) {
  final firestore = ref.watch(firestoreProvider);
  return FirebaseEventDatasource(firestore: firestore);
}

/// Provider for FirebaseEventOccurrenceDatasource
@riverpod
FirebaseEventOccurrenceDatasource eventOccurrenceRemoteDatasource(Ref ref) {
  final firestore = ref.watch(firestoreProvider);
  return FirebaseEventOccurrenceDatasource(firestore: firestore);
}

/// Provider for FirebaseRoutineDatasource
@riverpod
FirebaseRoutineDatasource routineRemoteDatasource(Ref ref) {
  final firestore = ref.watch(firestoreProvider);
  return FirebaseRoutineDatasource(firestore: firestore);
}

/// Provider for FirebaseRoutineOccurrenceDatasource
@riverpod
FirebaseRoutineOccurrenceDatasource routineOccurrenceRemoteDatasource(Ref ref) {
  final firestore = ref.watch(firestoreProvider);
  return FirebaseRoutineOccurrenceDatasource(firestore: firestore);
}

/// Provider for EventLocalDataSource
@riverpod
EventLocalDataSource eventLocalDatasource(Ref ref) {
  final db = ref.watch(calendarDatabaseProvider);
  return EventLocalDataSource(db);
}

/// Provider for RoutineLocalDataSource
@riverpod
RoutineLocalDataSource routineLocalDatasource(Ref ref) {
  final db = ref.watch(calendarDatabaseProvider);
  return RoutineLocalDataSource(db);
}

/// Provider for EventRepository
@riverpod
EventRepository eventRepository(Ref ref) {
  final remoteDataSource = ref.watch(eventRemoteDatasourceProvider);
  final localDataSource = ref.watch(eventLocalDatasourceProvider);
  return EventRepository(
    remoteDataSource: remoteDataSource,
    localDataSource: localDataSource,
  );
}

/// Provider for EventOccurrenceRepository
@riverpod
EventOccurrenceRepository eventOccurrenceRepository(Ref ref) {
  final remoteDataSource = ref.watch(eventOccurrenceRemoteDatasourceProvider);
  final localDataSource = ref.watch(eventLocalDatasourceProvider);
  return EventOccurrenceRepository(
    remoteDataSource: remoteDataSource,
    localDataSource: localDataSource,
  );
}

/// Provider for RoutineRepository
@riverpod
RoutineRepository routineRepository(Ref ref) {
  final remoteDataSource = ref.watch(routineRemoteDatasourceProvider);
  final localDataSource = ref.watch(routineLocalDatasourceProvider);
  return RoutineRepository(
    remoteDataSource: remoteDataSource,
    localDataSource: localDataSource,
  );
}

/// Provider for RoutineOccurrenceRepository
@riverpod
RoutineOccurrenceRepository routineOccurrenceRepository(Ref ref) {
  final remoteDataSource = ref.watch(routineOccurrenceRemoteDatasourceProvider);
  final localDataSource = ref.watch(routineLocalDatasourceProvider);
  return RoutineOccurrenceRepository(
    remoteDataSource: remoteDataSource,
    localDataSource: localDataSource,
  );
}
