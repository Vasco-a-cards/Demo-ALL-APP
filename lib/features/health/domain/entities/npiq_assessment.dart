// lib/features/health/domain/entities/npiq_assessment.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'npiq_assessment.freezed.dart';
part 'npiq_assessment.g.dart';

/// Timestamp converter for Firestore
class TimestampConverter implements JsonConverter<DateTime, Timestamp> {
  const TimestampConverter();

  @override
  DateTime fromJson(Timestamp timestamp) => timestamp.toDate();

  @override
  Timestamp toJson(DateTime dateTime) => Timestamp.fromDate(dateTime);
}

/// Individual domain in the NPI-Q assessment
@freezed
class NpiqDomain with _$NpiqDomain {
  const factory NpiqDomain({
    /// Domain name (e.g., "delusions", "hallucinations")
    required String name,

    /// Whether this symptom is present
    required bool isPresent,

    /// Severity rating (1-3) if present
    /// 1: Mild, 2: Moderate, 3: Severe
    @Default(0) int severity,

    /// Caregiver distress rating (0-5)
    /// 0: Not distressing at all
    /// 1: Minimal, 2: Mild, 3: Moderate, 4: Severe, 5: Very severe/extreme
    @Default(0) int distress,
  }) = _NpiqDomain;

  factory NpiqDomain.fromJson(Map<String, dynamic> json) =>
      _$NpiqDomainFromJson(json);
}

/// Extension for NpiqDomain
extension NpiqDomainExtension on NpiqDomain {
  String get severityLabel {
    if (!isPresent || severity == 0) return 'N/A';
    switch (severity) {
      case 1:
        return 'Mild';
      case 2:
        return 'Moderate';
      case 3:
        return 'Severe';
      default:
        return 'Unknown';
    }
  }

  String get distressLabel {
    switch (distress) {
      case 0:
        return 'Not distressing';
      case 1:
        return 'Minimal';
      case 2:
        return 'Mild';
      case 3:
        return 'Moderate';
      case 4:
        return 'Severe';
      case 5:
        return 'Very severe';
      default:
        return 'Unknown';
    }
  }

  int get severityColor {
    if (!isPresent) return 0xFF9E9E9E; // Grey
    switch (severity) {
      case 1:
        return 0xFFFFC107; // Amber
      case 2:
        return 0xFFFF9800; // Orange
      case 3:
        return 0xFFF44336; // Red
      default:
        return 0xFF9E9E9E;
    }
  }

  int get distressColor {
    if (distress == 0) return 0xFF4CAF50; // Green
    if (distress <= 2) return 0xFFFFC107; // Amber
    if (distress <= 4) return 0xFFFF9800; // Orange
    return 0xFFF44336; // Red
  }
}

/// NPI-Q (Neuropsychiatric Inventory Questionnaire) Assessment
///
/// Assesses 12 behavioral and psychological symptoms of dementia and
/// the associated caregiver distress.
@freezed
class NpiqAssessment with _$NpiqAssessment {
  const factory NpiqAssessment({
    @JsonKey(name: 'id') String? id,
    required String userId,
    required String groupId,

    /// Date this assessment was performed (usually monthly)
    @TimestampConverter() required DateTime assessmentDate,

    /// List of all 12 domains with their ratings
    required List<NpiqDomain> domains,

    /// Total severity score (sum of all severity ratings, max 36)
    required int severityTotal,

    /// Total distress score (sum of all distress ratings, max 60)
    required int distressTotal,

    /// When this assessment was completed
    @TimestampConverter() DateTime? completedAt,

    /// Who recorded this assessment
    String? recordedBy,

    /// Optional notes
    String? notes,
  }) = _NpiqAssessment;

  factory NpiqAssessment.fromJson(Map<String, dynamic> json) =>
      _$NpiqAssessmentFromJson(json);
}

/// Extension to add helper methods
extension NpiqAssessmentExtension on NpiqAssessment {
  /// Check if assessment is complete
  bool get isComplete => domains.length == 12 && completedAt != null;

  /// Get number of symptoms present
  int get symptomsPresent => domains.where((d) => d.isPresent).length;

