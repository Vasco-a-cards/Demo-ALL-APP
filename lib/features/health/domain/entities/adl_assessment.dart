// lib/features/health/domain/entities/adl_assessment.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'adl_assessment.freezed.dart';
part 'adl_assessment.g.dart';

/// Timestamp converter for Firestore
class TimestampConverter implements JsonConverter<DateTime, Timestamp> {
  const TimestampConverter();

  @override
  DateTime fromJson(Timestamp timestamp) => timestamp.toDate();

  @override
  Timestamp toJson(DateTime dateTime) => Timestamp.fromDate(dateTime);
}

/// Functional score levels for ADL/IADL activities
enum FunctionalScore {
  @JsonValue('independent')
  independent,
  @JsonValue('needsAssistance')
  needsAssistance,
  @JsonValue('dependent')
  dependent,
}

/// Extension for FunctionalScore
extension FunctionalScoreExtension on FunctionalScore {
  String get label {
    switch (this) {
      case FunctionalScore.independent:
        return 'Independent';
      case FunctionalScore.needsAssistance:
        return 'Needs Assistance';
      case FunctionalScore.dependent:
        return 'Dependent';
    }
  }

  /// Numeric value for scoring (higher is better)
  int get numericValue {
    switch (this) {
      case FunctionalScore.independent:
        return 2;
      case FunctionalScore.needsAssistance:
        return 1;
      case FunctionalScore.dependent:
        return 0;
    }
  }

  /// Color for UI display
  int get colorValue {
    switch (this) {
      case FunctionalScore.independent:
        return 0xFF4CAF50; // Green
      case FunctionalScore.needsAssistance:
        return 0xFFFFC107; // Amber
      case FunctionalScore.dependent:
        return 0xFFF44336; // Red
    }
  }

  static FunctionalScore fromNumericValue(int value) {
    switch (value) {
      case 2:
        return FunctionalScore.independent;
      case 1:
        return FunctionalScore.needsAssistance;
      case 0:
      default:
        return FunctionalScore.dependent;
    }
  }
}

/// ADL/IADL Assessment Type
enum AdlType {
  @JsonValue('ADL')
  adl,
  @JsonValue('IADL')
  iadl,
}

extension AdlTypeExtension on AdlType {
  String get label {
    switch (this) {
      case AdlType.adl:
        return 'ADL (Activities of Daily Living)';
      case AdlType.iadl:
        return 'IADL (Instrumental Activities)';
    }
  }

  String get shortLabel {
    switch (this) {
      case AdlType.adl:
        return 'ADL';
      case AdlType.iadl:
        return 'IADL';
    }
  }
}

/// ADL/IADL (Activities of Daily Living) Assessment
///
/// Evaluates patient's ability to perform daily activities independently.
/// ADL: Basic activities (bathing, dressing, eating, etc.)
/// IADL: Instrumental activities (managing money, using phone, etc.)
@freezed
class AdlAssessment with _$AdlAssessment {
  const factory AdlAssessment({
    @JsonKey(name: 'id') String? id,
    required String userId,
    required String groupId,

    /// Date this assessment was performed
    @TimestampConverter() required DateTime assessmentDate,

    /// Type of assessment (ADL or IADL)
    required AdlType type,

    /// Responses to individual activities (key: activity ID, value: score)
    /// For ADL: bathing, dressing, toileting, transferring, continence, feeding
    /// For IADL: phone, shopping, food_prep, housekeeping, laundry, transport, meds, finances
    required Map<String, FunctionalScore> responses,

    /// Total numeric score (sum of all numeric values)
    required int totalScore,

    /// Maximum possible score for this assessment
    required int maxScore,

    /// When this assessment was completed
    @TimestampConverter() DateTime? completedAt,

    /// Who recorded this assessment
    String? recordedBy,

    /// Optional notes
    String? notes,
  }) = _AdlAssessment;

  factory AdlAssessment.fromJson(Map<String, dynamic> json) =>
      _$AdlAssessmentFromJson(json);
}

/// Extension to add helper methods
extension AdlAssessmentExtension on AdlAssessment {
  /// Check if assessment is complete
  bool get isComplete => responses.isNotEmpty && completedAt != null;

  /// Get percentage score
  double get percentageScore {
    if (maxScore == 0) return 0;
    return (totalScore / maxScore) * 100;
  }

  /// Get functional level based on percentage
  FunctionalLevel get functionalLevel {
    final percentage = percentageScore;
    if (percentage >= 80) return FunctionalLevel.high;
    if (percentage >= 50) return FunctionalLevel.moderate;
    return FunctionalLevel.low;
  }

  /// Get interpretation
  String get interpretation {
    switch (functionalLevel) {
      case FunctionalLevel.high:
        return 'High functional independence';
      case FunctionalLevel.moderate:
        return 'Moderate functional ability, some assistance needed';
      case FunctionalLevel.low:
        return 'Low functional ability, significant assistance required';
    }
  }

