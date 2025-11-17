// lib/features/health/presentation/providers/health_providers.dart

import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/health/data/datasources/firebase_assessment_datasource.dart';
import 'package:app/features/health/data/repositories/health_repository_impl.dart';
import 'package:app/features/health/domain/repositories/health_repository.dart';
import 'package:app/features/health/domain/entities/gds5_assessment.dart';
import 'package:app/features/health/domain/entities/adl_assessment.dart';
import 'package:app/features/health/domain/entities/mini_cog_assessment.dart';
import 'package:app/features/health/domain/entities/npiq_assessment.dart';
import 'package:app/features/health/domain/entities/health_dashboard.dart';
import 'package:app/features/home/data/datasources/firebase_mood_datasource.dart';
import 'package:app/features/home/data/models/daily_mood_model.dart';

part 'health_providers.g.dart';

// ==================== Datasources ====================

/// Firebase Assessment Datasource Provider
@riverpod
FirebaseAssessmentDatasource firebaseAssessmentDatasource(
  Ref ref,
) {
  return FirebaseAssessmentDatasource(
    firestore: FirebaseFirestore.instance,
  );
}

/// Firebase Mood Datasource Provider (reused from home feature)
@riverpod
FirebaseMoodDatasource firebaseMoodDatasource(
  Ref ref,
) {
  return FirebaseMoodDatasource(
    firestore: FirebaseFirestore.instance,
  );
}

// ==================== Repository ====================

/// Health Repository Provider
@riverpod
HealthRepository healthRepository(Ref ref) {
  return HealthRepositoryImpl(
    assessmentDatasource: ref.watch(firebaseAssessmentDatasourceProvider),
    moodDatasource: ref.watch(firebaseMoodDatasourceProvider),
  );
}

// ==================== GDS-5 Providers ====================

/// Stream GDS-5 history for a user
@riverpod
Stream<List<Gds5Assessment>> gds5History(
  Ref ref,
  String userId,
) {
  final repository = ref.watch(healthRepositoryProvider);
  return repository.getGds5History(userId);
}

/// Get latest GDS-5 assessment for a user
@riverpod
Future<Gds5Assessment?> latestGds5(
  Ref ref,
  String userId,
) {
  final repository = ref.watch(healthRepositoryProvider);
  return repository.getLatestGds5(userId);
}

// ==================== ADL/IADL Providers ====================

/// Stream ADL history for a user
@riverpod
Stream<List<AdlAssessment>> adlHistory(
  Ref ref,
  String userId,
  AdlType type,
) {
  final repository = ref.watch(healthRepositoryProvider);
  return repository.getAdlHistory(userId, type);
}

/// Get latest ADL assessment for a user
@riverpod
Future<AdlAssessment?> latestAdl(
  Ref ref,
  String userId,
  AdlType type,
) {
  final repository = ref.watch(healthRepositoryProvider);
  return repository.getLatestAdl(userId, type);
}

// ==================== Mini-Cog Providers ====================

/// Stream Mini-Cog history for a user
@riverpod
Stream<List<MiniCogAssessment>> miniCogHistory(
  Ref ref,
  String userId,
) {
  final repository = ref.watch(healthRepositoryProvider);
  return repository.getMiniCogHistory(userId);
}

/// Get latest Mini-Cog assessment for a user
@riverpod
Future<MiniCogAssessment?> latestMiniCog(
  Ref ref,
  String userId,
) {
  final repository = ref.watch(healthRepositoryProvider);
  return repository.getLatestMiniCog(userId);
}

// ==================== NPI-Q Providers ====================

/// Stream NPI-Q history for a user
@riverpod
Stream<List<NpiqAssessment>> npiqHistory(
  Ref ref,
  String userId,
) {
  final repository = ref.watch(healthRepositoryProvider);
  return repository.getNpiqHistory(userId);
}

/// Get latest NPI-Q assessment for a user
@riverpod
Future<NpiqAssessment?> latestNpiq(
  Ref ref,
  String userId,
) {
  final repository = ref.watch(healthRepositoryProvider);
  return repository.getLatestNpiq(userId);
}

// ==================== Health Dashboard Providers ====================

/// Stream health dashboard for a patient
@riverpod
Stream<HealthDashboard?> healthDashboard(
  Ref ref,
  String patientId,
) {
  final repository = ref.watch(healthRepositoryProvider);
  return repository.getHealthDashboard(patientId);
}

/// Get latest assessments summary for a user
@riverpod
Future<Map<String, dynamic>> latestAssessmentsSummary(
  Ref ref,
  String userId,
) {
  final repository = ref.watch(healthRepositoryProvider);
  return repository.getLatestAssessmentsSummary(userId);
}

// ==================== Mood & Sleep History Provider ====================

/// Stream mood and sleep history for a user
@riverpod
Stream<List<DailyMood>> moodSleepHistoryProvider(
  Ref ref, {
  required String userId,
  required DateTime startDate,
  required DateTime endDate,
}) {
  final repository = ref.watch(healthRepositoryProvider);
  return repository.getMoodSleepHistory(userId, startDate, endDate);
}

// ==================== Action Providers ====================

/// Save GDS-5 Assessment
@riverpod
class Gds5Saver extends _$Gds5Saver {
  @override
  FutureOr<void> build() {}

  Future<void> save(Gds5Assessment assessment) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(healthRepositoryProvider);
      await repository.saveGds5(assessment);
    });
  }
}

/// Save ADL Assessment
@riverpod
class AdlSaver extends _$AdlSaver {
  @override
  FutureOr<void> build() {}

  Future<void> save(AdlAssessment assessment) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(healthRepositoryProvider);
      await repository.saveAdl(assessment);
    });
  }
}

/// Save Mini-Cog Assessment
@riverpod
class MiniCogSaver extends _$MiniCogSaver {
  @override
  FutureOr<void> build() {}

  Future<void> save(MiniCogAssessment assessment) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(healthRepositoryProvider);
      await repository.saveMiniCog(assessment);
    });
  }
}

/// Save NPI-Q Assessment
@riverpod
class NpiqSaver extends _$NpiqSaver {
  @override
  FutureOr<void> build() {}

  Future<void> save(NpiqAssessment assessment) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(healthRepositoryProvider);
      await repository.saveNpiq(assessment);
    });
  }
}

/// Refresh Health Dashboard
@riverpod
class DashboardRefresher extends _$DashboardRefresher {
  @override
  FutureOr<void> build() {}

  Future<void> refresh(String patientId) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(healthRepositoryProvider);
      await repository.refreshHealthDashboard(patientId);
    });
  }
}

/// Delete Assessment
@riverpod
class AssessmentDeleter extends _$AssessmentDeleter {
  @override
  FutureOr<void> build() {}

  Future<void> delete(String id, String assessmentType) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(healthRepositoryProvider);
      await repository.deleteAssessment(id, assessmentType);
    });
  }
}
