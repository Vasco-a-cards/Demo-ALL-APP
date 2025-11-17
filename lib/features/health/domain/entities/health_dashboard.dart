// lib/features/health/domain/entities/health_dashboard.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'health_dashboard.freezed.dart';
part 'health_dashboard.g.dart';

/// Timestamp converter for Firestore
class TimestampConverter implements JsonConverter<DateTime, Timestamp> {
  const TimestampConverter();

  @override
  DateTime fromJson(Timestamp timestamp) => timestamp.toDate();

  @override
  Timestamp toJson(DateTime dateTime) => Timestamp.fromDate(dateTime);
}

/// Simple score snapshot (for displaying latest scores)
@freezed
class ScoreSnapshot with _$ScoreSnapshot {
  const factory ScoreSnapshot({
    required int score,
    @TimestampConverter() required DateTime date,
  }) = _ScoreSnapshot;

  factory ScoreSnapshot.fromJson(Map<String, dynamic> json) =>
      _$ScoreSnapshotFromJson(json);
}

/// Adherence metrics (for medication and routine completion)
@freezed
class AdherenceMetrics with _$AdherenceMetrics {
  const factory AdherenceMetrics({
    @Default(0.0) double last7Days, // Percentage 0.0-1.0
    @Default(0.0) double last30Days, // Percentage 0.0-1.0
  }) = _AdherenceMetrics;

  factory AdherenceMetrics.fromJson(Map<String, dynamic> json) =>
      _$AdherenceMetricsFromJson(json);
}

/// Extension for AdherenceMetrics
extension AdherenceMetricsExtension on AdherenceMetrics {
  /// Get 7-day percentage (0-100)
  double get percentage7Days => last7Days * 100;

  /// Get 30-day percentage (0-100)
  double get percentage30Days => last30Days * 100;

  /// Get adherence level for 7 days
  AdherenceLevel get level7Days {
    if (last7Days >= 0.9) return AdherenceLevel.excellent;
    if (last7Days >= 0.7) return AdherenceLevel.good;
    if (last7Days >= 0.5) return AdherenceLevel.fair;
    return AdherenceLevel.poor;
  }

  /// Get adherence level for 30 days
  AdherenceLevel get level30Days {
    if (last30Days >= 0.9) return AdherenceLevel.excellent;
    if (last30Days >= 0.7) return AdherenceLevel.good;
    if (last30Days >= 0.5) return AdherenceLevel.fair;
    return AdherenceLevel.poor;
  }
}

/// Adherence level
enum AdherenceLevel {
  excellent,
  good,
  fair,
  poor,
}

extension AdherenceLevelExtension on AdherenceLevel {
  String get label {
    switch (this) {
      case AdherenceLevel.excellent:
        return 'Excellent';
      case AdherenceLevel.good:
        return 'Good';
      case AdherenceLevel.fair:
        return 'Fair';
      case AdherenceLevel.poor:
        return 'Poor';
    }
  }

  int get colorValue {
    switch (this) {
      case AdherenceLevel.excellent:
        return 0xFF4CAF50; // Green
      case AdherenceLevel.good:
        return 0xFF8BC34A; // Light Green
      case AdherenceLevel.fair:
        return 0xFFFFC107; // Amber
      case AdherenceLevel.poor:
        return 0xFFF44336; // Red
    }
  }
}

/// Health Dashboard - Aggregated health metrics for a patient
///
/// This provides a high-level overview of patient health across multiple domains:
/// - Functional: ADL/IADL scores
/// - Cognitive: Mini-Cog, latest assessments
/// - Behavioral: GDS-5, mood trends
/// - Neuropsychiatric: NPI-Q
/// - Adherence: Medication and routine completion
@freezed
class HealthDashboard with _$HealthDashboard {
  const factory HealthDashboard({
    @JsonKey(name: 'id') String? id,
    required String patientId,
    required String groupId,

    // Functional Assessment Scores
    ScoreSnapshot? latestAdl,
    ScoreSnapshot? latestIadl,

    // Cognitive Assessment Scores
    ScoreSnapshot? latestMiniCog,

    // Behavioral/Emotional Scores
    ScoreSnapshot? latestGds5,

    // Neuropsychiatric Scores
    ScoreSnapshot? latestNpiq,

    // Adherence Metrics
    AdherenceMetrics? medicationAdherence,
    AdherenceMetrics? routineCompletion,

    // Last updated timestamp
    @TimestampConverter() DateTime? lastUpdated,

    // Optional: Quick stats
    @Default(0) int totalAssessments, // Total number of assessments completed
    @Default(0) int assessmentsThisMonth, // Assessments in current month
  }) = _HealthDashboard;

