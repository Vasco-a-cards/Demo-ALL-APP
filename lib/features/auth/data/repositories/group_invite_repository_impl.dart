// lib/features/auth/data/repositories/group_invite_repository_impl.dart

import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/group_invite.dart';
import '../../domain/repositories/group_invite_repository.dart';

class GroupInviteRepositoryImpl implements GroupInviteRepository {
  final FirebaseFirestore _firestore;

  GroupInviteRepositoryImpl({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  // ============================================================================
  // COLLECTION REFERENCES
  // ============================================================================

  CollectionReference _invitesCollection(String groupId) {
    return _firestore.collection('groups').doc(groupId).collection('invites');
  }

  DocumentReference _inviteDoc(String groupId, String inviteId) {
    return _invitesCollection(groupId).doc(inviteId);
  }


  // ============================================================================
  // CREATE
  // ============================================================================

  @override
  Future<Either<Failure, GroupInvite>> createInvite({
    required String groupId,
    required String createdBy,
    int maxUses = 10,
    Duration? validity,
  }) async {
    try {
      // 1. Obter informações do grupo
      final groupDoc = await _firestore.collection('groups').doc(groupId).get();

      if (!groupDoc.exists) {
        return Left(NotFoundFailure('Grupo não encontrado'));
      }

      final groupData = groupDoc.data() as Map<String, dynamic>;
      final groupName = groupData['name'] as String? ?? '';
      final patientName = groupData['patientName'] as String? ?? 'Sem paciente';

      // 2. Gerar código único
      String code;
      bool isUnique = false;
      int attempts = 0;
      const maxAttempts = 10;

      do {
        code = generateInviteCode();
        final existingInvite = await getInviteByCode(code);
        isUnique = existingInvite.fold(
          (failure) => throw failure,
          (invite) => invite == null,
        );
        attempts++;

        if (attempts >= maxAttempts && !isUnique) {
          return Left(ServerFailure('Não foi possível gerar código único'));
        }
      } while (!isUnique);

      // 3. Criar convite
      final now = DateTime.now();
      final expiresAt = now.add(validity ?? const Duration(hours: 72));

      final invite = GroupInvite(
        id: _invitesCollection(groupId).doc().id,
        groupId: groupId,
        groupName: groupName,
        patientName: patientName,
        code: code,
        createdBy: createdBy,
        createdAt: now,
        expiresAt: expiresAt,
        maxUses: maxUses,
        currentUses: 0,
        isActive: true,
      );

      // 4. Guardar no Firestore
      await _inviteDoc(groupId, invite.id).set(invite.toJson());

      return Right(invite);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao criar convite'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  // ============================================================================
  // READ
  // ============================================================================

  @override
  Future<Either<Failure, GroupInvite?>> getInviteByCode(String code) async {
    try {
      // Buscar em TODOS os grupos usando collectionGroup
      final snapshot = await _firestore
          .collectionGroup('invites')
          .where('code', isEqualTo: code)
          .limit(1)
          .get();

      if (snapshot.docs.isEmpty) {
        return const Right(null);
      }

      final data = snapshot.docs.first.data();
      return Right(GroupInvite.fromJson(data));
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao buscar convite'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, GroupInvite?>> getInviteById(
    String groupId,
    String inviteId,
  ) async {
    try {
      final doc = await _inviteDoc(groupId, inviteId).get();

      if (!doc.exists) {
        return const Right(null);
      }

      final data = doc.data() as Map<String, dynamic>;
      return Right(GroupInvite.fromJson(data));
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao obter convite'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Stream<List<GroupInvite>> watchGroupInvites(String groupId) {
    return _invitesCollection(groupId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => GroupInvite.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
    });
  }

  @override
  Future<Either<Failure, List<GroupInvite>>> getActiveInvites(
    String groupId,
  ) async {
    try {
      final now = Timestamp.now();

      final snapshot = await _invitesCollection(groupId)
          .where('isActive', isEqualTo: true)
          .where('expiresAt', isGreaterThan: now)
          .get();

      // Filtrar também por maxUses (não pode fazer no Firestore devido a limitações)
      final invites = snapshot.docs
          .map((doc) => GroupInvite.fromJson(doc.data() as Map<String, dynamic>))
          .where((invite) => invite.currentUses < invite.maxUses)
          .toList();

      return Right(invites);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao obter convites ativos'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<GroupInvite>>> getAllInvites(
    String groupId,
  ) async {
    try {
      final snapshot = await _invitesCollection(groupId)
          .orderBy('createdAt', descending: true)
          .get();

      final invites = snapshot.docs
          .map((doc) => GroupInvite.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      return Right(invites);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao obter convites'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  // ============================================================================
  // UPDATE
  // ============================================================================

  @override
  Future<Either<Failure, void>> incrementInviteUses(
    String groupId,
    String inviteId,
  ) async {
    try {
      await _inviteDoc(groupId, inviteId).update({
        'currentUses': FieldValue.increment(1),
      });
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao incrementar usos'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deactivateInvite(
    String groupId,
    String inviteId,
  ) async {
    try {
      await _inviteDoc(groupId, inviteId).update({'isActive': false});
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao desativar convite'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> reactivateInvite(
    String groupId,
    String inviteId,
  ) async {
    try {
      // Verificar se não está expirado
      final inviteResult = await getInviteById(groupId, inviteId);
      final invite = inviteResult.fold(
        (failure) => throw failure,
        (inv) => inv,
      );

      if (invite == null) {
        return Left(NotFoundFailure('Convite não encontrado'));
      }

      if (invite.isExpired) {
        return Left(ValidationFailure('Não é possível reativar convite expirado'));
      }

      await _inviteDoc(groupId, inviteId).update({'isActive': true});
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao reativar convite'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  // ============================================================================
  // DELETE
  // ============================================================================

  @override
  Future<Either<Failure, void>> deleteInvite(
    String groupId,
    String inviteId,
  ) async {
    try {
      await _inviteDoc(groupId, inviteId).delete();
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao eliminar convite'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> deleteExpiredInvites(String groupId) async {
    try {
      final now = Timestamp.now();

      final snapshot = await _invitesCollection(groupId)
          .where('expiresAt', isLessThan: now)
          .get();

      // Eliminar em batch
      final batch = _firestore.batch();
      for (final doc in snapshot.docs) {
        batch.delete(doc.reference);
      }

      await batch.commit();
      return Right(snapshot.docs.length);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao eliminar convites expirados'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  // ============================================================================
  // VALIDATION
  // ============================================================================

  @override
  Future<Either<Failure, InviteValidationResult>> validateInvite(
    String code,
  ) async {
    try {
      // 1. Verificar se convite existe
      final inviteResult = await getInviteByCode(code);
      final invite = inviteResult.fold(
        (failure) => throw failure,
        (inv) => inv,
      );

      if (invite == null) {
        return Right(InviteValidationResult.invalid('Código de convite inválido'));
      }

      // 2. Verificar se está ativo
      if (!invite.isActive) {
        return Right(InviteValidationResult.invalid('Este convite foi desativado'));
      }

      // 3. Verificar se expirou
      if (invite.isExpired) {
        return Right(InviteValidationResult.invalid('Este convite expirou'));
      }

      // 4. Verificar se atingiu o máximo de usos
      if (invite.isMaxedOut) {
        return Right(InviteValidationResult.invalid('Este convite atingiu o limite de usos'));
      }

      // Convite válido
      return Right(InviteValidationResult.valid(invite));
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao validar convite'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  // ============================================================================
  // HELPERS
  // ============================================================================

  @override
  String generateInviteCode() {
    // Gerar código de 6 caracteres alfanuméricos maiúsculos
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();

    return String.fromCharCodes(
      Iterable.generate(
        6,
        (_) => chars.codeUnitAt(random.nextInt(chars.length)),
      ),
    );
  }

  @override
  String generateDeepLink(String code) {
    // TODO: Substituir 'yourapp' pelo scheme real da app
    return 'yourapp://join?code=$code';
  }
}
