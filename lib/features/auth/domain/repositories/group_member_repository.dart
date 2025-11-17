// lib/features/auth/domain/repositories/group_member_repository.dart

import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/group_member.dart';
import '../entities/user_profile.dart';

/// Repository para gestão de membros do grupo
///
/// Responsável por todas as operações CRUD de membros,
/// verificação de permissões e gestão de access levels
abstract class GroupMemberRepository {
  // ============================================================================
  // CREATE
  // ============================================================================

  /// Adicionar novo membro ao grupo
  ///
  /// Cria documento em groups/{groupId}/members/{userId}
  /// Atualiza também Group.memberIds e Group.adminIds (se for admin)
  Future<Either<Failure, void>> addMember(GroupMember member);

  // ============================================================================
  // READ
  // ============================================================================

  /// Obter membro específico do grupo
  Future<Either<Failure, GroupMember?>> getMember(
    String groupId,
    String userId,
  );

  /// Observar membro específico do grupo (stream)
  ///
  /// Útil para UI que precisa reagir a mudanças de permissões em tempo real
  Stream<GroupMember?> watchMember(String groupId, String userId);

  /// Observar todos os membros do grupo (stream)
  ///
  /// Para tela de gestão de membros
  Stream<List<GroupMember>> watchGroupMembers(String groupId);

  /// Obter lista de todos os membros (snapshot único)
  Future<Either<Failure, List<GroupMember>>> getGroupMembers(String groupId);

  /// Obter apenas membros com role específico
  Future<Either<Failure, List<GroupMember>>> getMembersByRole(
    String groupId,
    UserRole role,
  );

  /// Obter apenas admins do grupo
  Future<Either<Failure, List<GroupMember>>> getAdmins(String groupId);

  // ============================================================================
  // UPDATE
  // ============================================================================

  /// Atualizar membro (genérico)
  ///
  /// Usa o objeto GroupMember completo para atualizar
  Future<Either<Failure, void>> updateMember(GroupMember member);

  /// Atualizar apenas o role do membro
  ///
  /// Exemplo: Mudar de 'family' para 'caregiver'
  /// IMPORTANTE: Valida se pode mudar para 'patient' (só se não houver outro)
  Future<Either<Failure, void>> updateMemberRole(
    String groupId,
    String userId,
    UserRole newRole,
  );

  /// Atualizar access level do membro
  ///
  /// Exemplo: Promover de 'member' para 'admin'
  /// Atualiza também Group.adminIds
  Future<Either<Failure, void>> updateMemberAccessLevel(
    String groupId,
    String userId,
    AccessLevel newLevel,
  );

  /// Atualizar permissões do membro
  ///
  /// Substitui a lista completa de permissões
  Future<Either<Failure, void>> updateMemberPermissions(
    String groupId,
    String userId,
    List<Permission> permissions,
  );

  /// Atualizar timestamp de última atividade
  ///
  /// Chamado automaticamente quando membro faz alguma ação
  Future<Either<Failure, void>> updateLastActive(
    String groupId,
    String userId,
  );

  /// Transferir Super Admin para outro membro
  ///
  /// 1. Antigo Super Admin → Admin (com todas as permissões)
  /// 2. Novo membro → Super Admin
  /// 3. Atualizar Group.superAdminId
  Future<Either<Failure, void>> transferSuperAdmin(
    String groupId,
    String currentSuperAdminId,
    String newSuperAdminId,
  );

  // ============================================================================
  // DELETE
  // ============================================================================

  /// Remover membro do grupo
  ///
  /// IMPORTANTE: Não pode remover Super Admin
  /// Remove de groups/{groupId}/members/{userId}
  /// Atualiza Group.memberIds e Group.adminIds
  /// Limpa UserProfile.groupId do utilizador
  Future<Either<Failure, void>> removeMember(String groupId, String userId);

  /// Desativar membro (soft delete)
  ///
  /// Mantém o registo mas marca isActive = false
  /// Útil para histórico e auditoria
  Future<Either<Failure, void>> deactivateMember(
    String groupId,
    String userId,
  );

  /// Reativar membro
  Future<Either<Failure, void>> reactivateMember(
    String groupId,
    String userId,
  );

  // ============================================================================
  // PERMISSION CHECKS
  // ============================================================================

  /// Verificar se membro tem permissão específica
  ///
  /// Retorna false se membro não existir ou não estiver ativo
  Future<Either<Failure, bool>> hasPermission(
    String groupId,
    String userId,
    Permission permission,
  );

  /// Verificar se membro tem QUALQUER uma das permissões da lista
  Future<Either<Failure, bool>> hasAnyPermission(
    String groupId,
    String userId,
    List<Permission> permissions,
  );

  /// Verificar se membro tem TODAS as permissões da lista
  Future<Either<Failure, bool>> hasAllPermissions(
    String groupId,
    String userId,
    List<Permission> permissions,
  );

  /// Verificar se é Admin (inclui Super Admin)
  Future<Either<Failure, bool>> isAdmin(String groupId, String userId);

  /// Verificar se é Super Admin
  Future<Either<Failure, bool>> isSuperAdmin(String groupId, String userId);

  /// Verificar se é paciente
  Future<Either<Failure, bool>> isPatient(String groupId, String userId);

  // ============================================================================
  // HELPERS
  // ============================================================================

  /// Verificar se grupo já tem paciente
  ///
  /// Útil para validar antes de atribuir role 'patient' a novo membro
  Future<Either<Failure, bool>> groupHasPatient(String groupId);

  /// Contar membros do grupo
  Future<Either<Failure, int>> getMemberCount(String groupId);

  /// Contar admins do grupo
  Future<Either<Failure, int>> getAdminCount(String groupId);
}
