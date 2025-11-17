// lib/features/calendar/data/models/routine_model.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';

part 'routine_model.freezed.dart';
part 'routine_model.g.dart';

/// Enum for routine categories
enum RoutineCategory {
  @JsonValue('personalCare')
  personalCare, // hygiene, nutrition, sleep & rest
  @JsonValue('mobilityHousehold')
  mobilityHousehold, // physical activity and chores
  @JsonValue('cognitiveSocial')
  cognitiveSocial, // puzzles, reading, family calls, community activities
  @JsonValue('medicalSelfChecks')
  medicalSelfChecks, // blood pressure, glucose, weight logging (non-prescriptive)
}

/// Enum for routine interval units
enum RoutineIntervalUnit {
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

/// Base class for routine frequency types (sealed class pattern)
@Freezed(unionKey: 'type')
sealed class RoutineFrequency with _$RoutineFrequency {
  /// Every day at a specific time
  const factory RoutineFrequency.everyDay({
    required String time, // Format: "HH:mm" (24h)
  }) = EveryDayRoutineFrequency;

  /// Specific days of week at a specific time
  const factory RoutineFrequency.weekdays({
    required List<int> weekDays, // 1=Monday, 7=Sunday (ISO 8601)
    required String time, // Format: "HH:mm" (24h)
  }) = WeekdaysRoutineFrequency;

  /// Custom interval (every X hours/days/weeks/months/years)
  const factory RoutineFrequency.custom({
    required int intervalValue,
    required RoutineIntervalUnit unit,
    required String time, // Format: "HH:mm" (24h)
  }) = CustomRoutineFrequency;

  factory RoutineFrequency.fromJson(Map<String, dynamic> json) =>
      _$RoutineFrequencyFromJson(json);
}

/// Represents a single step within a routine
@freezed
class RoutineStep with _$RoutineStep {
  const factory RoutineStep({
    required String description,
    String? iconName,
  }) = _RoutineStep;

  factory RoutineStep.fromJson(Map<String, dynamic> json) =>
      _$RoutineStepFromJson(json);
}

/// Main routine model
@freezed
class Routine with _$Routine {
  const factory Routine({
    @JsonKey(name: 'id') String? id,
    required String groupId,
    required String patientId,

    // Main details
    required String title,
    String? goal,
    @Default(RoutineCategory.personalCare) RoutineCategory category,

    // Routine structure
    @Default([]) List<RoutineStep> steps,

    // Scheduling
    required RoutineFrequency frequency,
    @Default(true) bool isActive,
    @TimestampConverter() required Timestamp createdAt,
    @TimestampConverter() required Timestamp startDate,
    required String timeZone, // IANA timezone (e.g., "Europe/Lisbon")
    @TimestampConverter() Timestamp? occurrencesGeneratedUntil,
    @TimestampConverter() Timestamp? endDate,

    // People and reinforcement
    @Default([]) List<String> participants,
    String? positiveReinforcement,

    // Optional fields
    @Default(15) int reminderMinutesBefore,
    @Default(false) bool useAlarm,

    // Metadata
    required String createdBy,
  }) = _Routine;

  factory Routine.fromJson(Map<String, dynamic> json) =>
      _$RoutineFromJson(json);
}
