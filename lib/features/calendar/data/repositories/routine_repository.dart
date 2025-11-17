// lib/features/calendar/data/repositories/routine_repository.dart

import 'dart:async';
import 'package:app/features/calendar/data/models/routine_model.dart';
import 'package:app/features/calendar/data/datasources/remote/firebase_routine_datasource.dart';
import 'package:app/features/calendar/data/datasources/local/routine_local_datasource.dart';
import 'package:rxdart/rxdart.dart';

/// Repository with dual-source pattern for Routines
///
/// IMPORTANT: Call dispose() when repository is no longer needed to prevent memory leaks
class RoutineRepository {
  final FirebaseRoutineDatasource _remoteDataSource;
  final RoutineLocalDataSource _localDataSource;
  final List<StreamSubscription> _subscriptions = [];

  RoutineRepository({
    FirebaseRoutineDatasource? remoteDataSource,
    required RoutineLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource ?? FirebaseRoutineDatasource(),
        _localDataSource = localDataSource;

  Future<String> createRoutine(Routine routine) async {
    final routineId = await _remoteDataSource.createRoutine(routine);
    final routineWithId = routine.copyWith(id: routineId);
    await _localDataSource.saveRoutine(routineWithId);
    return routineId;
  }

  Future<void> updateRoutine(Routine routine) async {
    await _remoteDataSource.updateRoutine(routine);
    await _localDataSource.saveRoutine(routine);
  }

  Future<void> deleteRoutine(String routineId) async {
    await _remoteDataSource.deleteRoutine(routineId);
    await _localDataSource.deleteRoutine(routineId);
  }

  Stream<List<Routine>> getRoutinesByGroup(String groupId) {
    final remoteStream = _remoteDataSource.getRoutinesByGroup(groupId);
    final localStream = _localDataSource.watchRoutinesByGroup(groupId);

    final syncSubscription = remoteStream.listen((remoteRoutines) {
      for (final routine in remoteRoutines) {
        _localDataSource.saveRoutine(routine);
      }
    });
    _subscriptions.add(syncSubscription);

    return Rx.concat([
      localStream.take(1),
      remoteStream,
    ]).distinct((prev, next) {
      if (prev.length != next.length) return false;
      String hash(List<Routine> list) => list.map((r) => '${r.id}_${r.title}_${r.isActive}').join('|');
      return hash(prev) == hash(next);
    });
  }

  /// Dispose of all resources to prevent memory leaks
  void dispose() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    _subscriptions.clear();
  }

  Future<Routine?> getRoutineById(String routineId) async {
    final localRoutine = await _localDataSource.getRoutineById(routineId);
    if (localRoutine != null) return localRoutine;

    final remoteRoutine = await _remoteDataSource.getRoutineById(routineId);
    if (remoteRoutine != null) {
      await _localDataSource.saveRoutine(remoteRoutine);
    }
    return remoteRoutine;
  }
}
