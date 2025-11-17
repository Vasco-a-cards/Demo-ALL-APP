// lib/features/home/presentation/providers/home_providers.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/home/data/models/daily_mood_model.dart';
import 'package:app/features/home/data/datasources/firebase_mood_datasource.dart';
import 'package:app/features/calendar/domain/entities/displayable_event.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'package:app/features/calendar/data/models/event_occurrence_model.dart';
import 'package:app/features/calendar/data/models/routine_occurrence_model.dart';
import 'package:app/features/calendar/data/providers/repository_providers.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';
import 'package:rxdart/rxdart.dart';

part 'home_providers.g.dart';

/// Provider for FirebaseMoodDatasource
@riverpod
FirebaseMoodDatasource moodDatasource(MoodDatasourceRef ref) {
  return FirebaseMoodDatasource();
}

/// Provider to stream today's mood for current user
@riverpod
Stream<DailyMood?> todayMood(TodayMoodRef ref) {
  final userProfileAsync = ref.watch(currentUserProfileProvider);

  return userProfileAsync.when(
    data: (userProfile) {
      if (userProfile == null) {
        return Stream.value(null);
      }

      final datasource = ref.watch(moodDatasourceProvider);
      final today = DateTime.now();

      return datasource.streamMoodForDate(userProfile.uid, today);
    },
    loading: () => Stream.value(null),
    error: (_, __) => Stream.value(null),
  );
}

/// Provider to stream mood/sleep history for a date range
@riverpod
Stream<List<DailyMood>> moodSleepHistory(
  MoodSleepHistoryRef ref, {
  required DateTime startDate,
  required DateTime endDate,
}) {
  final userProfileAsync = ref.watch(currentUserProfileProvider);

  return userProfileAsync.when(
    data: (userProfile) {
      if (userProfile == null) {
        return Stream.value([]);
      }

      final datasource = ref.watch(moodDatasourceProvider);
      return datasource.streamMoodsForRange(
        userProfile.uid,
        startDate,
        endDate,
      );
    },
    loading: () => Stream.value([]),
    error: (_, __) => Stream.value([]),
  );
}

/// Provider to save mood
@riverpod
class MoodSaver extends _$MoodSaver {
  @override
  FutureOr<void> build() {}

  Future<void> saveMood({
    required PatientMood mood,
    String? notes,
    String? bedtime,
    String? waketime,
    double? sleepHours,
    int? awakenings,
    SleepQuality? sleepQuality,
  }) async {
    final userProfile = await ref.read(currentUserProfileProvider.future);
    if (userProfile == null || userProfile.groupId == null) {
      throw Exception('User not authenticated or no group');
    }

    final now = DateTime.now();
    final normalizedDate = DateTime(now.year, now.month, now.day);

    final dailyMood = DailyMood(
      userId: userProfile.uid,
      groupId: userProfile.groupId!,
      date: Timestamp.fromDate(normalizedDate),
      mood: mood,
      notes: notes,
      createdAt: Timestamp.now(),
      recordedBy: userProfile.uid,
      // Sleep fields
      bedtime: bedtime,
      waketime: waketime,
      sleepHours: sleepHours,
      awakenings: awakenings,
      sleepQualityValue: sleepQuality?.value,
    );

    final datasource = ref.read(moodDatasourceProvider);
    await datasource.saveMood(dailyMood);
  }
}

/// Model for daily statistics
class DailyStats {
  final int totalMedications;
  final int completedMedications;
  final int totalTasks; // Events + Routines
  final int completedTasks;

  DailyStats({
    required this.totalMedications,
    required this.completedMedications,
    required this.totalTasks,
    required this.completedTasks,
  });

  double get medicationPercentage =>
      totalMedications > 0 ? (completedMedications / totalMedications) * 100 : 0;

  double get tasksPercentage =>
      totalTasks > 0 ? (completedTasks / totalTasks) * 100 : 0;
}

