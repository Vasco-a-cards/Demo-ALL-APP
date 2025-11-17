// lib/features/calendar/presentation/providers/routine_detail_providers.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:app/features/calendar/data/models/routine_model.dart';
import 'package:app/features/calendar/data/providers/repository_providers.dart';

part 'routine_detail_providers.g.dart';

/// Provider for fetching routine by ID
@riverpod
Future<Routine?> routineById(RoutineByIdRef ref, String routineId) async {
  final repository = ref.watch(routineRepositoryProvider);
  return await repository.getRoutineById(routineId);
}
