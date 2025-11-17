// lib/features/health/domain/entities/gds5_assessment.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'gds5_assessment.freezed.dart';
part 'gds5_assessment.g.dart';

/// Timestamp converter for Firestore
class TimestampConverter implements JsonConverter<DateTime, Timestamp> {
  const TimestampConverter();

  @override
  DateTime fromJson(Timestamp timestamp) => timestamp.toDate();

  @override
  Timestamp toJson(DateTime dateTime) => Timestamp.fromDate(dateTime);
}

/// GDS-5 (Geriatric Depression Scale - 5 questions) Assessment
///
/// A short screening tool for depression in elderly patients.
/// Score interpretation:
/// - 0-1: Normal (no depression)
/// - 2+: Suggestive of depression (further evaluation needed)
@freezed
class Gds5Assessment with _$Gds5Assessment {
  const factory Gds5Assessment({
    @JsonKey(name: 'id') String? id,
    required String userId,
    required String groupId,

    /// Date this assessment was started (week start date)
    @TimestampConverter() required DateTime assessmentDate,

    /// Answers to the 5 questions (key: question index 0-4, value: true/false)
    /// Questions:
    /// 0. "Are you basically satisfied with your life?" (No = concerning)
    /// 1. "Do you feel that your life is empty?" (Yes = concerning)
    /// 2. "Are you afraid that something bad is going to happen to you?" (Yes = concerning)
    /// 3. "Do you feel happy most of the time?" (No = concerning)
    /// 4. "Do you often feel helpless?" (Yes = concerning)
    required Map<String, bool> answers,

    /// Total score (0-5): number of "concerning" answers
    required int totalScore,

    /// When this assessment was completed
    @TimestampConverter() DateTime? completedAt,

    /// Who recorded this assessment
    String? recordedBy,
  }) = _Gds5Assessment;

  factory Gds5Assessment.fromJson(Map<String, dynamic> json) =>
      _$Gds5AssessmentFromJson(json);
}

/// Extension to add helper methods
extension Gds5AssessmentExtension on Gds5Assessment {
  /// Check if assessment is complete (all 5 questions answered)
  bool get isComplete => answers.length == 5 && completedAt != null;

  /// Get interpretation of the score
  String get interpretation {
    if (totalScore <= 1) {
      return 'Normal (no depression indicated)';
    } else {
      return 'Suggestive of depression (further evaluation recommended)';
    }
  }

  /// Get severity level
  DepressionSeverity get severity {
    if (totalScore <= 1) return DepressionSeverity.normal;
    if (totalScore <= 2) return DepressionSeverity.mild;
    if (totalScore <= 3) return DepressionSeverity.moderate;
    return DepressionSeverity.severe;
  }

  /// Get list of concerning question indices (0-based)
  List<int> get concerningQuestions {
    final List<int> concerning = [];
    // Question 0: satisfied with life (No = concerning)
    if (answers['0'] == false) concerning.add(0);
    // Question 1: life is empty (Yes = concerning)
    if (answers['1'] == true) concerning.add(1);
    // Question 2: afraid something bad will happen (Yes = concerning)
    if (answers['2'] == true) concerning.add(2);
    // Question 3: feel happy (No = concerning)
    if (answers['3'] == false) concerning.add(3);
    // Question 4: feel helpless (Yes = concerning)
    if (answers['4'] == true) concerning.add(4);
    return concerning;
  }
}

/// Depression severity levels
enum DepressionSeverity {
  normal,
  mild,
  moderate,
  severe,
}

/// Extension for DepressionSeverity
extension DepressionSeverityExtension on DepressionSeverity {
  String get label {
    switch (this) {
      case DepressionSeverity.normal:
        return 'Normal';
      case DepressionSeverity.mild:
        return 'Mild';
      case DepressionSeverity.moderate:
        return 'Moderate';
      case DepressionSeverity.severe:
        return 'Severe';
    }
  }

  /// Get color for severity level
  int get colorValue {
    switch (this) {
      case DepressionSeverity.normal:
        return 0xFF4CAF50; // Green
      case DepressionSeverity.mild:
        return 0xFFFFC107; // Amber
      case DepressionSeverity.moderate:
        return 0xFFFF9800; // Orange
      case DepressionSeverity.severe:
        return 0xFFF44336; // Red
    }
  }
}

/// GDS-5 Questions (for reference)
class Gds5Questions {
  static const List<String> questions = [
    'Are you basically satisfied with your life?',
    'Do you feel that your life is empty?',
    'Are you afraid that something bad is going to happen to you?',
    'Do you feel happy most of the time?',
    'Do you often feel helpless?',
  ];

  /// Which answer is concerning for each question
  static const List<bool> concerningAnswers = [
    false, // Q0: No is concerning
    true,  // Q1: Yes is concerning
    true,  // Q2: Yes is concerning
    false, // Q3: No is concerning
    true,  // Q4: Yes is concerning
  ];
}
