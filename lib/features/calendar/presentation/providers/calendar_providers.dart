// lib/features/calendar/presentation/providers/calendar_providers.dart

import 'package:app/features/calendar/domain/entities/calendar_view_type.dart';
import 'package:app/features/calendar/domain/entities/displayable_event.dart';
import 'package:app/features/calendar/data/providers/repository_providers.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:rxdart/rxdart.dart';

part 'calendar_providers.g.dart';

/// Provider for the calendar format (week or month view)
@riverpod
class CalendarFormatState extends _$CalendarFormatState {
  @override
  CalendarFormat build() {
    return CalendarFormat.week; // Start with week view
  }

  void setFormat(CalendarFormat format) {
    state = format;
  }

  void toggleFormat() {
    state = state == CalendarFormat.week
        ? CalendarFormat.month
        : CalendarFormat.week;
  }
}

/// Provider for the focused date (controlled by swipe gestures)
@riverpod
class FocusedDate extends _$FocusedDate {
  @override
  DateTime build() {
    // Start with today, normalized to midnight
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  void setDate(DateTime newDate) {
    state = DateTime(newDate.year, newDate.month, newDate.day);
  }
}

/// Provider for the selected date (tapped by user)
@riverpod
class SelectedDate extends _$SelectedDate {
  @override
  DateTime build() {
    // Start with today, normalized to midnight
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  void setDate(DateTime newDate) {
    state = DateTime(newDate.year, newDate.month, newDate.day);
  }
}

/// Provider for the current tab view (Medication or Events)
@riverpod
class CalendarViewTypeState extends _$CalendarViewTypeState {
  @override
  CalendarViewType build() {
    return CalendarViewType.medication; // Start with medication view
  }

  void setViewType(CalendarViewType type) {
    state = type;
  }

  void toggleViewType() {
    state = state == CalendarViewType.medication
        ? CalendarViewType.events
        : CalendarViewType.medication;
  }
}

/// Provider to fetch ALL events for a specific day (medications, events, routines)
@riverpod
Stream<List<DisplayableEvent>> eventsForDay(
  EventsForDayRef ref,
  DateTime day,
) {
  // Get user profile to access groupId
  final userProfileAsync = ref.watch(currentUserProfileProvider);

  return userProfileAsync.when(
    data: (userProfile) {
      if (userProfile == null || userProfile.groupId == null) {
        return Stream.value([]);
      }

      final groupId = userProfile.groupId!;

      // Get all repositories
      final medicationOccurrenceRepo = ref.watch(occurrenceRepositoryProvider);
      final eventOccurrenceRepo = ref.watch(eventOccurrenceRepositoryProvider);
      final routineOccurrenceRepo = ref.watch(routineOccurrenceRepositoryProvider);

      // Combine all three streams using Rx.combineLatest3
      return Rx.combineLatest3(
        medicationOccurrenceRepo.getOccurrencesByGroupAndDate(
          groupId: groupId,
          date: day,
        ),
        eventOccurrenceRepo.getOccurrencesByGroupAndDate(groupId, day),
        routineOccurrenceRepo.getOccurrencesByGroupAndDate(groupId, day),
        (medications, events, routines) {
          final List<DisplayableEvent> allEvents = [];

          // Add medication occurrences
          allEvents.addAll(
            medications.map((occ) => MedicationDisplayableEvent(occ)),
          );

          // Add event occurrences
          allEvents.addAll(
            events.map((occ) => EventDisplayableEvent(occ)),
          );

          // Add routine occurrences
          allEvents.addAll(
            routines.map((occ) => RoutineDisplayableEvent(occ)),
          );

          // Sort all events by time, then by type (events before routines)
          allEvents.sort((a, b) {
            final timeCompare = a.startTime.compareTo(b.startTime);
            if (timeCompare != 0) return timeCompare;

            // If same time, prioritize: medication -> event -> routine
            final typeOrder = {
              DisplayableEventType.medication: 0,
              DisplayableEventType.event: 1,
              DisplayableEventType.routine: 2,
            };

            return (typeOrder[a.type] ?? 99).compareTo(typeOrder[b.type] ?? 99);
          });

          return allEvents;
        },
      );
    },
    loading: () => Stream.value([]),
    error: (_, __) => Stream.value([]),
  );
}

/// Provider to get filtered events based on current view type
@riverpod
Stream<List<DisplayableEvent>> filteredEventsForSelectedDay(
  FilteredEventsForSelectedDayRef ref,
) {
  final selectedDay = ref.watch(selectedDateProvider);
  final viewType = ref.watch(calendarViewTypeStateProvider);

  // Get all events for the selected day
  return ref.watch(eventsForDayProvider(selectedDay)).when(
    data: (allEvents) {
      // Filter events based on view type
      if (viewType == CalendarViewType.medication) {
        return Stream.value(
          allEvents
              .where((event) => event.type == DisplayableEventType.medication)
              .toList(),
        );
      } else {
        // Events view shows events and routines (NOT medications)
        return Stream.value(
          allEvents
              .where((event) =>
                  event.type == DisplayableEventType.event ||
                  event.type == DisplayableEventType.routine)
              .toList(),
        );
      }
    },
    loading: () => Stream.value([]),
    error: (_, __) => Stream.value([]),
  );
}
