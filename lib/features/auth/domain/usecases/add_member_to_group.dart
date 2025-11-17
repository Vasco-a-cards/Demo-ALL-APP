// lib/features/auth/domain/usecases/add_member_to_group.dart

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/activity_log.dart';
import '../entities/group_member.dart';
import '../repositories/activity_log_repository.dart';
import '../repositories/group_member_repository.dart';

/// Use Case: Adicionar membro ao grupo
///
/// Orquestra:
/// 1. Validação de permissões (quem está a adicionar)
/// 2. Criação do GroupMember
/// 3. Logging da atividade
///
/// Regras de negócio:
/// - Apenas Admins podem adicionar membros
/// - Apenas 1 paciente por grupo
/// - O primeiro membro é sempre Super Admin
/// - Novos membros começam como Member por defeito
class AddMemberToGroup {
  final GroupMemberRepository _memberRepository;
  final ActivityLogRepository _activityRepository;

  AddMemberToGroup({
    required GroupMemberRepository memberRepository,
    required ActivityLogRepository activityRepository,
  })  : _memberRepository = memberRepository,
        _activityRepository = activityRepository;

  /// Parâmetros para adicionar membro
  ///
  /// [groupId] - ID do grupo
  /// [newMember] - Dados do novo membro (GroupMember)
  /// [addedBy] - userId de quem está a adicionar (para validação e logging)
  /// [addedByName] - Nome de quem está a adicionar (para logging)
  Future<Either<Failure, GroupMember>> call({
    required String groupId,
    required GroupMember newMember,
    required String addedBy,
    required String addedByName,
  }) async {
    try {
      // 1. Verificar se quem está a adicionar tem permissão
      // (Exceção: se for o primeiro membro do grupo, não precisa de validação)
      final memberCountResult = await _memberRepository.getMemberCount(groupId);
      final memberCount = memberCountResult.fold(
        (failure) => throw failure,
        (count) => count,
      );

      if (memberCount > 0) {
        // Não é o primeiro membro, validar permissões
        final isAdminResult = await _memberRepository.isAdmin(groupId, addedBy);
        final isAdmin = isAdminResult.fold(
          (failure) => throw failure,
          (result) => result,
        );

        if (!isAdmin) {
          return Left(PermissionFailure('Apenas administradores podem adicionar membros'));
        }
      }

      // 2. Se for o primeiro membro, deve ser Super Admin
      GroupMember memberToAdd = newMember;
      if (memberCount == 0) {
        memberToAdd = newMember.copyWith(
          accessLevel: AccessLevel.superAdmin,
        );
      }

      // 3. Adicionar membro
      final addResult = await _memberRepository.addMember(memberToAdd);

      return addResult.fold(
        (failure) => Left(failure),
        (_) async {
          // 4. Registar atividade
          final activityLog = ActivityLog(
            id: '',
            groupId: groupId,
            type: ActivityType.memberJoined,
            performedBy: memberToAdd.userId,
            performedByName: memberToAdd.userName,
            timestamp: DateTime.now(),
            metadata: {
              'role': memberToAdd.role.name,
              'accessLevel': memberToAdd.accessLevel.name,
            },
          );

          await _activityRepository.logActivity(activityLog);

          return Right(memberToAdd);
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
