// lib/features/auth/domain/usecases/promote_member_to_admin.dart

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/activity_log.dart';
import '../entities/group_member.dart';
import '../repositories/activity_log_repository.dart';
import '../repositories/group_member_repository.dart';

/// Use Case: Promover membro a Administrador
///
/// Orquestra:
/// 1. Validação de permissões (apenas Super Admin pode promover)
/// 2. Obter membro atual
/// 3. Atualizar accessLevel para Admin
/// 4. Logging da atividade
///
/// Regras de negócio:
/// - Apenas Super Admin pode promover membros a Admin
/// - Não pode promover a si próprio
/// - Membro promovido recebe todas as permissões de Admin
class PromoteMemberToAdmin {
  final GroupMemberRepository _memberRepository;
  final ActivityLogRepository _activityRepository;

  PromoteMemberToAdmin({
    required GroupMemberRepository memberRepository,
    required ActivityLogRepository activityRepository,
  })  : _memberRepository = memberRepository,
        _activityRepository = activityRepository;

  /// Parâmetros para promover membro
  ///
  /// [groupId] - ID do grupo
  /// [targetUserId] - userId do membro a promover
  /// [promotedBy] - userId de quem está a promover (deve ser Super Admin)
  /// [promotedByName] - Nome de quem está a promover (para logging)
  Future<Either<Failure, void>> call({
    required String groupId,
    required String targetUserId,
    required String promotedBy,
    required String promotedByName,
  }) async {
    try {
      // 1. Verificar se quem está a promover é Super Admin
      final isSuperAdminResult = await _memberRepository.isSuperAdmin(
        groupId,
        promotedBy,
      );
      final isSuperAdmin = isSuperAdminResult.fold(
        (failure) => throw failure,
        (result) => result,
      );

      if (!isSuperAdmin) {
        return Left(PermissionFailure('Apenas o Super Admin pode promover membros'));
      }

      // 2. Não pode promover a si próprio
      if (promotedBy == targetUserId) {
        return Left(ValidationFailure('Não pode promover-se a si próprio'));
      }

      // 3. Obter membro a promover
      final memberResult = await _memberRepository.getMember(groupId, targetUserId);
      final member = memberResult.fold(
        (failure) => throw failure,
        (m) => m,
      );

      if (member == null) {
        return Left(NotFoundFailure('Membro não encontrado'));
      }

      // 4. Verificar se já é Admin
      if (member.isAdmin) {
        return Left(ValidationFailure('Membro já é administrador'));
      }

      // 5. Promover a Admin
      final updateResult = await _memberRepository.updateMemberAccessLevel(
        groupId,
        targetUserId,
        AccessLevel.admin,
      );

      return updateResult.fold(
        (failure) => Left(failure),
        (_) async {
          // 6. Registar atividade
          final activityLog = ActivityLog(
            id: '',
            groupId: groupId,
            type: ActivityType.memberPromotedToAdmin,
            performedBy: promotedBy,
            performedByName: promotedByName,
            timestamp: DateTime.now(),
            targetUserId: targetUserId,
            targetUserName: member.userName,
            metadata: {
              'oldAccessLevel': member.accessLevel.name,
              'newAccessLevel': AccessLevel.admin.name,
            },
          );

          await _activityRepository.logActivity(activityLog);

          return const Right(null);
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
