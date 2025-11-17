// lib/features/health/domain/entities/mini_cog_assessment.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'mini_cog_assessment.freezed.dart';
part 'mini_cog_assessment.g.dart';

/// Timestamp converter for Firestore
class TimestampConverter implements JsonConverter<DateTime, Timestamp> {
  const TimestampConverter();

  @override
  DateTime fromJson(Timestamp timestamp) => timestamp.toDate();

  @override
  Timestamp toJson(DateTime dateTime) => Timestamp.fromDate(dateTime);
}

/// Mini-Cog Assessment
///
/// A brief cognitive screening tool that combines word recall with clock drawing.
/// Score interpretation:
/// - 0-2: Positive screen for dementia (further evaluation needed)
/// - 3-5: Negative screen for dementia
@freezed
class MiniCogAssessment with _$MiniCogAssessment {
  const factory MiniCogAssessment({
    @JsonKey(name: 'id') String? id,
    required String userId,
    required String groupId,

    /// Date this assessment was performed
    @TimestampConverter() required DateTime assessmentDate,

    /// Recall score: Number of words recalled out of 3 (0-3)
    /// Patient is asked to remember 3 words, then recall them after clock drawing
    required int recallScore,

    /// Clock drawing score (0-2)
    /// 0: Abnormal (incorrect time or other errors)
    /// 2: Normal (all numbers present, hands showing correct time)
    /// In simplified version, we may just store if it was attempted
    int? clockScore,

    /// URL to stored clock drawing image (optional)
    String? clockDrawingUrl,

    /// Total score (0-5)
    /// If clock is normal (2): total = recall + 2
    /// If clock is abnormal (0): total = recall only
    /// Simplified: total = recall (if no clock scoring available)
    required int totalScore,

    /// When this assessment was completed
    @TimestampConverter() DateTime? completedAt,

    /// Who recorded this assessment
    String? recordedBy,

    /// Optional notes
    String? notes,
  }) = _MiniCogAssessment;

  factory MiniCogAssessment.fromJson(Map<String, dynamic> json) =>
      _$MiniCogAssessmentFromJson(json);
}

/// Extension to add helper methods
extension MiniCogAssessmentExtension on MiniCogAssessment {
  /// Check if assessment is complete
  bool get isComplete => completedAt != null;

  /// Check if clock drawing was performed
  bool get hasClockDrawing => clockScore != null || clockDrawingUrl != null;

  /// Get interpretation
  String get interpretation {
    if (totalScore >= 3) {
      return 'Negative screen for dementia';
    } else {
      return 'Positive screen for dementia (further evaluation recommended)';
    }
  }

  /// Get cognitive status
  CognitiveStatus get cognitiveStatus {
    if (totalScore >= 4) return CognitiveStatus.normal;
    if (totalScore == 3) return CognitiveStatus.mildImpairment;
    if (totalScore >= 1) return CognitiveStatus.moderateImpairment;
    return CognitiveStatus.severeImpairment;
  }

  /// Get detailed breakdown
  String get detailedBreakdown {
    final buffer = StringBuffer();
    buffer.writeln('Word Recall: $recallScore/3');
    if (clockScore != null) {
      buffer.writeln('Clock Drawing: ${clockScore == 2 ? "Normal" : "Abnormal"}');
    }
    buffer.write('Total Score: $totalScore/5');
    return buffer.toString();
  }
}

/// Cognitive status levels
enum CognitiveStatus {
  normal,
  mildImpairment,
  moderateImpairment,
  severeImpairment,
}

extension CognitiveStatusExtension on CognitiveStatus {
  String get label {
    switch (this) {
      case CognitiveStatus.normal:
        return 'Normal Cognition';
      case CognitiveStatus.mildImpairment:
        return 'Mild Impairment';
      case CognitiveStatus.moderateImpairment:
        return 'Moderate Impairment';
      case CognitiveStatus.severeImpairment:
        return 'Severe Impairment';
    }
  }

  int get colorValue {
    switch (this) {
      case CognitiveStatus.normal:
        return 0xFF4CAF50; // Green
      case CognitiveStatus.mildImpairment:
        return 0xFFFFC107; // Amber
      case CognitiveStatus.moderateImpairment:
        return 0xFFFF9800; // Orange
      case CognitiveStatus.severeImpairment:
        return 0xFFF44336; // Red
    }
  }
}

/// Mini-Cog Instructions
class MiniCogInstructions {
  static const String wordRecallInstructions = '''
1. Tell the patient: "I am going to say three words. Please listen carefully and repeat them after me."
2. Say three unrelated words clearly (e.g., "Banana, Sunrise, Chair")
3. Ask patient to repeat them immediately
4. Tell patient: "Remember these words. I will ask you to repeat them again in a few minutes."
5. Proceed to clock drawing test
6. After clock drawing, ask: "What were the three words I asked you to remember?"
7. Score: 1 point for each word correctly recalled (0-3)
''';

  static const String clockDrawingInstructions = '''
1. Give patient blank paper and pen
2. Say: "Draw a clock. Put in all the numbers and set the time to 10 past 11."
3. Scoring:
   - Normal (2 points): All numbers 1-12 present in correct positions, hands pointing to 11 and 2
   - Abnormal (0 points): Any errors in number placement or hand position
4. Do not give additional instructions or hints
''';

  static const List<String> sampleWords = [
    'Banana, Sunrise, Chair',
    'Leader, Season, Table',
    'Village, Kitchen, Baby',
    'River, Nation, Finger',
    'Captain, Garden, Picture',
  ];
}
