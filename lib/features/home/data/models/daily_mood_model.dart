// lib/features/home/data/models/daily_mood_model.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';

part 'daily_mood_model.freezed.dart';
part 'daily_mood_model.g.dart';

/// Enum for patient mood
enum PatientMood {
  @JsonValue('veryHappy')
  veryHappy,
  @JsonValue('happy')
  happy,
  @JsonValue('neutral')
  neutral,
  @JsonValue('sad')
  sad,
  @JsonValue('angry')
  angry,
}

/// Extension to get labels and emojis for moods
extension PatientMoodExtension on PatientMood {
  String get label {
    switch (this) {
      case PatientMood.veryHappy:
        return 'Very Happy';
      case PatientMood.happy:
        return 'Good';
      case PatientMood.neutral:
        return 'Okay';
      case PatientMood.sad:
        return 'Sad';
      case PatientMood.angry:
        return 'Angry';
    }
  }

  String get emoji {
    switch (this) {
      case PatientMood.veryHappy:
        return '🤩';
      case PatientMood.happy:
        return '🥰';
      case PatientMood.neutral:
        return '😶';
      case PatientMood.sad:
        return '😟';
      case PatientMood.angry:
        return '😡';
    }
  }
}

/// Enum for sleep quality rating
enum SleepQuality {
  @JsonValue(1)
  veryPoor,
  @JsonValue(2)
  poor,
  @JsonValue(3)
  fair,
  @JsonValue(4)
  good,
  @JsonValue(5)
  veryGood,
}

/// Extension to get labels and emojis for sleep quality
extension SleepQualityExtension on SleepQuality {
  String get label {
    switch (this) {
      case SleepQuality.veryPoor:
        return 'Very Poor';
      case SleepQuality.poor:
        return 'Poor';
      case SleepQuality.fair:
        return 'Fair';
      case SleepQuality.good:
        return 'Good';
      case SleepQuality.veryGood:
        return 'Very Good';
    }
  }

  String get emoji {
    switch (this) {
      case SleepQuality.veryPoor:
        return '😴';
      case SleepQuality.poor:
        return '😕';
      case SleepQuality.fair:
        return '😐';
      case SleepQuality.good:
        return '😌';
      case SleepQuality.veryGood:
        return '🤩';
    }
  }

  int get value {
    switch (this) {
      case SleepQuality.veryPoor:
        return 1;
      case SleepQuality.poor:
        return 2;
      case SleepQuality.fair:
        return 3;
      case SleepQuality.good:
        return 4;
      case SleepQuality.veryGood:
        return 5;
    }
  }

  static SleepQuality fromValue(int value) {
    switch (value) {
      case 1:
        return SleepQuality.veryPoor;
      case 2:
        return SleepQuality.poor;
      case 3:
        return SleepQuality.fair;
      case 4:
        return SleepQuality.good;
      case 5:
        return SleepQuality.veryGood;
      default:
        return SleepQuality.fair;
    }
  }
}

/// Model for storing daily mood and sleep data
@freezed
class DailyMood with _$DailyMood {
  const factory DailyMood({
    @JsonKey(name: 'id') String? id,
    required String userId,
    required String groupId,
    @TimestampConverter() required Timestamp date,
    required PatientMood mood,
    String? notes,
    @TimestampConverter() required Timestamp createdAt,
    @TimestampConverter() Timestamp? updatedAt,
    String? recordedBy, // User who recorded the mood
    // Sleep-related fields (optional for backward compatibility)
    String? bedtime, // Format: "HH:mm" (e.g., "22:30")
    String? waketime, // Format: "HH:mm" (e.g., "07:00")
    double? sleepHours, // Total hours of sleep (e.g., 7.5)
    int? awakenings, // Number of times woken up during night
    @JsonKey(name: 'sleepQuality') int? sleepQualityValue, // 1-5 rating
  }) = _DailyMood;

  factory DailyMood.fromJson(Map<String, dynamic> json) =>
      _$DailyMoodFromJson(json);
}

/// Extension to add helper methods to DailyMood
extension DailyMoodExtension on DailyMood {
  /// Get sleep quality as enum (if available)
  SleepQuality? get sleepQuality {
    if (sleepQualityValue == null) return null;
    return SleepQualityExtension.fromValue(sleepQualityValue!);
  }

  /// Check if sleep data has been recorded
  bool get hasSleepData {
    return bedtime != null ||
        waketime != null ||
        sleepHours != null ||
        sleepQualityValue != null;
  }

  /// Create a copy with sleep quality enum
  DailyMood copyWithSleepQuality(SleepQuality? quality) {
    return copyWith(sleepQualityValue: quality?.value);
  }
}
