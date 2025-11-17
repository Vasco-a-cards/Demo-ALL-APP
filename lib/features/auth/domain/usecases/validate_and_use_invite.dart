// lib/features/auth/domain/usecases/validate_and_use_invite.dart

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/group_invite.dart';
import '../entities/group_member.dart';
import '../entities/user_profile.dart';
import '../repositories/group_invite_repository.dart';
import '../repositories/group_member_repository.dart';
import 'add_member_to_group.dart';

/// Use Case: Validar e usar convite para entrar no grupo
///
/// Orquestra:
/// 1. Validação do código do convite
/// 2. Verificação se utilizador já é membro
/// 3. Adição do utilizador ao grupo
/// 4. Incrementar uso do convite
///
/// Regras de negócio:
/// - Convite deve ser válido (ativo, não expirado, não maxed out)
/// - Utilizador não pode já ser membro do grupo
/// - Novo membro entra como Member (não Admin)
/// - Uso do convite é incrementado
///
/// Retorna: Tupla (GroupInvite, GroupMember) - o convite usado e o membro criado
class ValidateAndUseInvite {
  final GroupInviteRepository _inviteRepository;
  final GroupMemberRepository _memberRepository;
  final AddMemberToGroup _addMemberToGroup;

  ValidateAndUseInvite({
    required GroupInviteRepository inviteRepository,
    required GroupMemberRepository memberRepository,
    required AddMemberToGroup addMemberToGroup,
  })  : _inviteRepository = inviteRepository,
        _memberRepository = memberRepository,
        _addMemberToGroup = addMemberToGroup;

  /// Parâmetros para usar convite
  ///
  /// [code] - Código do convite (6 dígitos)
  /// [userId] - ID do utilizador que vai entrar
  /// [userName] - Nome do utilizador
  /// [userEmail] - Email do utilizador
  /// [role] - Papel do utilizador (patient, caregiver, family)
  Future<Either<Failure, (GroupInvite, GroupMember)>> call({
    required String code,
    required String userId,
    required String userName,
    required String userEmail,
    required UserRole role,
  }) async {
    try {
      // 1. Validar convite
      final validationResult = await _inviteRepository.validateInvite(code);
      final validation = validationResult.fold(
        (failure) => throw failure,
        (v) => v,
      );

      if (!validation.isValid) {
        return Left(ValidationFailure(validation.errorMessage ?? 'Convite inválido'));
      }

      final invite = validation.invite!;

      // 2. Verificar se utilizador já é membro do grupo
      final existingMemberResult = await _memberRepository.getMember(
        invite.groupId,
        userId,
      );
      final existingMember = existingMemberResult.fold(
        (failure) => throw failure,
        (m) => m,
      );

      if (existingMember != null) {
        return Left(ValidationFailure('Já é membro deste grupo'));
      }

      // 3. Criar novo membro
      final newMember = GroupMember(
        groupId: invite.groupId,
        userId: userId,
        userName: userName,
        userEmail: userEmail,
        role: role,
        accessLevel: AccessLevel.member, // Novos membros entram como Member
        permissions: const [], // Permissions vazias (Member não tem permissões)
        joinedAt: DateTime.now(),
        isActive: true,
      );

      // 4. Adicionar ao grupo (usa o use case que já faz logging)
      final addResult = await _addMemberToGroup(
        groupId: invite.groupId,
        newMember: newMember,
        addedBy: userId, // Adicionado por si próprio (via convite)
        addedByName: userName,
      );

      return addResult.fold(
        (failure) => Left(failure),
        (member) async {
          // 5. Incrementar uso do convite
          await _inviteRepository.incrementInviteUses(
            invite.groupId,
            invite.id,
          );

          // 6. Se atingiu máximo de usos, desativar convite
          if (invite.currentUses + 1 >= invite.maxUses) {
            await _inviteRepository.deactivateInvite(
              invite.groupId,
              invite.id,
            );
          }

          return Right((invite, member));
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
