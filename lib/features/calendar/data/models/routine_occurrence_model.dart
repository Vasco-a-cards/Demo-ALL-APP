// lib/features/calendar/data/models/routine_occurrence_model.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'package:app/features/calendar/data/models/routine_model.dart';

part 'routine_occurrence_model.freezed.dart';
part 'routine_occurrence_model.g.dart';

/// Represents a reschedule of a specific routine occurrence
@freezed
class RoutineOccurrenceReschedule with _$RoutineOccurrenceReschedule {
  const factory RoutineOccurrenceReschedule({
    required String userId,
    required String userName,
    @TimestampConverter() required Timestamp newScheduledTime,
    required String reason,
    @TimestampConverter() required Timestamp rescheduledAt,
  }) = _RoutineOccurrenceReschedule;

  factory RoutineOccurrenceReschedule.fromJson(Map<String, dynamic> json) =>
      _$RoutineOccurrenceRescheduleFromJson(json);
}

/// Represents a single routine occurrence that has been scheduled
@freezed
class RoutineOccurrence with _$RoutineOccurrence {
  const factory RoutineOccurrence({
    @JsonKey(name: 'id') required String occurrenceId,
    required String routineId,
    required String groupId,
    required String patientId,

    // Denormalized fields to avoid extra queries in UI
    required String routineTitle,
    required RoutineCategory routineCategory,

    // The exact time when the routine should occur
    @TimestampConverter() required Timestamp scheduledTime,

    // Current status of the occurrence
    @Default(OccurrenceStatus.scheduled) OccurrenceStatus status,

    // Optional fields (denormalized)
    String? goal,
    @Default([]) List<String> participants,
    String? positiveReinforcement,

    // Multi-user confirmations (for adherence tracking)
    @Default([]) List<OccurrenceConfirmation> confirmations,

    // Cancellation (if cancelled)
    OccurrenceCancellation? cancellation,

    // Reschedule (if rescheduled - overrides scheduledTime)
    RoutineOccurrenceReschedule? reschedule,

    // Legacy fields (kept for backward compatibility)
    @TimestampConverter() Timestamp? confirmedAt,
    @TimestampConverter() Timestamp? completedAt,
  }) = _RoutineOccurrence;

  factory RoutineOccurrence.fromJson(Map<String, dynamic> json) =>
      _$RoutineOccurrenceFromJson(json);
}
