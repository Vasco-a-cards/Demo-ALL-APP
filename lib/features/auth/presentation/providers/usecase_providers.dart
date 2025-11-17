// lib/features/auth/presentation/providers/usecase_providers.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/usecases/add_member_to_group.dart';
import '../../domain/usecases/create_group_and_add_creator.dart';
import '../../domain/usecases/create_group_invite.dart';
import '../../domain/usecases/promote_member_to_admin.dart';
import '../../domain/usecases/remove_member_from_group.dart';
import '../../domain/usecases/transfer_super_admin.dart';
import '../../domain/usecases/update_member_permissions.dart';
import '../../domain/usecases/validate_and_use_invite.dart';
import 'auth_provider.dart';
import 'repository_providers.dart';

part 'usecase_providers.g.dart';

// ============================================================================
// MEMBER MANAGEMENT USE CASES
// ============================================================================

/// Provider para AddMemberToGroup use case
///
/// Use case que orquestra a adição de um novo membro ao grupo:
/// - Validação de permissões
/// - Criação do GroupMember
/// - Logging automático da atividade
@riverpod
AddMemberToGroup addMemberToGroup(Ref ref) {
  return AddMemberToGroup(
    memberRepository: ref.watch(groupMemberRepositoryProvider),
    activityRepository: ref.watch(activityLogRepositoryProvider),
  );
}

/// Provider para PromoteMemberToAdmin use case
///
/// Use case que promove um membro a Administrador:
/// - Apenas Super Admin pode promover
/// - Membro promovido recebe todas as permissões de Admin
/// - Logging automático da atividade
@riverpod
PromoteMemberToAdmin promoteMemberToAdmin(Ref ref) {
  return PromoteMemberToAdmin(
    memberRepository: ref.watch(groupMemberRepositoryProvider),
    activityRepository: ref.watch(activityLogRepositoryProvider),
  );
}

/// Provider para RemoveMemberFromGroup use case
///
/// Use case que remove um membro do grupo:
/// - Apenas Admins podem remover
/// - Não pode remover Super Admin
/// - Cascade updates automáticos (Group.memberIds, adminIds, etc.)
/// - Logging automático da atividade
@riverpod
RemoveMemberFromGroup removeMemberFromGroup(Ref ref) {
  return RemoveMemberFromGroup(
    memberRepository: ref.watch(groupMemberRepositoryProvider),
    activityRepository: ref.watch(activityLogRepositoryProvider),
  );
}

/// Provider para TransferSuperAdmin use case
///
/// Use case que transfere propriedade do grupo:
/// - Apenas Super Admin atual pode transferir
/// - Antigo Super Admin torna-se Admin (mantém permissões)
/// - Novo membro torna-se Super Admin
/// - Operação atômica
/// - Logging automático da atividade
@riverpod
TransferSuperAdmin transferSuperAdmin(Ref ref) {
  return TransferSuperAdmin(
    memberRepository: ref.watch(groupMemberRepositoryProvider),
    activityRepository: ref.watch(activityLogRepositoryProvider),
  );
}

/// Provider para UpdateMemberPermissions use case
///
/// Use case que atualiza permissões de um membro:
/// - Apenas Admins podem alterar permissões
/// - Não pode alterar permissões de Admins (têm todas)
/// - Não pode alterar próprias permissões
/// - Logging automático com diff de permissões
@riverpod
UpdateMemberPermissions updateMemberPermissions(Ref ref) {
  return UpdateMemberPermissions(
    memberRepository: ref.watch(groupMemberRepositoryProvider),
    activityRepository: ref.watch(activityLogRepositoryProvider),
  );
}

// ============================================================================
// INVITE USE CASES
// ============================================================================

/// Provider para CreateGroupInvite use case
///
/// Use case que cria convites para o grupo:
/// - Apenas Admins podem criar
/// - Gera código único de 6 dígitos
/// - Validade configurável (padrão: 72h)
/// - Logging automático da atividade
@riverpod
CreateGroupInvite createGroupInvite(Ref ref) {
  return CreateGroupInvite(
    inviteRepository: ref.watch(groupInviteRepositoryProvider),
    memberRepository: ref.watch(groupMemberRepositoryProvider),
    activityRepository: ref.watch(activityLogRepositoryProvider),
  );
}

/// Provider para ValidateAndUseInvite use case
///
/// Use case que valida e usa convite para entrar no grupo:
/// - Valida código (ativo, não expirado, não maxed out)
/// - Adiciona utilizador ao grupo como Member
/// - Incrementa uso do convite
/// - Desativa convite se atingir máximo de usos
/// - Logging automático da atividade
@riverpod
ValidateAndUseInvite validateAndUseInvite(Ref ref) {
  return ValidateAndUseInvite(
    inviteRepository: ref.watch(groupInviteRepositoryProvider),
    memberRepository: ref.watch(groupMemberRepositoryProvider),
    addMemberToGroup: ref.watch(addMemberToGroupProvider),
  );
}

// ============================================================================
// ONBOARDING USE CASES
// ============================================================================

/// Provider para CreateGroupAndAddCreator use case
///
/// Use case para onboarding - cria grupo e adiciona criador como Super Admin:
/// - Cria o grupo (Group entity)
/// - Atualiza UserProfile.groupId do criador
/// - Adiciona criador como GroupMember com Super Admin
/// - Logging automático da atividade
@riverpod
CreateGroupAndAddCreator createGroupAndAddCreator(Ref ref) {
  return CreateGroupAndAddCreator(
    authRepository: ref.watch(authRepositoryProvider),
    addMemberToGroup: ref.watch(addMemberToGroupProvider),
  );
}
