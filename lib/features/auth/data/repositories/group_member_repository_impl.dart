// lib/features/auth/data/repositories/group_member_repository_impl.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/group_member.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/group_member_repository.dart';

class GroupMemberRepositoryImpl implements GroupMemberRepository {
  final FirebaseFirestore _firestore;

  GroupMemberRepositoryImpl({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  // ============================================================================
  // COLLECTION REFERENCES
  // ============================================================================

  CollectionReference _membersCollection(String groupId) {
    return _firestore.collection('groups').doc(groupId).collection('members');
  }

  DocumentReference _memberDoc(String groupId, String userId) {
    return _membersCollection(groupId).doc(userId);
  }

  DocumentReference _groupDoc(String groupId) {
    return _firestore.collection('groups').doc(groupId);
  }

  DocumentReference _userProfileDoc(String userId) {
    return _firestore.collection('users').doc(userId);
  }

  // ============================================================================
  // CREATE
  // ============================================================================

  @override
  Future<Either<Failure, void>> addMember(GroupMember member) async {
    try {
      // 1. Validar se pode adicionar paciente
      if (member.role == UserRole.patient) {
        final hasPatient = await groupHasPatient(member.groupId);
        final hasPatientResult = hasPatient.fold(
          (failure) => throw failure,
          (result) => result,
        );

        if (hasPatientResult) {
          return Left(ValidationFailure('Já existe um paciente neste grupo'));
        }
      }

      // 2. Usar batch write para operação atômica
      final batch = _firestore.batch();

      // 2a. Criar documento do membro
      final memberRef = _memberDoc(member.groupId, member.userId);
      batch.set(memberRef, member.toJson());

      // 2b. Atualizar Group.memberIds
      final groupRef = _groupDoc(member.groupId);
      batch.update(groupRef, {
        'memberIds': FieldValue.arrayUnion([member.userId]),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // 2c. Se for admin, atualizar Group.adminIds
      if (member.isAdmin) {
        batch.update(groupRef, {
          'adminIds': FieldValue.arrayUnion([member.userId]),
        });
      }

      // 2d. Se for paciente, atualizar Group.patientId e patientName
      if (member.role == UserRole.patient) {
        batch.update(groupRef, {
          'patientId': member.userId,
          'patientName': member.userName,
        });
      }

      // 3. Commit batch
      await batch.commit();

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao adicionar membro'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  // ============================================================================
  // READ
  // ============================================================================

  @override
  Future<Either<Failure, GroupMember?>> getMember(
    String groupId,
    String userId,
  ) async {
    try {
      final doc = await _memberDoc(groupId, userId).get();

      if (!doc.exists) {
        return const Right(null);
      }

      final data = doc.data() as Map<String, dynamic>;
      return Right(GroupMember.fromJson(data));
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao obter membro'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Stream<GroupMember?> watchMember(String groupId, String userId) {
    return _memberDoc(groupId, userId).snapshots().map((snapshot) {
      if (!snapshot.exists) return null;
      return GroupMember.fromJson(snapshot.data() as Map<String, dynamic>);
    });
  }

  @override
  Stream<List<GroupMember>> watchGroupMembers(String groupId) {
    return _membersCollection(groupId)
        .where('isActive', isEqualTo: true)
        .orderBy('joinedAt', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => GroupMember.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
    });
  }

  @override
  Future<Either<Failure, List<GroupMember>>> getGroupMembers(
    String groupId,
  ) async {
    try {
      final snapshot = await _membersCollection(groupId)
          .where('isActive', isEqualTo: true)
          .orderBy('joinedAt', descending: false)
          .get();

      final members = snapshot.docs
          .map((doc) => GroupMember.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      return Right(members);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao obter membros'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<GroupMember>>> getMembersByRole(
    String groupId,
    UserRole role,
  ) async {
    try {
      final snapshot = await _membersCollection(groupId)
          .where('isActive', isEqualTo: true)
          .where('role', isEqualTo: role.name)
          .get();

      final members = snapshot.docs
          .map((doc) => GroupMember.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      return Right(members);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao obter membros por role'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<GroupMember>>> getAdmins(String groupId) async {
    try {
      final snapshot = await _membersCollection(groupId)
          .where('isActive', isEqualTo: true)
          .where('accessLevel', whereIn: ['admin', 'superAdmin']).get();

      final admins = snapshot.docs
          .map((doc) => GroupMember.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      return Right(admins);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao obter admins'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  // ============================================================================
  // UPDATE
  // ============================================================================

  @override
  Future<Either<Failure, void>> updateMember(GroupMember member) async {
    try {
      await _memberDoc(member.groupId, member.userId).update(member.toJson());
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao atualizar membro'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateMemberRole(
    String groupId,
    String userId,
    UserRole newRole,
  ) async {
    try {
      // 1. Validar se pode mudar para paciente
      if (newRole == UserRole.patient) {
        final hasPatient = await groupHasPatient(groupId);
        final hasPatientResult = hasPatient.fold(
          (failure) => throw failure,
          (result) => result,
        );

        if (hasPatientResult) {
          return Left(ValidationFailure('Já existe um paciente neste grupo'));
        }
      }

      // 2. Obter membro atual
      final memberResult = await getMember(groupId, userId);
      final member = memberResult.fold(
        (failure) => throw failure,
        (m) => m,
      );

      if (member == null) {
        return Left(NotFoundFailure('Membro não encontrado'));
      }

      final batch = _firestore.batch();

      // 3. Atualizar role do membro
      batch.update(_memberDoc(groupId, userId), {
        'role': newRole.name,
      });

      // 4. Se mudou para paciente, atualizar Group
      if (newRole == UserRole.patient) {
        batch.update(_groupDoc(groupId), {
          'patientId': userId,
          'patientName': member.userName,
        });
      }

      // 5. Se era paciente e mudou para outro role, limpar Group.patientId
      if (member.role == UserRole.patient && newRole != UserRole.patient) {
        batch.update(_groupDoc(groupId), {
          'patientId': FieldValue.delete(),
          'patientName': FieldValue.delete(),
        });
      }

      await batch.commit();
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao atualizar role'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateMemberAccessLevel(
    String groupId,
    String userId,
    AccessLevel newLevel,
  ) async {
    try {
      final batch = _firestore.batch();

      // 1. Atualizar accessLevel do membro
      batch.update(_memberDoc(groupId, userId), {
        'accessLevel': newLevel.name,
      });

      // 2. Atualizar Group.adminIds
      final groupRef = _groupDoc(groupId);

      if (newLevel == AccessLevel.admin || newLevel == AccessLevel.superAdmin) {
        // Adicionar a adminIds
        batch.update(groupRef, {
          'adminIds': FieldValue.arrayUnion([userId]),
        });
      } else {
        // Remover de adminIds
        batch.update(groupRef, {
          'adminIds': FieldValue.arrayRemove([userId]),
        });
      }

      await batch.commit();
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao atualizar access level'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateMemberPermissions(
    String groupId,
    String userId,
    List<Permission> permissions,
  ) async {
    try {
      await _memberDoc(groupId, userId).update({
        'permissions': permissions.map((p) => p.name).toList(),
      });
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao atualizar permissões'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateLastActive(
    String groupId,
    String userId,
  ) async {
    try {
      await _memberDoc(groupId, userId).update({
        'lastActive': FieldValue.serverTimestamp(),
      });
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao atualizar lastActive'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> transferSuperAdmin(
    String groupId,
    String currentSuperAdminId,
    String newSuperAdminId,
  ) async {
    try {
      final batch = _firestore.batch();

      // 1. Antigo Super Admin → Admin (mantém todas as permissões)
      batch.update(_memberDoc(groupId, currentSuperAdminId), {
        'accessLevel': AccessLevel.admin.name,
      });

      // 2. Novo membro → Super Admin
      batch.update(_memberDoc(groupId, newSuperAdminId), {
        'accessLevel': AccessLevel.superAdmin.name,
      });

      // 3. Atualizar Group.superAdminId
      batch.update(_groupDoc(groupId), {
        'superAdminId': newSuperAdminId,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      await batch.commit();
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao transferir Super Admin'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  // ============================================================================
  // DELETE
  // ============================================================================

  @override
  Future<Either<Failure, void>> removeMember(
    String groupId,
    String userId,
  ) async {
    try {
      // 1. Verificar se não é Super Admin
      final memberResult = await getMember(groupId, userId);
      final member = memberResult.fold(
        (failure) => throw failure,
        (m) => m,
      );

      if (member == null) {
        return Left(NotFoundFailure('Membro não encontrado'));
      }

      if (member.isSuperAdmin) {
        return Left(PermissionFailure('Não é possível remover o Super Admin'));
      }

      final batch = _firestore.batch();

      // 2. Eliminar documento do membro
      batch.delete(_memberDoc(groupId, userId));

      // 3. Atualizar Group.memberIds
      batch.update(_groupDoc(groupId), {
        'memberIds': FieldValue.arrayRemove([userId]),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // 4. Se era admin, remover de adminIds
      if (member.isAdmin) {
        batch.update(_groupDoc(groupId), {
          'adminIds': FieldValue.arrayRemove([userId]),
        });
      }

      // 5. Se era paciente, limpar patientId
      if (member.isPatient) {
        batch.update(_groupDoc(groupId), {
          'patientId': FieldValue.delete(),
          'patientName': FieldValue.delete(),
        });
      }

      // 6. Limpar UserProfile.groupId do utilizador
      batch.update(_userProfileDoc(userId), {
        'groupId': FieldValue.delete(),
      });

      await batch.commit();
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao remover membro'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deactivateMember(
    String groupId,
    String userId,
  ) async {
    try {
      await _memberDoc(groupId, userId).update({'isActive': false});
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao desativar membro'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> reactivateMember(
    String groupId,
    String userId,
  ) async {
    try {
      await _memberDoc(groupId, userId).update({'isActive': true});
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao reativar membro'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  // ============================================================================
  // PERMISSION CHECKS
  // ============================================================================

  @override
  Future<Either<Failure, bool>> hasPermission(
    String groupId,
    String userId,
    Permission permission,
  ) async {
    try {
      final memberResult = await getMember(groupId, userId);
      final member = memberResult.fold(
        (failure) => throw failure,
        (m) => m,
      );

      if (member == null || !member.isActive) {
        return const Right(false);
      }

      return Right(member.hasPermission(permission));
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao verificar permissão'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> hasAnyPermission(
    String groupId,
    String userId,
    List<Permission> permissions,
  ) async {
    try {
      final memberResult = await getMember(groupId, userId);
      final member = memberResult.fold(
        (failure) => throw failure,
        (m) => m,
      );

      if (member == null || !member.isActive) {
        return const Right(false);
      }

      return Right(member.hasAnyPermission(permissions));
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao verificar permissões'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> hasAllPermissions(
    String groupId,
    String userId,
    List<Permission> permissions,
  ) async {
    try {
      final memberResult = await getMember(groupId, userId);
      final member = memberResult.fold(
        (failure) => throw failure,
        (m) => m,
      );

      if (member == null || !member.isActive) {
        return const Right(false);
      }

      return Right(member.hasAllPermissions(permissions));
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao verificar permissões'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isAdmin(String groupId, String userId) async {
    try {
      final memberResult = await getMember(groupId, userId);
      final member = memberResult.fold(
        (failure) => throw failure,
        (m) => m,
      );

      if (member == null || !member.isActive) {
        return const Right(false);
      }

      return Right(member.isAdmin);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao verificar se é admin'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isSuperAdmin(
    String groupId,
    String userId,
  ) async {
    try {
      final memberResult = await getMember(groupId, userId);
      final member = memberResult.fold(
        (failure) => throw failure,
        (m) => m,
      );

      if (member == null || !member.isActive) {
        return const Right(false);
      }

      return Right(member.isSuperAdmin);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao verificar se é super admin'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isPatient(
    String groupId,
    String userId,
  ) async {
    try {
      final memberResult = await getMember(groupId, userId);
      final member = memberResult.fold(
        (failure) => throw failure,
        (m) => m,
      );

      if (member == null || !member.isActive) {
        return const Right(false);
      }

      return Right(member.isPatient);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao verificar se é paciente'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  // ============================================================================
  // HELPERS
  // ============================================================================

  @override
  Future<Either<Failure, bool>> groupHasPatient(String groupId) async {
    try {
      final snapshot = await _membersCollection(groupId)
          .where('role', isEqualTo: 'patient')
          .where('isActive', isEqualTo: true)
          .limit(1)
          .get();

      return Right(snapshot.docs.isNotEmpty);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao verificar paciente'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> getMemberCount(String groupId) async {
    try {
      final snapshot = await _membersCollection(groupId)
          .where('isActive', isEqualTo: true)
          .count()
          .get();

      return Right(snapshot.count ?? 0);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao contar membros'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> getAdminCount(String groupId) async {
    try {
      final snapshot = await _membersCollection(groupId)
          .where('isActive', isEqualTo: true)
          .where('accessLevel', whereIn: ['admin', 'superAdmin']).count()
          .get();

      return Right(snapshot.count ?? 0);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao contar admins'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
