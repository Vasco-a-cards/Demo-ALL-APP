// lib/features/auth/domain/entities/group_member.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'user_profile.dart';

part 'group_member.freezed.dart';
part 'group_member.g.dart';

/// Access level dentro do grupo (autoridade)
enum AccessLevel {
  @JsonValue('superAdmin') superAdmin,  // Criador, 1 por grupo, pode transferir
  @JsonValue('admin') admin,            // Pode gerir membros e permissões
  @JsonValue('member') member,          // Utilizador normal
}

/// Permissões granulares dentro do grupo
enum Permission {
  // Gestão de calendário
  @JsonValue('manageEntities') manageEntities,         // Criar/editar/eliminar medicações/eventos/rotinas
  @JsonValue('confirmEntities') confirmEntities,       // Marcar como concluído/tomado

  // Gestão de membros (apenas Admins)
  @JsonValue('manageMembers') manageMembers,           // Convidar/remover/alterar permissões

  // Álbum de fotos
  @JsonValue('managePhotoAlbum') managePhotoAlbum,     // Adicionar/editar/eliminar fotos
  @JsonValue('viewPhotoAlbum') viewPhotoAlbum,         // Apenas visualizar fotos

  // Dados sensíveis (futuro)
  @JsonValue('viewSensitiveData') viewSensitiveData,   // Acesso a documentos/relatórios médicos

  // Configurações do grupo
  @JsonValue('manageGroupSettings') manageGroupSettings, // Alterar nome do grupo, configurações
}

/// Representa a participação de um utilizador num grupo específico
///
/// Separado de UserProfile porque um user pode estar em vários grupos (futuro)
/// e ter roles/permissões diferentes em cada um
@freezed
class GroupMember with _$GroupMember {
  const GroupMember._();

  const factory GroupMember({
    required String userId,
    required String groupId,
    required String userName,              // Denormalizado para performance
    required String userEmail,             // Denormalizado para UI
    required UserRole role,                // patient, caregiver, family (relação com o paciente)
    required AccessLevel accessLevel,      // superAdmin, admin, member (autoridade no grupo)
    required List<Permission> permissions, // Permissões granulares
    required DateTime joinedAt,
    String? invitedBy,                     // userId de quem convidou
    DateTime? lastActive,                  // Última atividade (atualizado automaticamente)
    @Default(true) bool isActive,          // Pode ser desativado sem remover
  }) = _GroupMember;

  factory GroupMember.fromJson(Map<String, dynamic> json) =>
      _$GroupMemberFromJson(json);

  /// Helpers para verificação de permissões
  bool get isSuperAdmin => accessLevel == AccessLevel.superAdmin;
  bool get isAdmin => accessLevel == AccessLevel.admin || isSuperAdmin;
  bool get isPatient => role == UserRole.patient;

  bool hasPermission(Permission permission) => permissions.contains(permission);
  bool hasAnyPermission(List<Permission> perms) => perms.any((p) => permissions.contains(p));
  bool hasAllPermissions(List<Permission> perms) => perms.every((p) => permissions.contains(p));
}
