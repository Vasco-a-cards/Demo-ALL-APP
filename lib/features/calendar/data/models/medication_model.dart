// lib/features/calendar/data/models/medication_model.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';

part 'medication_model.freezed.dart';
part 'medication_model.g.dart';

/// Represents a single dosage with time and quantity
@freezed
class Dosage with _$Dosage {
  const factory Dosage({
    required String time, // Format: "HH:mm" (24h)
    required double quantity,
  }) = _Dosage;

  factory Dosage.fromJson(Map<String, dynamic> json) =>
      _$DosageFromJson(json);
}

/// Enum for interval units
enum IntervalUnit {
  @JsonValue('hours')
  hours,
  @JsonValue('days')
  days,
  @JsonValue('weeks')
  weeks,
}

/// Base class for frequency types (sealed class pattern)
@Freezed(unionKey: 'type')
sealed class Frequency with _$Frequency {
  const factory Frequency.everyDay({
    required List<Dosage> dosages,
  }) = EveryDayFrequency;

  const factory Frequency.specificDays({
    required List<int> weekDays, // 1=Monday, 7=Sunday (ISO 8601)
    required List<Dosage> dosages,
  }) = SpecificDaysFrequency;

  const factory Frequency.interval({
    required int intervalValue,
    required IntervalUnit unit,
    required List<Dosage> dosages,
  }) = IntervalFrequency;

  factory Frequency.fromJson(Map<String, dynamic> json) =>
      _$FrequencyFromJson(json);
}

/// Main Medication model
@freezed
class Medication with _$Medication {
  const factory Medication({
    @JsonKey(name: 'id') String? id,
    required String name,
    required String type, // "Pill", "Liquid", "Injection", etc.
    required String groupId,
    required Frequency frequency,
    @Default(true) bool isActive,
    @TimestampConverter() required Timestamp createdAt,
    @TimestampConverter() required Timestamp startDate,
    required String timeZone, // IANA timezone (e.g., "Europe/Lisbon")
    @TimestampConverter() Timestamp? occurrencesGeneratedUntil,

    // Optional fields
    @TimestampConverter() Timestamp? endDate,
    @Default(15) int reminderMinutesBefore,
    @Default(false) bool useAlarm,

    // Food timing
    @Default(FoodTiming.anytime) FoodTiming foodTiming,
    String? foodTimingNotes,
  }) = _Medication;

  factory Medication.fromJson(Map<String, dynamic> json) =>
      _$MedicationFromJson(json);
}
