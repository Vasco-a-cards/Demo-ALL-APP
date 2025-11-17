// lib/features/auth/domain/entities/activity_log.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'activity_log.freezed.dart';
part 'activity_log.g.dart';

/// Tipos de atividades que podem ser registadas no histórico
enum ActivityType {
  // === Membros ===
  @JsonValue('memberJoined') memberJoined,
  @JsonValue('memberRemoved') memberRemoved,
  @JsonValue('memberRoleChanged') memberRoleChanged,
  @JsonValue('memberPermissionsChanged') memberPermissionsChanged,
  @JsonValue('memberPromotedToAdmin') memberPromotedToAdmin,
  @JsonValue('memberDemotedFromAdmin') memberDemotedFromAdmin,
  @JsonValue('superAdminTransferred') superAdminTransferred,

  // === Entidades do Calendário ===
  @JsonValue('medicationCreated') medicationCreated,
  @JsonValue('medicationEdited') medicationEdited,
  @JsonValue('medicationDeleted') medicationDeleted,
  @JsonValue('eventCreated') eventCreated,
  @JsonValue('eventEdited') eventEdited,
  @JsonValue('eventDeleted') eventDeleted,
  @JsonValue('routineCreated') routineCreated,
  @JsonValue('routineEdited') routineEdited,
  @JsonValue('routineDeleted') routineDeleted,

  // === Confirmações e Ações ===
  @JsonValue('occurrenceConfirmed') occurrenceConfirmed,
  @JsonValue('occurrenceCancelled') occurrenceCancelled,
  @JsonValue('occurrenceRescheduled') occurrenceRescheduled,

  // === Grupo ===
  @JsonValue('groupSettingsChanged') groupSettingsChanged,
  @JsonValue('inviteCreated') inviteCreated,
}

/// Registo de atividade no grupo (audit trail)
///
/// Todas as ações importantes são registadas para transparência e auditoria
/// Visível apenas para Admins
@freezed
class ActivityLog with _$ActivityLog {
  const ActivityLog._();

  const factory ActivityLog({
    required String id,
    required String groupId,
    required ActivityType type,
    required String performedBy,        // userId de quem realizou a ação
    required String performedByName,    // Nome do utilizador (denormalizado)
    required DateTime timestamp,
    @Default({}) Map<String, dynamic> metadata, // Dados adicionais (ex: entityId, old/new values)
    String? targetUserId,               // Se a ação afetou outro membro
    String? targetUserName,             // Nome do membro afetado (denormalizado)
  }) = _ActivityLog;

  factory ActivityLog.fromJson(Map<String, dynamic> json) =>
      _$ActivityLogFromJson(json);

  /// Descrição legível da atividade
  String get description {
    switch (type) {
      // Membros
      case ActivityType.memberJoined:
        return '$performedByName entrou no grupo';
      case ActivityType.memberRemoved:
        return '$performedByName removeu $targetUserName do grupo';
      case ActivityType.memberRoleChanged:
        final oldRole = metadata['oldRole'] ?? '';
        final newRole = metadata['newRole'] ?? '';
        return '$performedByName alterou o papel de $targetUserName de $oldRole para $newRole';
      case ActivityType.memberPermissionsChanged:
        return '$performedByName alterou as permissões de $targetUserName';
      case ActivityType.memberPromotedToAdmin:
        return '$performedByName promoveu $targetUserName a Administrador';
      case ActivityType.memberDemotedFromAdmin:
        return '$performedByName removeu $targetUserName de Administrador';
      case ActivityType.superAdminTransferred:
        return '$performedByName transferiu a propriedade do grupo para $targetUserName';

      // Medicações
      case ActivityType.medicationCreated:
        final name = metadata['name'] ?? 'medicação';
        return '$performedByName criou a medicação "$name"';
      case ActivityType.medicationEdited:
        final name = metadata['name'] ?? 'medicação';
        return '$performedByName editou a medicação "$name"';
      case ActivityType.medicationDeleted:
        final name = metadata['name'] ?? 'medicação';
        return '$performedByName eliminou a medicação "$name"';

      // Eventos
      case ActivityType.eventCreated:
        final title = metadata['title'] ?? 'evento';
        return '$performedByName criou o evento "$title"';
      case ActivityType.eventEdited:
        final title = metadata['title'] ?? 'evento';
        return '$performedByName editou o evento "$title"';
      case ActivityType.eventDeleted:
        final title = metadata['title'] ?? 'evento';
        return '$performedByName eliminou o evento "$title"';

      // Rotinas
      case ActivityType.routineCreated:
        final title = metadata['title'] ?? 'rotina';
        return '$performedByName criou a rotina "$title"';
      case ActivityType.routineEdited:
        final title = metadata['title'] ?? 'rotina';
        return '$performedByName editou a rotina "$title"';
      case ActivityType.routineDeleted:
        final title = metadata['title'] ?? 'rotina';
        return '$performedByName eliminou a rotina "$title"';

      // Confirmações
      case ActivityType.occurrenceConfirmed:
        final entityName = metadata['entityName'] ?? 'medicação';
        return '$performedByName confirmou $entityName';
      case ActivityType.occurrenceCancelled:
        final entityName = metadata['entityName'] ?? 'medicação';
        return '$performedByName cancelou $entityName';
      case ActivityType.occurrenceRescheduled:
        final entityName = metadata['entityName'] ?? 'medicação';
        return '$performedByName reagendou $entityName';

      // Grupo
      case ActivityType.groupSettingsChanged:
        return '$performedByName alterou as configurações do grupo';
      case ActivityType.inviteCreated:
        return '$performedByName criou um convite';
    }
  }

  /// Ícone para o tipo de atividade (nome do ícone Material)
  String get iconName {
    switch (type) {
      case ActivityType.memberJoined:
        return 'person_add';
      case ActivityType.memberRemoved:
        return 'person_remove';
      case ActivityType.memberRoleChanged:
      case ActivityType.memberPermissionsChanged:
        return 'edit';
      case ActivityType.memberPromotedToAdmin:
        return 'shield';
      case ActivityType.memberDemotedFromAdmin:
        return 'shield_outlined';
      case ActivityType.superAdminTransferred:
        return 'swap_horiz';

      case ActivityType.medicationCreated:
      case ActivityType.eventCreated:
      case ActivityType.routineCreated:
        return 'add_circle';
      case ActivityType.medicationEdited:
      case ActivityType.eventEdited:
      case ActivityType.routineEdited:
        return 'edit';
      case ActivityType.medicationDeleted:
      case ActivityType.eventDeleted:
      case ActivityType.routineDeleted:
        return 'delete';

      case ActivityType.occurrenceConfirmed:
        return 'check_circle';
      case ActivityType.occurrenceCancelled:
        return 'cancel';
      case ActivityType.occurrenceRescheduled:
        return 'schedule';

      case ActivityType.groupSettingsChanged:
        return 'settings';
      case ActivityType.inviteCreated:
        return 'link';
    }
  }
}