  /// Get domains with high severity (3)
  List<NpiqDomain> get severeDomains =>
      domains.where((d) => d.isPresent && d.severity == 3).toList();

  /// Get domains causing high distress (4-5)
  List<NpiqDomain> get highDistressDomains =>
      domains.where((d) => d.distress >= 4).toList();

  /// Get interpretation of severity score
  String get severityInterpretation {
    if (severityTotal == 0) return 'No symptoms present';
    if (severityTotal <= 12) return 'Mild symptom burden';
    if (severityTotal <= 24) return 'Moderate symptom burden';
    return 'Severe symptom burden';
  }

  /// Get interpretation of distress score
  String get distressInterpretation {
    if (distressTotal == 0) return 'No caregiver distress';
    if (distressTotal <= 20) return 'Mild caregiver distress';
    if (distressTotal <= 40) return 'Moderate caregiver distress';
    return 'Severe caregiver distress';
  }

  /// Get overall status
  NpiqStatus get overallStatus {
    if (symptomsPresent == 0) return NpiqStatus.noSymptoms;
    if (severityTotal <= 12 && distressTotal <= 20) return NpiqStatus.mild;
    if (severityTotal <= 24 && distressTotal <= 40) return NpiqStatus.moderate;
    return NpiqStatus.severe;
  }
}

/// Overall NPI-Q status
enum NpiqStatus {
  noSymptoms,
  mild,
  moderate,
  severe,
}

extension NpiqStatusExtension on NpiqStatus {
  String get label {
    switch (this) {
      case NpiqStatus.noSymptoms:
        return 'No Symptoms';
      case NpiqStatus.mild:
        return 'Mild';
      case NpiqStatus.moderate:
        return 'Moderate';
      case NpiqStatus.severe:
        return 'Severe';
    }
  }

  int get colorValue {
    switch (this) {
      case NpiqStatus.noSymptoms:
        return 0xFF4CAF50; // Green
      case NpiqStatus.mild:
        return 0xFFFFC107; // Amber
      case NpiqStatus.moderate:
        return 0xFFFF9800; // Orange
      case NpiqStatus.severe:
        return 0xFFF44336; // Red
    }
  }
}

/// NPI-Q Domain definitions
class NpiqDomains {
  static const Map<String, String> domainNames = {
    'delusions': 'Delusions',
    'hallucinations': 'Hallucinations',
    'agitation': 'Agitation/Aggression',
    'depression': 'Depression/Dysphoria',
    'anxiety': 'Anxiety',
    'elation': 'Elation/Euphoria',
    'apathy': 'Apathy/Indifference',
    'disinhibition': 'Disinhibition',
    'irritability': 'Irritability/Lability',
    'motor': 'Aberrant Motor Behavior',
    'sleep': 'Sleep/Night-time Behaviors',
    'appetite': 'Appetite/Eating Changes',
  };

  static const Map<String, String> domainDescriptions = {
    'delusions': 'False beliefs, such as thinking people are stealing or planning harm',
    'hallucinations': 'Seeing, hearing, or experiencing things that are not present',
    'agitation': 'Becoming upset or aggressive, refusing help',
    'depression': 'Seeming sad, downhearted, or tearful',
    'anxiety': 'Becoming nervous, worried, or frightened for no reason',
    'elation': 'Seeming too happy or cheerful for no reason',
    'apathy': 'Losing interest in activities or lacking motivation',
    'disinhibition': 'Acting impulsively without thinking',
    'irritability': 'Being impatient or cranky, having difficulty coping',
    'motor': 'Pacing, doing things repeatedly, or restless behaviors',
    'sleep': 'Difficulty sleeping or excessive sleeping',
    'appetite': 'Loss of appetite or eating too much',
  };

  /// Get display name for a domain
  static String getDisplayName(String domainKey) {
    return domainNames[domainKey] ?? domainKey;
  }

  /// Get description for a domain
  static String getDescription(String domainKey) {
    return domainDescriptions[domainKey] ?? '';
  }

  /// Get all domain keys in order
  static List<String> get allDomainKeys => domainNames.keys.toList();
}
