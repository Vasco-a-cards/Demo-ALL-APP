// lib/features/health/data/repositories/health_repository_impl.dart

import 'package:app/features/health/domain/entities/gds5_assessment.dart';
import 'package:app/features/health/domain/entities/adl_assessment.dart';
import 'package:app/features/health/domain/entities/mini_cog_assessment.dart';
import 'package:app/features/health/domain/entities/npiq_assessment.dart';
import 'package:app/features/health/domain/entities/health_dashboard.dart';
import 'package:app/features/health/domain/repositories/health_repository.dart';
import 'package:app/features/health/data/datasources/firebase_assessment_datasource.dart';
import 'package:app/features/home/data/models/daily_mood_model.dart';
import 'package:app/features/home/data/datasources/firebase_mood_datasource.dart';

/// Implementation of HealthRepository using Firebase
class HealthRepositoryImpl implements HealthRepository {
  final FirebaseAssessmentDatasource _assessmentDatasource;
  final FirebaseMoodDatasource _moodDatasource;

  HealthRepositoryImpl({
    required FirebaseAssessmentDatasource assessmentDatasource,
    required FirebaseMoodDatasource moodDatasource,
  })  : _assessmentDatasource = assessmentDatasource,
        _moodDatasource = moodDatasource;

  // ==================== Mood & Sleep ====================

  @override
  Stream<DailyMood?> getMoodSleepForDate(String userId, DateTime date) {
    return _moodDatasource.streamMoodForDate(userId, date);
  }

  @override
  Future<void> saveMoodSleep(DailyMood entry) async {
    await _moodDatasource.saveMoodSleep(entry);
  }

  @override
  Stream<List<DailyMood>> getMoodSleepHistory(
    String userId,
    DateTime startDate,
    DateTime endDate,
  ) {
    return _moodDatasource.streamMoodsForRange(userId, startDate, endDate);
  }

  // ==================== GDS-5 Assessment ====================

  @override
  Future<void> saveGds5(Gds5Assessment assessment) async {
    await _assessmentDatasource.saveGds5(assessment);
    // Refresh dashboard after saving assessment
    await refreshHealthDashboard(assessment.userId);
  }

  @override
  Future<Gds5Assessment?> getGds5ById(String id) {
    return _assessmentDatasource.getGds5ById(id);
  }

  @override
  Stream<List<Gds5Assessment>> getGds5History(String userId) {
    return _assessmentDatasource.getGds5History(userId);
  }

  @override
  Future<Gds5Assessment?> getLatestGds5(String userId) {
    return _assessmentDatasource.getLatestGds5(userId);
  }

  // ==================== ADL/IADL Assessment ====================

  @override
  Future<void> saveAdl(AdlAssessment assessment) async {
    await _assessmentDatasource.saveAdl(assessment);
    // Refresh dashboard after saving assessment
    await refreshHealthDashboard(assessment.userId);
  }

  @override
  Future<AdlAssessment?> getAdlById(String id) {
    return _assessmentDatasource.getAdlById(id);
  }

  @override
  Stream<List<AdlAssessment>> getAdlHistory(String userId, AdlType type) {
    return _assessmentDatasource.getAdlHistory(userId, type);
  }

  @override
  Future<AdlAssessment?> getLatestAdl(String userId, AdlType type) {
    return _assessmentDatasource.getLatestAdl(userId, type);
  }

  // ==================== Mini-Cog Assessment ====================

  @override
  Future<void> saveMiniCog(MiniCogAssessment assessment) async {
    await _assessmentDatasource.saveMiniCog(assessment);
    // Refresh dashboard after saving assessment
    await refreshHealthDashboard(assessment.userId);
  }

  @override
  Future<MiniCogAssessment?> getMiniCogById(String id) {
    return _assessmentDatasource.getMiniCogById(id);
  }

  @override
  Stream<List<MiniCogAssessment>> getMiniCogHistory(String userId) {
    return _assessmentDatasource.getMiniCogHistory(userId);
  }

  @override
  Future<MiniCogAssessment?> getLatestMiniCog(String userId) {
    return _assessmentDatasource.getLatestMiniCog(userId);
  }

  // ==================== NPI-Q Assessment ====================

  @override
  Future<void> saveNpiq(NpiqAssessment assessment) async {
    await _assessmentDatasource.saveNpiq(assessment);
    // Refresh dashboard after saving assessment
    await refreshHealthDashboard(assessment.userId);
  }

  @override
  Future<NpiqAssessment?> getNpiqById(String id) {
    return _assessmentDatasource.getNpiqById(id);
  }

  @override
  Stream<List<NpiqAssessment>> getNpiqHistory(String userId) {
    return _assessmentDatasource.getNpiqHistory(userId);
  }

  @override
  Future<NpiqAssessment?> getLatestNpiq(String userId) {
    return _assessmentDatasource.getLatestNpiq(userId);
  }

  // ==================== Health Dashboard ====================

  @override
  Stream<HealthDashboard?> getHealthDashboard(String patientId) {
    return _assessmentDatasource.getHealthDashboard(patientId);
  }

  @override
  Future<void> refreshHealthDashboard(String patientId) async {
    // We need groupId to refresh dashboard
    // For now, we'll fetch it from the latest assessment
    // In a real scenario, this should be passed as a parameter or fetched from user profile
    final summary = await getLatestAssessmentsSummary(patientId);

    String? groupId;
    // Try to get groupId from any available assessment
    if (summary['gds5'] != null) {
      groupId = (summary['gds5'] as Gds5Assessment).groupId;
    } else if (summary['adl'] != null) {
      groupId = (summary['adl'] as AdlAssessment).groupId;
    } else if (summary['miniCog'] != null) {
      groupId = (summary['miniCog'] as MiniCogAssessment).groupId;
    } else if (summary['npiq'] != null) {
      groupId = (summary['npiq'] as NpiqAssessment).groupId;
    }

    if (groupId != null) {
      await _assessmentDatasource.refreshHealthDashboard(patientId, groupId);
    }
  }

  // ==================== Batch Operations ====================

  @override
  Future<Map<String, dynamic>> getLatestAssessmentsSummary(String userId) {
    return _assessmentDatasource.getLatestAssessmentsSummary(userId);
  }

  @override
  Future<void> deleteAssessment(String id, String assessmentType) async {
    await _assessmentDatasource.deleteAssessment(id, assessmentType);
    // Note: We don't refresh dashboard here as we don't have userId
    // Dashboard will be refreshed on next save operation
  }
}