/// Provider for today's statistics
@riverpod
Stream<DailyStats> todayStats(TodayStatsRef ref) {
  final userProfileAsync = ref.watch(currentUserProfileProvider);

  return userProfileAsync.when(
    data: (userProfile) {
      if (userProfile == null || userProfile.groupId == null) {
        return Stream.value(DailyStats(
          totalMedications: 0,
          completedMedications: 0,
          totalTasks: 0,
          completedTasks: 0,
        ));
      }

      final groupId = userProfile.groupId!;
      final today = DateTime.now();
      final normalizedToday = DateTime(today.year, today.month, today.day);

      // Get all repositories
      final medicationOccurrenceRepo = ref.watch(occurrenceRepositoryProvider);
      final eventOccurrenceRepo = ref.watch(eventOccurrenceRepositoryProvider);
      final routineOccurrenceRepo = ref.watch(routineOccurrenceRepositoryProvider);

      // Combine all streams
      return Rx.combineLatest3(
        medicationOccurrenceRepo.getOccurrencesByGroupAndDate(
          groupId: groupId,
          date: normalizedToday,
        ),
        eventOccurrenceRepo.getOccurrencesByGroupAndDate(groupId, normalizedToday),
        routineOccurrenceRepo.getOccurrencesByGroupAndDate(groupId, normalizedToday),
        (List<MedicationOccurrence> medications, List<EventOccurrence> events, List<RoutineOccurrence> routines) {
          // Count medications
          final totalMeds = medications.length;
          final completedMeds = medications
              .where((m) =>
                  m.status == OccurrenceStatus.taken ||
                  m.confirmations.isNotEmpty)
              .length;

          // Count tasks (events + routines)
          final totalTasks = events.length + routines.length;
          final completedEvents = events
              .where((e) =>
                  e.status == OccurrenceStatus.taken ||
                  e.confirmations.isNotEmpty)
              .length;
          final completedRoutines = routines
              .where((r) =>
                  r.status == OccurrenceStatus.taken ||
                  r.confirmations.isNotEmpty)
              .length;
          final completedTasks = completedEvents + completedRoutines;

          return DailyStats(
            totalMedications: totalMeds,
            completedMedications: completedMeds,
            totalTasks: totalTasks,
            completedTasks: completedTasks,
          );
        },
      );
    },
    loading: () => Stream.value(DailyStats(
      totalMedications: 0,
      completedMedications: 0,
      totalTasks: 0,
      completedTasks: 0,
    )),
    error: (_, __) => Stream.value(DailyStats(
      totalMedications: 0,
      completedMedications: 0,
      totalTasks: 0,
      completedTasks: 0,
    )),
  );
}

/// Provider for today's medications only
@riverpod
Stream<List<DisplayableEvent>> todayMedications(TodayMedicationsRef ref) {
  final userProfileAsync = ref.watch(currentUserProfileProvider);

  return userProfileAsync.when(
    data: (userProfile) {
      if (userProfile == null || userProfile.groupId == null) {
        return Stream.value([]);
      }

      final groupId = userProfile.groupId!;
      final today = DateTime.now();
      final normalizedToday = DateTime(today.year, today.month, today.day);

      final medicationOccurrenceRepo = ref.watch(occurrenceRepositoryProvider);

      return medicationOccurrenceRepo
          .getOccurrencesByGroupAndDate(
            groupId: groupId,
            date: normalizedToday,
          )
          .map((occurrences) {
        return occurrences
            .map((occ) => MedicationDisplayableEvent(occ))
            .toList();
      });
    },
    loading: () => Stream.value([]),
    error: (_, __) => Stream.value([]),
  );
}

/// Provider for today's events and routines
@riverpod
Stream<List<DisplayableEvent>> todayTasks(TodayTasksRef ref) {
  final userProfileAsync = ref.watch(currentUserProfileProvider);

  return userProfileAsync.when(
    data: (userProfile) {
      if (userProfile == null || userProfile.groupId == null) {
        return Stream.value([]);
      }

      final groupId = userProfile.groupId!;
      final today = DateTime.now();
      final normalizedToday = DateTime(today.year, today.month, today.day);

      final eventOccurrenceRepo = ref.watch(eventOccurrenceRepositoryProvider);
      final routineOccurrenceRepo = ref.watch(routineOccurrenceRepositoryProvider);

      return Rx.combineLatest2(
        eventOccurrenceRepo.getOccurrencesByGroupAndDate(groupId, normalizedToday),
        routineOccurrenceRepo.getOccurrencesByGroupAndDate(groupId, normalizedToday),
        (List<EventOccurrence> events, List<RoutineOccurrence> routines) {
          final displayableEvents = <DisplayableEvent>[
            ...events.map((e) => EventDisplayableEvent(e)),
            ...routines.map((r) => RoutineDisplayableEvent(r)),
          ];

          // Sort by time
          displayableEvents.sort((a, b) {
            return a.startTime.compareTo(b.startTime);
          });

          return displayableEvents;
        },
      );
    },
    loading: () => Stream.value([]),
    error: (_, __) => Stream.value([]),
  );
}
