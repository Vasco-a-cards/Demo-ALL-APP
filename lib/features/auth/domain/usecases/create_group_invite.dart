// lib/features/auth/domain/usecases/create_group_invite.dart

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/activity_log.dart';
import '../entities/group_invite.dart';
import '../repositories/activity_log_repository.dart';
import '../repositories/group_invite_repository.dart';
import '../repositories/group_member_repository.dart';

/// Use Case: Criar convite para o grupo
///
/// Orquestra:
/// 1. Validação de permissões (apenas Admins podem criar convites)
/// 2. Criação do convite com código único
/// 3. Logging da atividade
///
/// Regras de negócio:
/// - Apenas Admins podem criar convites
/// - Código gerado é único (6 dígitos alfanuméricos)
/// - Validade padrão: 72 horas
/// - Usos máximos padrão: 10
class CreateGroupInvite {
  final GroupInviteRepository _inviteRepository;
  final GroupMemberRepository _memberRepository;
  final ActivityLogRepository _activityRepository;

  CreateGroupInvite({
    required GroupInviteRepository inviteRepository,
    required GroupMemberRepository memberRepository,
    required ActivityLogRepository activityRepository,
  })  : _inviteRepository = inviteRepository,
        _memberRepository = memberRepository,
        _activityRepository = activityRepository;

  /// Parâmetros para criar convite
  ///
  /// [groupId] - ID do grupo
  /// [createdBy] - userId do Admin que está a criar
  /// [createdByName] - Nome do Admin (para logging)
  /// [maxUses] - Máximo de pessoas que podem usar (padrão: 10)
  /// [validity] - Tempo até expirar (padrão: 72 horas)
  Future<Either<Failure, GroupInvite>> call({
    required String groupId,
    required String createdBy,
    required String createdByName,
    int maxUses = 10,
    Duration? validity,
  }) async {
    try {
      // 1. Verificar se quem está a criar é Admin
      final isAdminResult = await _memberRepository.isAdmin(groupId, createdBy);
      final isAdmin = isAdminResult.fold(
        (failure) => throw failure,
        (result) => result,
      );

      if (!isAdmin) {
        return Left(PermissionFailure('Apenas administradores podem criar convites'));
      }

      // 2. Criar convite (repository gera código único e busca group info)
      final inviteResult = await _inviteRepository.createInvite(
        groupId: groupId,
        createdBy: createdBy,
        maxUses: maxUses,
        validity: validity,
      );

      return inviteResult.fold(
        (failure) => Left(failure),
        (invite) async {
          // 3. Registar atividade
          final activityLog = ActivityLog(
            id: '',
            groupId: groupId,
            type: ActivityType.inviteCreated,
            performedBy: createdBy,
            performedByName: createdByName,
            timestamp: DateTime.now(),
            metadata: {
              'inviteCode': invite.code,
              'maxUses': invite.maxUses,
              'expiresAt': invite.expiresAt.toIso8601String(),
            },
          );

          await _activityRepository.logActivity(activityLog);

          return Right(invite);
        },
      );
    } catch (e) {
      if (e is Failure) {
        return Left(e);
      }
      return Left(UnknownFailure(e.toString()));
    }
  }
}
