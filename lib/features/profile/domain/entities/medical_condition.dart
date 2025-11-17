// lib/features/profile/domain/entities/medical_condition.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'medical_condition.freezed.dart';
part 'medical_condition.g.dart';

/// Timestamp converter for Firestore
class TimestampConverter implements JsonConverter<DateTime, Timestamp> {
  const TimestampConverter();

  @override
  DateTime fromJson(Timestamp timestamp) => timestamp.toDate();

  @override
  Timestamp toJson(DateTime dateTime) => Timestamp.fromDate(dateTime);
}

/// Medical Condition Entity
///
/// Represents a chronic or ongoing medical condition for a patient
@freezed
class MedicalCondition with _$MedicalCondition {
  const factory MedicalCondition({
    @JsonKey(name: 'id') String? id,
    required String patientId,
    required String groupId,

    /// Condition name (e.g., "Hypertension", "Type 2 Diabetes")
    required String name,

    /// When this condition was first diagnosed
    @TimestampConverter() DateTime? diagnosisDate,

    /// Severity level
    @Default(ConditionSeverity.moderate) ConditionSeverity severity,

    /// Additional notes about the condition
    String? notes,

    /// Whether this condition is currently active
    @Default(true) bool isActive,

    /// Treatment/medication for this condition
    String? treatment,

    /// Created timestamp
    @TimestampConverter() DateTime? createdAt,

    /// Last updated timestamp
    @TimestampConverter() DateTime? updatedAt,
  }) = _MedicalCondition;

  factory MedicalCondition.fromJson(Map<String, dynamic> json) =>
      _$MedicalConditionFromJson(json);
}

/// Extension to add helper methods
extension MedicalConditionExtension on MedicalCondition {
  /// Check if condition is chronic (diagnosed more than 6 months ago)
  bool get isChronic {
    if (diagnosisDate == null) return false;
    final duration = DateTime.now().difference(diagnosisDate!);
    return duration.inDays > 180; // 6 months
  }

  /// Get duration since diagnosis
  String get diagnosisDuration {
    if (diagnosisDate == null) return 'Unknown';
    final duration = DateTime.now().difference(diagnosisDate!);
    if (duration.inDays < 30) return '${duration.inDays} days';
    if (duration.inDays < 365) return '${(duration.inDays / 30).floor()} months';
    return '${(duration.inDays / 365).floor()} years';
  }

  /// Get color based on severity
  int get severityColor {
    return severity.colorValue;
  }
}

/// Severity levels for medical conditions
enum ConditionSeverity {
  @JsonValue('mild')
  mild,
  @JsonValue('moderate')
  moderate,
  @JsonValue('severe')
  severe,
}

extension ConditionSeverityExtension on ConditionSeverity {
  String get label {
    switch (this) {
      case ConditionSeverity.mild:
        return 'Mild';
      case ConditionSeverity.moderate:
        return 'Moderate';
      case ConditionSeverity.severe:
        return 'Severe';
    }
  }

  int get colorValue {
    switch (this) {
      case ConditionSeverity.mild:
        return 0xFFFFC107; // Amber
      case ConditionSeverity.moderate:
        return 0xFFFF9800; // Orange
      case ConditionSeverity.severe:
        return 0xFFF44336; // Red
    }
  }

  int get value {
    switch (this) {
      case ConditionSeverity.mild:
        return 1;
      case ConditionSeverity.moderate:
        return 2;
      case ConditionSeverity.severe:
        return 3;
    }
  }
}

/// Common medical conditions (for autocomplete/suggestions)
class CommonConditions {
  static const List<String> cardiovascular = [
    'Hypertension',
    'Coronary Artery Disease',
    'Heart Failure',
    'Atrial Fibrillation',
    'High Cholesterol',
  ];

  static const List<String> metabolic = [
    'Type 2 Diabetes',
    'Type 1 Diabetes',
    'Hyperthyroidism',
    'Hypothyroidism',
    'Obesity',
  ];

  static const List<String> neurological = [
    'Alzheimer\'s Disease',
    'Parkinson\'s Disease',
    'Dementia',
    'Epilepsy',
    'Migraine',
  ];

  static const List<String> respiratory = [
    'Asthma',
    'COPD',
    'Sleep Apnea',
    'Chronic Bronchitis',
  ];

  static const List<String> musculoskeletal = [
    'Arthritis',
    'Osteoporosis',
    'Back Pain',
    'Gout',
  ];

  static const List<String> other = [
    'Depression',
    'Anxiety Disorder',
    'Kidney Disease',
    'Liver Disease',
    'Cancer',
  ];

  static List<String> get all => [
        ...cardiovascular,
        ...metabolic,
        ...neurological,
        ...respiratory,
        ...musculoskeletal,
        ...other,
      ];
}