  /// Get number of activities by score level
  Map<FunctionalScore, int> get scoreDistribution {
    final Map<FunctionalScore, int> distribution = {
      FunctionalScore.independent: 0,
      FunctionalScore.needsAssistance: 0,
      FunctionalScore.dependent: 0,
    };

    for (final score in responses.values) {
      distribution[score] = (distribution[score] ?? 0) + 1;
    }

    return distribution;
  }

  /// Get activities that need assistance or are dependent
  List<String> get concerningActivities {
    return responses.entries
        .where((entry) => entry.value != FunctionalScore.independent)
        .map((entry) => entry.key)
        .toList();
  }
}

/// Functional independence levels
enum FunctionalLevel {
  high,
  moderate,
  low,
}

extension FunctionalLevelExtension on FunctionalLevel {
  String get label {
    switch (this) {
      case FunctionalLevel.high:
        return 'High Independence';
      case FunctionalLevel.moderate:
        return 'Moderate Independence';
      case FunctionalLevel.low:
        return 'Low Independence';
    }
  }

  int get colorValue {
    switch (this) {
      case FunctionalLevel.high:
        return 0xFF4CAF50; // Green
      case FunctionalLevel.moderate:
        return 0xFFFFC107; // Amber
      case FunctionalLevel.low:
        return 0xFFF44336; // Red
    }
  }
}

/// ADL Activities (Basic Activities of Daily Living)
class AdlActivities {
  static const Map<String, String> activities = {
    'bathing': 'Bathing/Showering',
    'dressing': 'Dressing',
    'toileting': 'Toileting',
    'transferring': 'Transferring (bed/chair)',
    'continence': 'Continence',
    'feeding': 'Feeding',
  };

  static const Map<String, AdlActivityDescription> descriptions = {
    'bathing': AdlActivityDescription(
      independent: 'Bathes self completely or needs help only with a single part',
      assistance: 'Needs help with more than one part of bathing',
    ),
    'dressing': AdlActivityDescription(
      independent: 'Gets clothes and dresses without any help',
      assistance: 'Needs help with dressing or staying dressed',
    ),
    'toileting': AdlActivityDescription(
      independent: 'Goes to toilet, uses it, and returns without help',
      assistance: 'Needs help with toileting or uses bedpan/commode',
    ),
    'transferring': AdlActivityDescription(
      independent: 'Moves in and out of bed/chair without help',
      assistance: 'Needs help moving or uses mechanical aids',
    ),
    'continence': AdlActivityDescription(
      independent: 'Controls bowel and bladder completely',
      assistance: 'Has occasional accidents or needs help',
    ),
    'feeding': AdlActivityDescription(
      independent: 'Feeds self without help',
      assistance: 'Needs help with feeding or uses feeding tube',
    ),
  };
}

/// IADL Activities (Instrumental Activities of Daily Living)
class IadlActivities {
  static const Map<String, String> activities = {
    'phone': 'Using Telephone',
    'shopping': 'Shopping',
    'food_prep': 'Food Preparation',
    'housekeeping': 'Housekeeping',
    'laundry': 'Laundry',
    'transport': 'Transportation',
    'meds': 'Managing Medications',
    'finances': 'Managing Finances',
  };

  static const Map<String, AdlActivityDescription> descriptions = {
    'phone': AdlActivityDescription(
      independent: 'Uses telephone on own initiative, looks up numbers, dials',
      assistance: 'Answers phone but needs help to dial or find numbers',
    ),
    'shopping': AdlActivityDescription(
      independent: 'Takes care of all shopping needs independently',
      assistance: 'Needs help or accompaniment for any shopping',
    ),
    'food_prep': AdlActivityDescription(
      independent: 'Plans, prepares, and serves adequate meals independently',
      assistance: 'Can prepare meals but needs help or eats poorly prepared food',
    ),
    'housekeeping': AdlActivityDescription(
      independent: 'Maintains house alone or with occasional help',
      assistance: 'Needs help with all home maintenance tasks',
    ),
    'laundry': AdlActivityDescription(
      independent: 'Does personal laundry completely',
      assistance: 'Needs help with laundry or doesn\'t do it at all',
    ),
    'transport': AdlActivityDescription(
      independent: 'Travels independently on public transport or drives',
      assistance: 'Needs help or accompaniment for all transportation',
    ),
    'meds': AdlActivityDescription(
      independent: 'Takes medications in correct dosages at correct times',
      assistance: 'Needs reminders or help taking medications',
    ),
    'finances': AdlActivityDescription(
      independent: 'Manages financial matters independently',
      assistance: 'Needs help managing money or cannot handle finances',
    ),
  };
}

/// Activity description for ADL/IADL
class AdlActivityDescription {
  final String independent;
  final String assistance;

  const AdlActivityDescription({
    required this.independent,
    required this.assistance,
  });
}
