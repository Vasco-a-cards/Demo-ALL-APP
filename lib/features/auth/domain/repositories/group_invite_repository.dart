// lib/features/auth/domain/repositories/group_invite_repository.dart

import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/group_invite.dart';

/// Repository para gestão de convites de grupo
///
/// Responsável por criar, validar e gerir convites
/// com códigos de 6 dígitos
abstract class GroupInviteRepository {
  // ============================================================================
  // CREATE
  // ============================================================================

  /// Criar novo convite para o grupo
  ///
  /// Gera código único de 6 dígitos
  /// Define expiresAt = now + 72h
  /// @param maxUses - número máximo de pessoas que podem usar (default: 10)
  Future<Either<Failure, GroupInvite>> createInvite({
    required String groupId,
    required String createdBy,
    int maxUses = 10,
    Duration? validity, // Opcional, default: 72 horas
  });

  // ============================================================================
  // READ
  // ============================================================================

  /// Obter convite pelo código
  ///
  /// Busca em TODOS os grupos (não filtra por groupId)
  /// Necessário index no Firestore: code ASC
  Future<Either<Failure, GroupInvite?>> getInviteByCode(String code);

  /// Obter convite específico por ID
  Future<Either<Failure, GroupInvite?>> getInviteById(
    String groupId,
    String inviteId,
  );

  /// Observar convites do grupo (stream)
  ///
  /// Para tela de gestão de convites
  /// Ordena por createdAt descendente (mais recentes primeiro)
  Stream<List<GroupInvite>> watchGroupInvites(String groupId);

  /// Obter lista de convites ativos do grupo
  ///
  /// Filtra por: isActive = true && !isExpired && !isMaxedOut
  Future<Either<Failure, List<GroupInvite>>> getActiveInvites(String groupId);

  /// Obter todos os convites do grupo (snapshot único)
  Future<Either<Failure, List<GroupInvite>>> getAllInvites(String groupId);

  // ============================================================================
  // UPDATE
  // ============================================================================

  /// Incrementar contador de usos do convite
  ///
  /// Chamado quando alguém usa o convite para entrar no grupo
  /// Incrementa currentUses em 1
  Future<Either<Failure, void>> incrementInviteUses(
    String groupId,
    String inviteId,
  );

  /// Desativar convite manualmente
  ///
  /// Define isActive = false
  /// Útil quando Admin quer invalidar um convite antes de expirar
  Future<Either<Failure, void>> deactivateInvite(
    String groupId,
    String inviteId,
  );

  /// Reativar convite
  ///
  /// Define isActive = true
  /// Só funciona se não estiver expirado
  Future<Either<Failure, void>> reactivateInvite(
    String groupId,
    String inviteId,
  );

  // ============================================================================
  // DELETE
  // ============================================================================

  /// Eliminar convite permanentemente
  ///
  /// Remove documento do Firestore
  /// Usar com cuidado (prefer deactivate)
  Future<Either<Failure, void>> deleteInvite(String groupId, String inviteId);

  /// Eliminar convites expirados do grupo
  ///
  /// Operação de limpeza para remover convites antigos
  /// Filtra por expiresAt < now
  Future<Either<Failure, int>> deleteExpiredInvites(String groupId);

  // ============================================================================
  // VALIDATION
  // ============================================================================

  /// Validar se convite pode ser usado
  ///
  /// Verifica:
  /// - Convite existe
  /// - isActive = true
  /// - Não expirou
  /// - Não atingiu maxUses
  ///
  /// @returns ValidationResult com mensagem de erro se inválido
  Future<Either<Failure, InviteValidationResult>> validateInvite(String code);

  // ============================================================================
  // HELPERS
  // ============================================================================

  /// Gerar código único de convite
  ///
  /// Formato: 6 caracteres alfanuméricos maiúsculos (ex: ABC123)
  /// Verifica unicidade antes de retornar
  String generateInviteCode();

  /// Gerar deep link para o convite
  ///
  /// Formato: yourapp://join?code=ABC123
  /// Para partilhar via WhatsApp, SMS, etc.
  String generateDeepLink(String code);
}

/// Resultado da validação de convite
class InviteValidationResult {
  final bool isValid;
  final String? errorMessage;
  final GroupInvite? invite;

  const InviteValidationResult({
    required this.isValid,
    this.errorMessage,
    this.invite,
  });

  factory InviteValidationResult.valid(GroupInvite invite) {
    return InviteValidationResult(
      isValid: true,
      invite: invite,
    );
  }

  factory InviteValidationResult.invalid(String errorMessage) {
    return InviteValidationResult(
      isValid: false,
      errorMessage: errorMessage,
    );
  }
}