  factory HealthDashboard.fromJson(Map<String, dynamic> json) =>
      _$HealthDashboardFromJson(json);
}

/// Extension to add helper methods
extension HealthDashboardExtension on HealthDashboard {
  /// Check if dashboard has any data
  bool get hasData =>
      latestAdl != null ||
      latestIadl != null ||
      latestMiniCog != null ||
      latestGds5 != null ||
      latestNpiq != null ||
      medicationAdherence != null ||
      routineCompletion != null;

  /// Check if functional data is available
  bool get hasFunctionalData => latestAdl != null || latestIadl != null;

  /// Check if cognitive data is available
  bool get hasCognitiveData => latestMiniCog != null;

  /// Check if behavioral data is available
  bool get hasBehavioralData => latestGds5 != null || latestNpiq != null;

  /// Check if adherence data is available
  bool get hasAdherenceData =>
      medicationAdherence != null || routineCompletion != null;

  /// Get overall health status (simplified)
  OverallHealthStatus get overallStatus {
    int concernScore = 0;

    // Check functional scores (lower is more concerning for ADL/IADL)
    if (latestAdl != null && latestAdl!.score < 8) concernScore++;
    if (latestIadl != null && latestIadl!.score < 8) concernScore++;

    // Check cognitive (lower is more concerning for Mini-Cog)
    if (latestMiniCog != null && latestMiniCog!.score < 3) concernScore += 2;

    // Check behavioral (higher is more concerning for GDS-5)
    if (latestGds5 != null && latestGds5!.score >= 2) concernScore++;

    // Check adherence
    if (medicationAdherence != null &&
        medicationAdherence!.last7Days < 0.7) concernScore++;
    if (routineCompletion != null && routineCompletion!.last7Days < 0.7) {
      concernScore++;
    }

    if (concernScore == 0) return OverallHealthStatus.good;
    if (concernScore <= 2) return OverallHealthStatus.fair;
    if (concernScore <= 4) return OverallHealthStatus.concerning;
    return OverallHealthStatus.critical;
  }

  /// Get list of concerning areas (for alerts)
  List<String> get concerningAreas {
    final List<String> concerns = [];

    if (latestAdl != null && latestAdl!.score < 8) {
      concerns.add('Low ADL score (${latestAdl!.score})');
    }
    if (latestIadl != null && latestIadl!.score < 8) {
      concerns.add('Low IADL score (${latestIadl!.score})');
    }
    if (latestMiniCog != null && latestMiniCog!.score < 3) {
      concerns.add('Low cognitive score (${latestMiniCog!.score})');
    }
    if (latestGds5 != null && latestGds5!.score >= 2) {
      concerns.add('Elevated depression screen (${latestGds5!.score})');
    }
    if (medicationAdherence != null &&
        medicationAdherence!.last7Days < 0.7) {
      concerns.add(
          'Low medication adherence (${medicationAdherence!.percentage7Days.toStringAsFixed(0)}%)');
    }

    return concerns;
  }

  /// Get data completeness percentage
  double get dataCompleteness {
    int available = 0;
    const int total = 7; // ADL, IADL, MiniCog, GDS5, NPIQ, Med, Routine

    if (latestAdl != null) available++;
    if (latestIadl != null) available++;
    if (latestMiniCog != null) available++;
    if (latestGds5 != null) available++;
    if (latestNpiq != null) available++;
    if (medicationAdherence != null) available++;
    if (routineCompletion != null) available++;

    return (available / total) * 100;
  }
}

/// Overall health status
enum OverallHealthStatus {
  good,
  fair,
  concerning,
  critical,
}

extension OverallHealthStatusExtension on OverallHealthStatus {
  String get label {
    switch (this) {
      case OverallHealthStatus.good:
        return 'Good';
      case OverallHealthStatus.fair:
        return 'Fair';
      case OverallHealthStatus.concerning:
        return 'Concerning';
      case OverallHealthStatus.critical:
        return 'Critical';
    }
  }

  String get description {
    switch (this) {
      case OverallHealthStatus.good:
        return 'Patient is doing well across all metrics';
      case OverallHealthStatus.fair:
        return 'Patient has some areas needing attention';
      case OverallHealthStatus.concerning:
        return 'Multiple concerning indicators detected';
      case OverallHealthStatus.critical:
        return 'Urgent: Multiple critical indicators require immediate attention';
    }
  }

  int get colorValue {
    switch (this) {
      case OverallHealthStatus.good:
        return 0xFF4CAF50; // Green
      case OverallHealthStatus.fair:
        return 0xFFFFC107; // Amber
      case OverallHealthStatus.concerning:
        return 0xFFFF9800; // Orange
      case OverallHealthStatus.critical:
        return 0xFFF44336; // Red
    }
  }
}
