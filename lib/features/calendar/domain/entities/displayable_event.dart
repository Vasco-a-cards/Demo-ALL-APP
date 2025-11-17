// lib/features/calendar/domain/entities/displayable_event.dart

import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'package:app/features/calendar/data/models/event_occurrence_model.dart';
import 'package:app/features/calendar/data/models/routine_occurrence_model.dart';

/// Enum for UI to differentiate event types
enum DisplayableEventType {
  medication,
  event,
  routine,
}

/// Abstract base class for calendar events displayed in the UI
abstract class DisplayableEvent {
  final DateTime startTime;
  final String title;
  final DisplayableEventType type;
  final dynamic originalEvent;

  DisplayableEvent({
    required this.startTime,
    required this.title,
    required this.type,
    required this.originalEvent,
  });

  /// Sort events by time
  static int compareByTime(DisplayableEvent a, DisplayableEvent b) {
    return a.startTime.compareTo(b.startTime);
  }
}

/// Concrete implementation for medication events
class MedicationDisplayableEvent extends DisplayableEvent {
  MedicationDisplayableEvent(MedicationOccurrence occurrence)
      : super(
          startTime: (occurrence.reschedule?.newScheduledTime ?? occurrence.scheduledTime).toDate(),
          title: occurrence.medicationName,
          type: DisplayableEventType.medication,
          originalEvent: occurrence,
        );

  MedicationOccurrence get medication => originalEvent as MedicationOccurrence;
}

/// Concrete implementation for event occurrences
class EventDisplayableEvent extends DisplayableEvent {
  EventDisplayableEvent(EventOccurrence occurrence)
      : super(
          startTime: (occurrence.reschedule?.newScheduledTime ?? occurrence.scheduledTime).toDate(),
          title: occurrence.eventTitle,
          type: DisplayableEventType.event,
          originalEvent: occurrence,
        );

  EventOccurrence get event => originalEvent as EventOccurrence;
}

/// Concrete implementation for routine occurrences
class RoutineDisplayableEvent extends DisplayableEvent {
  RoutineDisplayableEvent(RoutineOccurrence occurrence)
      : super(
          startTime: (occurrence.reschedule?.newScheduledTime ?? occurrence.scheduledTime).toDate(),
          title: occurrence.routineTitle,
          type: DisplayableEventType.routine,
          originalEvent: occurrence,
        );

  RoutineOccurrence get routine => originalEvent as RoutineOccurrence;
}
