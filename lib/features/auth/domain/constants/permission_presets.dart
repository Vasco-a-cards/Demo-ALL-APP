// lib/features/auth/domain/constants/permission_presets.dart

import '../entities/group_member.dart';
import '../entities/user_profile.dart';

/// Permissões padrão para cada role e access level
///
/// Define quais permissões são concedidas automaticamente
/// quando um membro entra no grupo ou é promovido
class PermissionPresets {
  PermissionPresets._(); // Private constructor - static class

  /// Permissões padrão quando PACIENTE entra no grupo
  static const List<Permission> patientDefault = [
    Permission.confirmEntities,    // Pode confirmar as suas próprias medicações/rotinas
    Permission.viewPhotoAlbum,     // Pode ver fotos do álbum
  ];

  /// Permissões padrão quando CUIDADOR entra no grupo
  static const List<Permission> caregiverDefault = [
    Permission.confirmEntities,    // Pode confirmar medicações/rotinas
    Permission.viewPhotoAlbum,     // Pode ver fotos do álbum
  ];

  /// Permissões padrão quando FAMÍLIA/AMIGO entra no grupo
  static const List<Permission> familyDefault = [
    Permission.viewPhotoAlbum,     // Apenas visualizar fotos
  ];

  /// Permissões ADICIONAIS concedidas quando promovido a ADMIN
  /// (adicionadas às permissões que já tem como membro)
  static const List<Permission> adminAdditional = [
    Permission.manageMembers,       // Gerir membros do grupo
    Permission.manageGroupSettings, // Alterar configurações do grupo
  ];

  /// Permissões COMPLETAS de SUPER ADMIN
  /// (todas as permissões disponíveis)
  static const List<Permission> superAdminFull = [
    Permission.manageEntities,
    Permission.confirmEntities,
    Permission.manageMembers,
    Permission.managePhotoAlbum,
    Permission.viewPhotoAlbum,
    Permission.viewSensitiveData,
    Permission.manageGroupSettings,
  ];

  // ============================================================================
  // MÉTODOS HELPER
  // ============================================================================

  /// Obter permissões padrão baseado no role do utilizador
  ///
  /// Chamado quando um novo membro entra no grupo
  static List<Permission> getDefaultForRole(UserRole role) {
    switch (role) {
      case UserRole.patient:
        return [...patientDefault]; // Clone para evitar modificações acidentais
      case UserRole.caregiver:
        return [...caregiverDefault];
      case UserRole.family:
        return [...familyDefault];
    }
  }

  /// Promover membro a Admin
  ///
  /// Adiciona permissões de admin às permissões existentes do membro
  /// @param currentPermissions - permissões atuais do membro
  /// @returns nova lista com permissões de admin adicionadas
  static List<Permission> promoteToAdmin(List<Permission> currentPermissions) {
    final Set<Permission> perms = {
      ...currentPermissions,
      ...adminAdditional,
    };
    return perms.toList();
  }

  /// Despromover Admin a Member
  ///
  /// Remove permissões de admin, mantendo as permissões de membro
  /// @param currentPermissions - permissões atuais do admin
  /// @returns nova lista sem permissões de admin
  static List<Permission> demoteFromAdmin(List<Permission> currentPermissions) {
    return currentPermissions
        .where((p) => !adminAdditional.contains(p))
        .toList();
  }

  /// Verificar se um conjunto de permissões inclui permissões de admin
  static bool hasAdminPermissions(List<Permission> permissions) {
    return permissions.any((p) => adminAdditional.contains(p));
  }

  /// Obter descrição legível de uma permissão
  static String getPermissionDescription(Permission permission) {
    switch (permission) {
      case Permission.manageEntities:
        return 'Gerir medicações, eventos e rotinas';
      case Permission.confirmEntities:
        return 'Confirmar medicações e rotinas';
      case Permission.manageMembers:
        return 'Gerir membros do grupo';
      case Permission.managePhotoAlbum:
        return 'Gerir álbum de fotos';
      case Permission.viewPhotoAlbum:
        return 'Ver álbum de fotos';
      case Permission.viewSensitiveData:
        return 'Ver dados sensíveis';
      case Permission.manageGroupSettings:
        return 'Gerir configurações do grupo';
    }
  }

  /// Obter ícone para uma permissão (nome do ícone Material)
  static String getPermissionIcon(Permission permission) {
    switch (permission) {
      case Permission.manageEntities:
        return 'edit_calendar';
      case Permission.confirmEntities:
        return 'check_circle';
      case Permission.manageMembers:
        return 'group';
      case Permission.managePhotoAlbum:
        return 'photo_library';
      case Permission.viewPhotoAlbum:
        return 'photo';
      case Permission.viewSensitiveData:
        return 'lock';
      case Permission.manageGroupSettings:
        return 'settings';
    }
  }
}
