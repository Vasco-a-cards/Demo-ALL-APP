// lib/features/auth/domain/entities/group_invite.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'group_invite.freezed.dart';
part 'group_invite.g.dart';

/// Convite para entrar num grupo
///
/// Sistema de convites com código de 6 dígitos + link profundo opcional
/// Validade de 72h e limite de usos configurável
@freezed
class GroupInvite with _$GroupInvite {
  const GroupInvite._();

  const factory GroupInvite({
    required String id,
    required String groupId,
    required String groupName,        // Denormalizado para mostrar ao convidado
    required String patientName,      // Denormalizado para contexto
    required String code,             // Código de 6 dígitos (ex: ABC123)
    String? deepLink,                 // Link profundo opcional
    required String createdBy,        // userId do Admin que criou
    required DateTime createdAt,
    required DateTime expiresAt,      // 72h de validade por padrão
    @Default(10) int maxUses,         // Máximo de pessoas que podem usar
    @Default(0) int currentUses,      // Quantas pessoas já usaram
    @Default(true) bool isActive,     // Pode ser desativado manualmente
  }) = _GroupInvite;

  factory GroupInvite.fromJson(Map<String, dynamic> json) =>
      _$GroupInviteFromJson(json);

  /// Helpers para validação
  bool get isExpired => DateTime.now().isAfter(expiresAt);
  bool get isMaxedOut => currentUses >= maxUses;
  bool get isUsable => isActive && !isExpired && !isMaxedOut;
  int get remainingUses => maxUses - currentUses;

  /// Tempo restante até expirar
  Duration get timeUntilExpiry {
    if (isExpired) return Duration.zero;
    return expiresAt.difference(DateTime.now());
  }

  /// Descrição do status do convite
  String get statusDescription {
    if (!isActive) return 'Desativado';
    if (isExpired) return 'Expirado';
    if (isMaxedOut) return 'Limite atingido';
    return 'Ativo';
  }
}
