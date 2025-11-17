// lib/features/calendar/data/models/medication_occurrence_model.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'medication_occurrence_model.freezed.dart';
part 'medication_occurrence_model.g.dart';

/// Enum for the different states of an occurrence
enum OccurrenceStatus {
  @JsonValue('scheduled')
  scheduled,
  @JsonValue('taken')
  taken,
  @JsonValue('skipped')
  skipped,
  @JsonValue('cancelled')
  cancelled,
}

/// Enum for food timing instructions
enum FoodTiming {
  @JsonValue('anytime')
  anytime,
  @JsonValue('withFood')
  withFood,
  @JsonValue('afterFood')
  afterFood,
  @JsonValue('beforeFood')
  beforeFood,
  @JsonValue('empty')
  empty, // Empty stomach (1h before or 2h after meals)
}

/// Custom converter for Firestore Timestamp
class TimestampConverter implements JsonConverter<Timestamp, Timestamp> {
  const TimestampConverter();

  @override
  Timestamp fromJson(Timestamp timestamp) {
    return timestamp;
  }

  @override
  Timestamp toJson(Timestamp timestamp) => timestamp;
}

/// Represents a confirmation by a group member
@freezed
class OccurrenceConfirmation with _$OccurrenceConfirmation {
  const factory OccurrenceConfirmation({
    required String userId,
    required String userName,
    @TimestampConverter() required Timestamp confirmedAt,
    @TimestampConverter() Timestamp? takenAt, // When actually taken (if specified)
  }) = _OccurrenceConfirmation;

  factory OccurrenceConfirmation.fromJson(Map<String, dynamic> json) =>
      _$OccurrenceConfirmationFromJson(json);
}

/// Represents a cancellation of an occurrence
@freezed
class OccurrenceCancellation with _$OccurrenceCancellation {
  const factory OccurrenceCancellation({
    required String userId,
    required String userName,
    required String reason,
    @TimestampConverter() required Timestamp cancelledAt,
  }) = _OccurrenceCancellation;

  factory OccurrenceCancellation.fromJson(Map<String, dynamic> json) =>
      _$OccurrenceCancellationFromJson(json);
}

/// Represents a reschedule of a specific occurrence
@freezed
class OccurrenceReschedule with _$OccurrenceReschedule {
  const factory OccurrenceReschedule({
    required String userId,
    required String userName,
    @TimestampConverter() required Timestamp newScheduledTime,
    required double newQuantity,
    required FoodTiming newFoodTiming,
    String? newFoodTimingNotes,
    required String reason,
    @TimestampConverter() required Timestamp rescheduledAt,
  }) = _OccurrenceReschedule;

  factory OccurrenceReschedule.fromJson(Map<String, dynamic> json) =>
      _$OccurrenceRescheduleFromJson(json);
}

/// Represents a single medication occurrence that has been scheduled
@freezed
class MedicationOccurrence with _$MedicationOccurrence {
  const factory MedicationOccurrence({
    @JsonKey(name: 'id') required String occurrenceId,
    required String medicationId,
    required String groupId,

    // Denormalized fields to avoid extra queries in UI
    required String medicationName,
    required String medicationType,

    // The exact time when the medication should be taken
    @TimestampConverter() required Timestamp scheduledTime,

    required double quantity,

    // Current status of the occurrence
    @Default(OccurrenceStatus.scheduled) OccurrenceStatus status,

    // Food timing instructions (denormalized)
    @Default(FoodTiming.anytime) FoodTiming foodTiming,
    String? foodTimingNotes,

    // Multi-user confirmations
    @Default([]) List<OccurrenceConfirmation> confirmations,

    // Cancellation (if cancelled)
    OccurrenceCancellation? cancellation,

    // Reschedule (if rescheduled - overrides scheduledTime, quantity, foodTiming)
    OccurrenceReschedule? reschedule,

    // Legacy fields (kept for backward compatibility)
    @TimestampConverter() Timestamp? confirmedAt, // Deprecated: use confirmations list
    @TimestampConverter() Timestamp? takenAt, // Deprecated: use confirmations list
  }) = _MedicationOccurrence;

  factory MedicationOccurrence.fromJson(Map<String, dynamic> json) =>
      _$MedicationOccurrenceFromJson(json);
}
