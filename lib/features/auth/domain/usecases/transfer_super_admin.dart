// lib/features/auth/domain/usecases/transfer_super_admin.dart

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/activity_log.dart';
import '../repositories/activity_log_repository.dart';
import '../repositories/group_member_repository.dart';

/// Use Case: Transferir propriedade do grupo (Super Admin)
///
/// Orquestra:
/// 1. Validação de permissões (apenas Super Admin pode transferir)
/// 2. Validação do novo Super Admin (deve existir e ser Admin)
/// 3. Transferência atômica
/// 4. Logging da atividade
///
/// Regras de negócio:
/// - Apenas o Super Admin atual pode transferir
/// - Novo Super Admin deve já ser membro do grupo (preferencialmente Admin)
/// - Operação é atômica: antigo Super Admin → Admin, novo membro → Super Admin
/// - Antigo Super Admin mantém todas as permissões de Admin
class TransferSuperAdmin {
  final GroupMemberRepository _memberRepository;
  final ActivityLogRepository _activityRepository;

  TransferSuperAdmin({
    required GroupMemberRepository memberRepository,
    required ActivityLogRepository activityRepository,
  })  : _memberRepository = memberRepository,
        _activityRepository = activityRepository;

  /// Parâmetros para transferir Super Admin
  ///
  /// [groupId] - ID do grupo
  /// [currentSuperAdminId] - userId do Super Admin atual
  /// [newSuperAdminId] - userId do novo Super Admin
  /// [currentSuperAdminName] - Nome do Super Admin atual (para logging)
  Future<Either<Failure, void>> call({
    required String groupId,
    required String currentSuperAdminId,
    required String newSuperAdminId,
    required String currentSuperAdminName,
  }) async {
    try {
      // 1. Verificar se quem está a transferir é Super Admin
      final isSuperAdminResult = await _memberRepository.isSuperAdmin(
        groupId,
        currentSuperAdminId,
      );
      final isSuperAdmin = isSuperAdminResult.fold(
        (failure) => throw failure,
        (result) => result,
      );

      if (!isSuperAdmin) {
        return Left(PermissionFailure('Apenas o Super Admin pode transferir a propriedade'));
      }

      // 2. Não pode transferir para si próprio
      if (currentSuperAdminId == newSuperAdminId) {
        return Left(ValidationFailure('Não pode transferir para si próprio'));
      }

      // 3. Verificar se novo Super Admin existe
      final newMemberResult = await _memberRepository.getMember(
        groupId,
        newSuperAdminId,
      );
      final newMember = newMemberResult.fold(
        (failure) => throw failure,
        (m) => m,
      );

      if (newMember == null) {
        return Left(NotFoundFailure('Novo Super Admin não encontrado'));
      }

      if (!newMember.isActive) {
        return Left(ValidationFailure('Novo Super Admin não está ativo'));
      }

      // 4. Transferir (repository faz operação atômica)
      final transferResult = await _memberRepository.transferSuperAdmin(
        groupId,
        currentSuperAdminId,
        newSuperAdminId,
      );

      return transferResult.fold(
        (failure) => Left(failure),
        (_) async {
          // 5. Registar atividade
          final activityLog = ActivityLog(
            id: '',
            groupId: groupId,
            type: ActivityType.superAdminTransferred,
            performedBy: currentSuperAdminId,
            performedByName: currentSuperAdminName,
            timestamp: DateTime.now(),
            targetUserId: newSuperAdminId,
            targetUserName: newMember.userName,
            metadata: {
              'oldSuperAdminId': currentSuperAdminId,
              'oldSuperAdminName': currentSuperAdminName,
              'newSuperAdminId': newSuperAdminId,
              'newSuperAdminName': newMember.userName,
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
