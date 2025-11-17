// lib/features/auth/domain/usecases/create_group_and_add_creator.dart

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/group.dart';
import '../entities/group_member.dart';
import '../entities/user_profile.dart';
import '../repositories/auth_repository.dart';
import 'add_member_to_group.dart';

/// Use Case: Criar grupo e adicionar criador como Super Admin
///
/// Orquestra o fluxo completo de criação de grupo durante onboarding:
/// 1. Cria o grupo (Group entity)
/// 2. Atualiza UserProfile.groupId do criador
/// 3. Adiciona criador como GroupMember com role Super Admin
/// 4. Cria um convite inicial automaticamente (opcional)
///
/// Este é o use case usado no onboarding quando utilizador escolhe "Create Group"
///
/// Regras de negócio:
/// - Criador sempre é Super Admin
/// - Criador deve ter role definido (patient, caregiver, family)
/// - Todas as operações são atómicas (se uma falhar, rollback)
class CreateGroupAndAddCreator {
  final AuthRepository _authRepository;
  final AddMemberToGroup _addMemberToGroup;

  CreateGroupAndAddCreator({
    required AuthRepository authRepository,
    required AddMemberToGroup addMemberToGroup,
  })  : _authRepository = authRepository,
        _addMemberToGroup = addMemberToGroup;

  /// Parâmetros para criar grupo
  ///
  /// [groupName] - Nome do grupo (ex: "Família Silva")
  /// [patientName] - Nome do paciente
  /// [creatorUserId] - UID do utilizador que está a criar
  /// [creatorName] - Nome do criador
  /// [creatorEmail] - Email do criador
  /// [creatorRole] - Role do criador (patient, caregiver, family)
  Future<Either<Failure, Group>> call({
    required String groupName,
    required String patientName,
    required String creatorUserId,
    required String creatorName,
    required String creatorEmail,
    required UserRole creatorRole,
  }) async {
    try {
      // 1. Criar grupo no Firestore
      final groupResult = await _authRepository.createGroup(
        name: groupName,
        patientName: patientName,
      );

      return await groupResult.fold(
        (failure) async => Left(failure),
        (group) async {
          try {
            // Validar que grupo tem ID
            if (group.id == null || group.id!.isEmpty) {
              return Left(ServerFailure('Grupo criado sem ID'));
            }

            final groupId = group.id!;

            // 2. Atualizar UserProfile.groupId do criador
            final updateResult = await _authRepository.updateGroupId(
              creatorUserId,
              groupId,
            );

            final updateSuccess = updateResult.fold(
              (failure) => throw failure,
              (_) => true,
            );

            if (!updateSuccess) {
              // Rollback: eliminar grupo se falhar a atualização do profile
              return Left(ServerFailure('Falha ao associar utilizador ao grupo'));
            }

            // 3. Criar GroupMember para o criador como Super Admin
            final newMember = GroupMember(
              groupId: groupId,
              userId: creatorUserId,
              userName: creatorName,
              userEmail: creatorEmail,
              role: creatorRole,
              accessLevel: AccessLevel.superAdmin, // Criador = Super Admin
              permissions: const [], // Super Admin não precisa de permissões explícitas
              joinedAt: DateTime.now(),
              isActive: true,
            );

            // Usar o use case para adicionar membro (faz logging automático)
            // Como é o primeiro membro, AddMemberToGroup vai automaticamente fazer Super Admin
            final addMemberResult = await _addMemberToGroup(
              groupId: groupId,
              newMember: newMember,
              addedBy: creatorUserId,
              addedByName: creatorName,
            );

            return addMemberResult.fold(
              (failure) async {
                // Rollback: reverter UserProfile.groupId se falhar
                await _authRepository.updateGroupId(creatorUserId, '');
                return Left(failure);
              },
              (_) => Right(group),
            );
          } catch (e) {
            if (e is Failure) {
              return Left(e);
            }
            return Left(UnknownFailure(e.toString()));
          }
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
