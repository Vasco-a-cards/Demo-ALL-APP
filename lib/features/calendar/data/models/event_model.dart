// lib/features/calendar/data/models/event_model.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';

part 'event_model.freezed.dart';
part 'event_model.g.dart';

/// Enum for event categories
enum EventCategory {
  @JsonValue('medicalCare')
  medicalCare, // doctor visits, therapy, hospital, nurse, physiotherapy, cleaning/care
  @JsonValue('socialLeisure')
  socialLeisure, // family visits, calls, gatherings, community, walks, trips
  @JsonValue('specialEvents')
  specialEvents, // birthdays, anniversaries, holidays, celebrations
}

/// Enum for interval units (shared with medication)
enum EventIntervalUnit {
  @JsonValue('hours')
  hours,
  @JsonValue('days')
  days,
  @JsonValue('weeks')
  weeks,
  @JsonValue('months')
  months,
  @JsonValue('years')
  years,
}

/// Base class for event frequency types (sealed class pattern)
@Freezed(unionKey: 'type')
sealed class EventFrequency with _$EventFrequency {
  /// All day event (single day or date range)
  const factory EventFrequency.allDay({
    required DateTime startDate,
    DateTime? endDate,
  }) = AllDayFrequency;

  /// Every day at a specific time
  const factory EventFrequency.everyDay({
    required String time, // Format: "HH:mm" (24h)
  }) = EveryDayEventFrequency;

  /// Specific days of week at a specific time
  const factory EventFrequency.weekdays({
    required List<int> weekDays, // 1=Monday, 7=Sunday (ISO 8601)
    required String time, // Format: "HH:mm" (24h)
  }) = WeekdaysFrequency;

  /// Custom interval (every X hours/days/weeks/months/years)
  const factory EventFrequency.custom({
    required int intervalValue,
    required EventIntervalUnit unit,
    required String time, // Format: "HH:mm" (24h)
  }) = CustomEventFrequency;

  factory EventFrequency.fromJson(Map<String, dynamic> json) =>
      _$EventFrequencyFromJson(json);
}

/// Main Event model
@freezed
class Event with _$Event {
  const factory Event({
    @JsonKey(name: 'id') String? id,
    required String title,
    required EventCategory category,
    required String groupId,
    required EventFrequency frequency,
    @Default(true) bool isActive,
    @TimestampConverter() required Timestamp createdAt,
    required String timeZone, // IANA timezone (e.g., "Europe/Lisbon")
    @TimestampConverter() Timestamp? occurrencesGeneratedUntil,

    // Optional fields
    String? description,
    String? location,
    @Default([]) List<String> participants,
    @Default(15) int reminderMinutesBefore,
    @Default(false) bool useAlarm,

    // Metadata
    required String createdBy,
  }) = _Event;

  factory Event.fromJson(Map<String, dynamic> json) =>
      _$EventFromJson(json);
}
