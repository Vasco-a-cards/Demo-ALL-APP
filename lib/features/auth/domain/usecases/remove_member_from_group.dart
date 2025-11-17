// lib/features/auth/domain/usecases/remove_member_from_group.dart

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/activity_log.dart';
import '../repositories/activity_log_repository.dart';
import '../repositories/group_member_repository.dart';

/// Use Case: Remover membro do grupo
///
/// Orquestra:
/// 1. Validação de permissões (apenas Admins podem remover)
/// 2. Validação de regras (não pode remover Super Admin)
/// 3. Remoção do membro
/// 4. Logging da atividade
///
/// Regras de negócio:
/// - Apenas Admins podem remover membros
/// - Não pode remover o Super Admin
/// - Admin não pode remover-se a si próprio (deve transferir Super Admin primeiro)
/// - Remove member doc + atualiza Group.memberIds/adminIds/patientId + limpa UserProfile.groupId
class RemoveMemberFromGroup {
  final GroupMemberRepository _memberRepository;
  final ActivityLogRepository _activityRepository;

  RemoveMemberFromGroup({
    required GroupMemberRepository memberRepository,
    required ActivityLogRepository activityRepository,
  })  : _memberRepository = memberRepository,
        _activityRepository = activityRepository;

  /// Parâmetros para remover membro
  ///
  /// [groupId] - ID do grupo
  /// [targetUserId] - userId do membro a remover
  /// [removedBy] - userId de quem está a remover (deve ser Admin)
  /// [removedByName] - Nome de quem está a remover (para logging)
  Future<Either<Failure, void>> call({
    required String groupId,
    required String targetUserId,
    required String removedBy,
    required String removedByName,
  }) async {
    try {
      // 1. Verificar se quem está a remover é Admin
      final isAdminResult = await _memberRepository.isAdmin(groupId, removedBy);
      final isAdmin = isAdminResult.fold(
        (failure) => throw failure,
        (result) => result,
      );

      if (!isAdmin) {
        return Left(PermissionFailure('Apenas administradores podem remover membros'));
      }

      // 2. Obter membro a remover
      final memberResult = await _memberRepository.getMember(groupId, targetUserId);
      final member = memberResult.fold(
        (failure) => throw failure,
        (m) => m,
      );

      if (member == null) {
        return Left(NotFoundFailure('Membro não encontrado'));
      }

      // 3. Não pode remover Super Admin
      if (member.isSuperAdmin) {
        return Left(PermissionFailure(
          'Não é possível remover o Super Admin. Transfira a propriedade primeiro.',
        ));
      }

      // 4. Admin não pode remover-se a si próprio
      if (removedBy == targetUserId) {
        return Left(ValidationFailure(
          'Não pode remover-se a si próprio. Peça a outro admin para o remover.',
        ));
      }

      // 5. Remover membro (repository já faz cascade updates)
      final removeResult = await _memberRepository.removeMember(groupId, targetUserId);

      return removeResult.fold(
        (failure) => Left(failure),
        (_) async {
          // 6. Registar atividade
          final activityLog = ActivityLog(
            id: '',
            groupId: groupId,
            type: ActivityType.memberRemoved,
            performedBy: removedBy,
            performedByName: removedByName,
            timestamp: DateTime.now(),
            targetUserId: targetUserId,
            targetUserName: member.userName,
            metadata: {
              'role': member.role.name,
              'accessLevel': member.accessLevel.name,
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
