// lib/features/health/domain/repositories/health_repository.dart

import 'package:app/features/health/domain/entities/gds5_assessment.dart';
import 'package:app/features/health/domain/entities/adl_assessment.dart';
import 'package:app/features/health/domain/entities/mini_cog_assessment.dart';
import 'package:app/features/health/domain/entities/npiq_assessment.dart';
import 'package:app/features/health/domain/entities/health_dashboard.dart';
import 'package:app/features/home/data/models/daily_mood_model.dart';

/// Health Repository Interface
///
/// Provides access to all health-related data including:
/// - Mood & Sleep tracking
/// - Clinical assessments (GDS-5, ADL/IADL, Mini-Cog, NPI-Q)
/// - Aggregated health dashboard
abstract class HealthRepository {
  // ==================== Mood & Sleep ====================

  /// Stream mood/sleep entry for a specific date
  Stream<DailyMood?> getMoodSleepForDate(String userId, DateTime date);

  /// Save or update mood/sleep entry
  Future<void> saveMoodSleep(DailyMood entry);

  /// Get mood/sleep history for a date range
  Stream<List<DailyMood>> getMoodSleepHistory(
    String userId,
    DateTime startDate,
    DateTime endDate,
  );

  // ==================== GDS-5 Assessment ====================

  /// Save GDS-5 assessment
  Future<void> saveGds5(Gds5Assessment assessment);

  /// Get GDS-5 assessment by ID
  Future<Gds5Assessment?> getGds5ById(String id);

  /// Stream GDS-5 history for a user
  Stream<List<Gds5Assessment>> getGds5History(String userId);

  /// Get latest GDS-5 assessment
  Future<Gds5Assessment?> getLatestGds5(String userId);

  // ==================== ADL/IADL Assessment ====================

  /// Save ADL assessment
  Future<void> saveAdl(AdlAssessment assessment);

  /// Get ADL assessment by ID
  Future<AdlAssessment?> getAdlById(String id);

  /// Stream ADL history for a user (filtered by type: ADL or IADL)
  Stream<List<AdlAssessment>> getAdlHistory(String userId, AdlType type);

  /// Get latest ADL assessment by type
  Future<AdlAssessment?> getLatestAdl(String userId, AdlType type);

  // ==================== Mini-Cog Assessment ====================

  /// Save Mini-Cog assessment
  Future<void> saveMiniCog(MiniCogAssessment assessment);

  /// Get Mini-Cog assessment by ID
  Future<MiniCogAssessment?> getMiniCogById(String id);

  /// Stream Mini-Cog history for a user
  Stream<List<MiniCogAssessment>> getMiniCogHistory(String userId);

  /// Get latest Mini-Cog assessment
  Future<MiniCogAssessment?> getLatestMiniCog(String userId);

  // ==================== NPI-Q Assessment ====================

  /// Save NPI-Q assessment
  Future<void> saveNpiq(NpiqAssessment assessment);

  /// Get NPI-Q assessment by ID
  Future<NpiqAssessment?> getNpiqById(String id);

  /// Stream NPI-Q history for a user
  Stream<List<NpiqAssessment>> getNpiqHistory(String userId);

  /// Get latest NPI-Q assessment
  Future<NpiqAssessment?> getLatestNpiq(String userId);

  // ==================== Health Dashboard ====================

  /// Stream aggregated health dashboard for a patient
  /// This may be calculated on-the-fly or stored in Firestore
  Stream<HealthDashboard?> getHealthDashboard(String patientId);

  /// Refresh/recalculate health dashboard
  /// This can be called after saving new assessments
  Future<void> refreshHealthDashboard(String patientId);

  // ==================== Batch Operations ====================

  /// Get all latest assessments for quick overview
  Future<Map<String, dynamic>> getLatestAssessmentsSummary(String userId);

  /// Delete assessment by ID and type
  Future<void> deleteAssessment(String id, String assessmentType);
}
