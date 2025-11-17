// lib/features/auth/domain/repositories/activity_log_repository.dart

import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/activity_log.dart';

/// Repository para histórico de atividades (audit trail)
///
/// Regista todas as ações importantes no grupo para:
/// - Transparência e responsabilidade
/// - Auditoria de mudanças
/// - Debugging de problemas
///
/// IMPORTANTE: Activity logs são IMUTÁVEIS (não podem ser editados/eliminados)
abstract class ActivityLogRepository {
  // ============================================================================
  // CREATE
  // ============================================================================

  /// Registar nova atividade
  ///
  /// Cria documento em groups/{groupId}/activity/{activityId}
  /// Gera ID automático e adiciona serverTimestamp
  ///
  /// Exemplo:
  /// ```dart
  /// await repository.logActivity(ActivityLog(
  ///   groupId: 'group123',
  ///   type: ActivityType.memberJoined,
  ///   performedBy: 'user456',
  ///   performedByName: 'João Silva',
  ///   timestamp: DateTime.now(),
  /// ));
  /// ```
  Future<Either<Failure, void>> logActivity(ActivityLog log);

  /// Registar múltiplas atividades em batch
  ///
  /// Útil para operações que geram múltiplos logs
  /// Usa batch write do Firestore (atomic)
  Future<Either<Failure, void>> logActivitiesBatch(List<ActivityLog> logs);

  // ============================================================================
  // READ
  // ============================================================================

  /// Observar atividades do grupo (stream)
  ///
  /// Para tela de histórico com atualizações em tempo real
  /// Ordena por timestamp descendente (mais recentes primeiro)
  ///
  /// @param limit - número máximo de atividades (default: 50)
  Stream<List<ActivityLog>> watchGroupActivity(
    String groupId, {
    int limit = 50,
  });

  /// Obter atividades do grupo (snapshot único)
  ///
  /// @param limit - número máximo de atividades
  Future<Either<Failure, List<ActivityLog>>> getGroupActivity(
    String groupId, {
    int limit = 50,
  });

  /// Obter atividades por tipo
  ///
  /// Exemplo: Todas as criações de medicações
  /// ```dart
  /// final medicationCreations = await repository.getActivityByType(
  ///   'group123',
  ///   ActivityType.medicationCreated,
  /// );
  /// ```
  Future<Either<Failure, List<ActivityLog>>> getActivityByType(
    String groupId,
    ActivityType type, {
    int? limit,
  });

  /// Obter atividades por utilizador
  ///
  /// Todas as ações realizadas por um membro específico
  Future<Either<Failure, List<ActivityLog>>> getActivityByUser(
    String groupId,
    String userId, {
    int? limit,
  });

  /// Obter atividades num intervalo de datas
  ///
  /// Para relatórios e análises
  Future<Either<Failure, List<ActivityLog>>> getActivityByDateRange(
    String groupId,
    DateTime start,
    DateTime end,
  );

  /// Obter atividades que afetaram um membro específico
  ///
  /// Exemplo: Todas as ações feitas SOBRE o João
  /// (promoções, alterações de permissões, etc.)
  Future<Either<Failure, List<ActivityLog>>> getActivityTargetingUser(
    String groupId,
    String targetUserId, {
    int? limit,
  });

  /// Obter última atividade de um tipo específico
  ///
  /// Útil para verificar quando foi a última vez que algo aconteceu
  Future<Either<Failure, ActivityLog?>> getLastActivityOfType(
    String groupId,
    ActivityType type,
  );

  // ============================================================================
  // PAGINATION
  // ============================================================================

  /// Obter próxima página de atividades
  ///
  /// Para scroll infinito na UI
  /// @param lastTimestamp - timestamp da última atividade da página anterior
  Future<Either<Failure, List<ActivityLog>>> getNextPage(
    String groupId, {
    required DateTime lastTimestamp,
    int limit = 50,
  });

  // ============================================================================
  // STATISTICS & ANALYTICS
  // ============================================================================

  /// Contar atividades por tipo
  ///
  /// Retorna mapa: {ActivityType: count}
  Future<Either<Failure, Map<ActivityType, int>>> getActivityCountByType(
    String groupId, {
    DateTime? since, // Opcional: contar apenas desde uma data
  });

  /// Contar atividades de um utilizador
  ///
  /// Quantas ações este membro realizou
  Future<Either<Failure, int>> getUserActivityCount(
    String groupId,
    String userId, {
    DateTime? since,
  });

  /// Obter membros mais ativos
  ///
  /// Lista de userId ordenada por número de atividades
  /// Útil para estatísticas e gamification
  Future<Either<Failure, List<String>>> getMostActiveMembers(
    String groupId, {
    int limit = 10,
    DateTime? since,
  });

  // ============================================================================
  // CLEANUP
  // ============================================================================

  /// Eliminar atividades antigas (> X dias)
  ///
  /// Para gestão de storage do Firestore
  /// Manter apenas logs recentes (ex: últimos 90 dias)
  ///
  /// CUIDADO: Esta operação é irreversível
  Future<Either<Failure, int>> deleteOldActivities(
    String groupId, {
    required int daysToKeep,
  });

  // ============================================================================
  // EXPORT
  // ============================================================================

  /// Exportar atividades para JSON
  ///
  /// Para backup ou análise externa
  Future<Either<Failure, String>> exportToJson(
    String groupId, {
    DateTime? start,
    DateTime? end,
  });
}
