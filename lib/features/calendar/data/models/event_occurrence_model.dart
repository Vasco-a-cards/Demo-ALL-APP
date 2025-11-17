// lib/features/calendar/data/models/event_occurrence_model.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'package:app/features/calendar/data/models/event_model.dart';

part 'event_occurrence_model.freezed.dart';
part 'event_occurrence_model.g.dart';

/// Represents a reschedule of a specific event occurrence
@freezed
class EventOccurrenceReschedule with _$EventOccurrenceReschedule {
  const factory EventOccurrenceReschedule({
    required String userId,
    required String userName,
    @TimestampConverter() required Timestamp newScheduledTime,
    required String reason,
    @TimestampConverter() required Timestamp rescheduledAt,
  }) = _EventOccurrenceReschedule;

  factory EventOccurrenceReschedule.fromJson(Map<String, dynamic> json) =>
      _$EventOccurrenceRescheduleFromJson(json);
}

/// Represents a single event occurrence that has been scheduled
@freezed
class EventOccurrence with _$EventOccurrence {
  const factory EventOccurrence({
    @JsonKey(name: 'id') required String occurrenceId,
    required String eventId,
    required String groupId,

    // Denormalized fields to avoid extra queries in UI
    required String eventTitle,
    required EventCategory eventCategory,

    // The exact time when the event should occur
    @TimestampConverter() required Timestamp scheduledTime,

    // For all-day events
    @Default(false) bool isAllDay,

    // Current status of the occurrence
    @Default(OccurrenceStatus.scheduled) OccurrenceStatus status,

    // Optional fields (denormalized)
    String? description,
    String? location,
    @Default([]) List<String> participants,

    // Multi-user confirmations
    @Default([]) List<OccurrenceConfirmation> confirmations,

    // Cancellation (if cancelled)
    OccurrenceCancellation? cancellation,

    // Reschedule (if rescheduled - overrides scheduledTime)
    EventOccurrenceReschedule? reschedule,

    // Legacy fields (kept for backward compatibility)
    @TimestampConverter() Timestamp? confirmedAt,
    @TimestampConverter() Timestamp? completedAt,
  }) = _EventOccurrence;

  factory EventOccurrence.fromJson(Map<String, dynamic> json) =>
      _$EventOccurrenceFromJson(json);
}
