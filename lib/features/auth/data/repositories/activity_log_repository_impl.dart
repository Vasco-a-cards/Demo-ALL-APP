// lib/features/auth/data/repositories/activity_log_repository_impl.dart

import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/activity_log.dart';
import '../../domain/repositories/activity_log_repository.dart';

class ActivityLogRepositoryImpl implements ActivityLogRepository {
  final FirebaseFirestore _firestore;

  ActivityLogRepositoryImpl({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  // ============================================================================
  // COLLECTION REFERENCES
  // ============================================================================

  CollectionReference _activityCollection(String groupId) {
    return _firestore.collection('groups').doc(groupId).collection('activity');
  }

  DocumentReference _activityDoc(String groupId, String activityId) {
    return _activityCollection(groupId).doc(activityId);
  }

  // ============================================================================
  // CREATE
  // ============================================================================

  @override
  Future<Either<Failure, void>> logActivity(ActivityLog log) async {
    try {
      // Usar ID do log ou gerar novo
      final docRef = log.id.isEmpty
          ? _activityCollection(log.groupId).doc()
          : _activityDoc(log.groupId, log.id);

      // Criar log com serverTimestamp
      final data = log.toJson();
      data['timestamp'] = FieldValue.serverTimestamp();

      await docRef.set(data);
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao registar atividade'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logActivitiesBatch(List<ActivityLog> logs) async {
    try {
      final batch = _firestore.batch();

      for (final log in logs) {
        final docRef = log.id.isEmpty
            ? _activityCollection(log.groupId).doc()
            : _activityDoc(log.groupId, log.id);

        final data = log.toJson();
        data['timestamp'] = FieldValue.serverTimestamp();

        batch.set(docRef, data);
      }

      await batch.commit();
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao registar atividades'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  // ============================================================================
  // READ
  // ============================================================================

  @override
  Stream<List<ActivityLog>> watchGroupActivity(
    String groupId, {
    int limit = 50,
  }) {
    return _activityCollection(groupId)
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => ActivityLog.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
    });
  }

  @override
  Future<Either<Failure, List<ActivityLog>>> getGroupActivity(
    String groupId, {
    int limit = 50,
  }) async {
    try {
      final snapshot = await _activityCollection(groupId)
          .orderBy('timestamp', descending: true)
          .limit(limit)
          .get();

      final activities = snapshot.docs
          .map((doc) => ActivityLog.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      return Right(activities);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao obter atividades'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ActivityLog>>> getActivityByType(
    String groupId,
    ActivityType type, {
    int? limit,
  }) async {
    try {
      Query query = _activityCollection(groupId)
          .where('type', isEqualTo: type.name)
          .orderBy('timestamp', descending: true);

      if (limit != null) {
        query = query.limit(limit);
      }

      final snapshot = await query.get();

      final activities = snapshot.docs
          .map((doc) => ActivityLog.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      return Right(activities);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao obter atividades por tipo'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ActivityLog>>> getActivityByUser(
    String groupId,
    String userId, {
    int? limit,
  }) async {
    try {
      Query query = _activityCollection(groupId)
          .where('performedBy', isEqualTo: userId)
          .orderBy('timestamp', descending: true);

      if (limit != null) {
        query = query.limit(limit);
      }

      final snapshot = await query.get();

      final activities = snapshot.docs
          .map((doc) => ActivityLog.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      return Right(activities);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao obter atividades por utilizador'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ActivityLog>>> getActivityByDateRange(
    String groupId,
    DateTime start,
    DateTime end,
  ) async {
    try {
      final snapshot = await _activityCollection(groupId)
          .where('timestamp', isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where('timestamp', isLessThanOrEqualTo: Timestamp.fromDate(end))
          .orderBy('timestamp', descending: true)
          .get();

      final activities = snapshot.docs
          .map((doc) => ActivityLog.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      return Right(activities);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao obter atividades por data'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ActivityLog>>> getActivityTargetingUser(
    String groupId,
    String targetUserId, {
    int? limit,
  }) async {
    try {
      Query query = _activityCollection(groupId)
          .where('targetUserId', isEqualTo: targetUserId)
          .orderBy('timestamp', descending: true);

      if (limit != null) {
        query = query.limit(limit);
      }

      final snapshot = await query.get();

      final activities = snapshot.docs
          .map((doc) => ActivityLog.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      return Right(activities);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao obter atividades do utilizador alvo'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ActivityLog?>> getLastActivityOfType(
    String groupId,
    ActivityType type,
  ) async {
    try {
      final snapshot = await _activityCollection(groupId)
          .where('type', isEqualTo: type.name)
          .orderBy('timestamp', descending: true)
          .limit(1)
          .get();

      if (snapshot.docs.isEmpty) {
        return const Right(null);
      }

      final activity = ActivityLog.fromJson(
        snapshot.docs.first.data() as Map<String, dynamic>,
      );

      return Right(activity);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao obter última atividade'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  // ============================================================================
  // PAGINATION
  // ============================================================================

  @override
  Future<Either<Failure, List<ActivityLog>>> getNextPage(
    String groupId, {
    required DateTime lastTimestamp,
    int limit = 50,
  }) async {
    try {
      final snapshot = await _activityCollection(groupId)
          .orderBy('timestamp', descending: true)
          .startAfter([Timestamp.fromDate(lastTimestamp)])
          .limit(limit)
          .get();

      final activities = snapshot.docs
          .map((doc) => ActivityLog.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      return Right(activities);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao obter próxima página'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  // ============================================================================
  // STATISTICS & ANALYTICS
  // ============================================================================

  @override
  Future<Either<Failure, Map<ActivityType, int>>> getActivityCountByType(
    String groupId, {
    DateTime? since,
  }) async {
    try {
      Query query = _activityCollection(groupId);

      if (since != null) {
        query = query.where('timestamp', isGreaterThanOrEqualTo: Timestamp.fromDate(since));
      }

      final snapshot = await query.get();

      // Agrupar por tipo e contar
      final Map<ActivityType, int> counts = {};

      for (final doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final typeStr = data['type'] as String?;

        if (typeStr != null) {
          try {
            final type = ActivityType.values.firstWhere(
              (e) => e.name == typeStr,
            );
            counts[type] = (counts[type] ?? 0) + 1;
          } catch (_) {
            // Tipo desconhecido, ignorar
          }
        }
      }

      return Right(counts);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao contar atividades por tipo'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> getUserActivityCount(
    String groupId,
    String userId, {
    DateTime? since,
  }) async {
    try {
      Query query = _activityCollection(groupId)
          .where('performedBy', isEqualTo: userId);

      if (since != null) {
        query = query.where('timestamp', isGreaterThanOrEqualTo: Timestamp.fromDate(since));
      }

      final snapshot = await query.count().get();
      return Right(snapshot.count ?? 0);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao contar atividades do utilizador'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<String>>> getMostActiveMembers(
    String groupId, {
    int limit = 10,
    DateTime? since,
  }) async {
    try {
      Query query = _activityCollection(groupId);

      if (since != null) {
        query = query.where('timestamp', isGreaterThanOrEqualTo: Timestamp.fromDate(since));
      }

      final snapshot = await query.get();

      // Contar atividades por utilizador
      final Map<String, int> userCounts = {};

      for (final doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final userId = data['performedBy'] as String?;

        if (userId != null) {
          userCounts[userId] = (userCounts[userId] ?? 0) + 1;
        }
      }

      // Ordenar por contagem descendente
      final sortedUsers = userCounts.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));

      // Retornar top N userIds
      final topUsers = sortedUsers
          .take(limit)
          .map((entry) => entry.key)
          .toList();

      return Right(topUsers);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao obter membros mais ativos'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  // ============================================================================
  // CLEANUP
  // ============================================================================

  @override
  Future<Either<Failure, int>> deleteOldActivities(
    String groupId, {
    required int daysToKeep,
  }) async {
    try {
      final cutoffDate = DateTime.now().subtract(Duration(days: daysToKeep));

      final snapshot = await _activityCollection(groupId)
          .where('timestamp', isLessThan: Timestamp.fromDate(cutoffDate))
          .get();

      // Eliminar em batch (máximo 500 por batch no Firestore)
      final batch = _firestore.batch();
      int count = 0;

      for (final doc in snapshot.docs) {
        batch.delete(doc.reference);
        count++;

        // Commit em lotes de 500
        if (count % 500 == 0) {
          await batch.commit();
        }
      }

      // Commit restantes
      if (count % 500 != 0) {
        await batch.commit();
      }

      return Right(snapshot.docs.length);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao eliminar atividades antigas'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  // ============================================================================
  // EXPORT
  // ============================================================================

  @override
  Future<Either<Failure, String>> exportToJson(
    String groupId, {
    DateTime? start,
    DateTime? end,
  }) async {
    try {
      Query query = _activityCollection(groupId).orderBy('timestamp', descending: false);

      if (start != null) {
        query = query.where('timestamp', isGreaterThanOrEqualTo: Timestamp.fromDate(start));
      }

      if (end != null) {
        query = query.where('timestamp', isLessThanOrEqualTo: Timestamp.fromDate(end));
      }

      final snapshot = await query.get();

      final activities = snapshot.docs
          .map((doc) => doc.data() as Map<String, dynamic>)
          .toList();

      // Converter para JSON string com formatação
      final jsonString = const JsonEncoder.withIndent('  ').convert({
        'groupId': groupId,
        'exportedAt': DateTime.now().toIso8601String(),
        'count': activities.length,
        'activities': activities,
      });

      return Right(jsonString);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Erro ao exportar atividades'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
