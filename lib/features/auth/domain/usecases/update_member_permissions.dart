// lib/features/auth/domain/usecases/update_member_permissions.dart

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/activity_log.dart';
import '../entities/group_member.dart';
import '../repositories/activity_log_repository.dart';
import '../repositories/group_member_repository.dart';

/// Use Case: Atualizar permissões de um membro
///
/// Orquestra:
/// 1. Validação de permissões (apenas Admins podem alterar permissões)
/// 2. Validação de regras (não pode alterar permissões de Super Admin)
/// 3. Atualização das permissões
/// 4. Logging da atividade
///
/// Regras de negócio:
/// - Apenas Admins podem alterar permissões
/// - Não pode alterar permissões do Super Admin
/// - Não pode alterar as próprias permissões (conflito de interesse)
/// - Admins sempre têm todas as permissões (não podem ser alteradas)
class UpdateMemberPermissions {
  final GroupMemberRepository _memberRepository;
  final ActivityLogRepository _activityRepository;

  UpdateMemberPermissions({
    required GroupMemberRepository memberRepository,
    required ActivityLogRepository activityRepository,
  })  : _memberRepository = memberRepository,
        _activityRepository = activityRepository;

  /// Parâmetros para atualizar permissões
  ///
  /// [groupId] - ID do grupo
  /// [targetUserId] - userId do membro cujas permissões vão ser alteradas
  /// [newPermissions] - Lista de novas permissões
  /// [updatedBy] - userId de quem está a alterar (deve ser Admin)
  /// [updatedByName] - Nome de quem está a alterar (para logging)
  Future<Either<Failure, void>> call({
    required String groupId,
    required String targetUserId,
    required List<Permission> newPermissions,
    required String updatedBy,
    required String updatedByName,
  }) async {
    try {
      // 1. Verificar se quem está a atualizar é Admin
      final isAdminResult = await _memberRepository.isAdmin(groupId, updatedBy);
      final isAdmin = isAdminResult.fold(
        (failure) => throw failure,
        (result) => result,
      );

      if (!isAdmin) {
        return Left(PermissionFailure('Apenas administradores podem alterar permissões'));
      }

      // 2. Não pode alterar as próprias permissões
      if (updatedBy == targetUserId) {
        return Left(ValidationFailure(
          'Não pode alterar as suas próprias permissões',
        ));
      }

      // 3. Obter membro alvo
      final memberResult = await _memberRepository.getMember(groupId, targetUserId);
      final member = memberResult.fold(
        (failure) => throw failure,
        (m) => m,
      );

      if (member == null) {
        return Left(NotFoundFailure('Membro não encontrado'));
      }

      // 4. Não pode alterar permissões de Admins (eles têm todas as permissões)
      if (member.isAdmin) {
        return Left(ValidationFailure(
          'Administradores têm todas as permissões. Não podem ser alteradas.',
        ));
      }

      // 5. Guardar permissões antigas para logging
      final oldPermissions = member.permissions;

      // 6. Atualizar permissões
      final updateResult = await _memberRepository.updateMemberPermissions(
        groupId,
        targetUserId,
        newPermissions,
      );

      return updateResult.fold(
        (failure) => Left(failure),
        (_) async {
          // 7. Registar atividade
          final activityLog = ActivityLog(
            id: '',
            groupId: groupId,
            type: ActivityType.memberPermissionsChanged,
            performedBy: updatedBy,
            performedByName: updatedByName,
            timestamp: DateTime.now(),
            targetUserId: targetUserId,
            targetUserName: member.userName,
            metadata: {
              'oldPermissions': oldPermissions.map((p) => p.name).toList(),
              'newPermissions': newPermissions.map((p) => p.name).toList(),
              'added': newPermissions
                  .where((p) => !oldPermissions.contains(p))
                  .map((p) => p.name)
                  .toList(),
              'removed': oldPermissions
                  .where((p) => !newPermissions.contains(p))
                  .map((p) => p.name)
                  .toList(),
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
