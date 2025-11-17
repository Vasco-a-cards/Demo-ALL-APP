// lib/features/calendar/presentation/providers/medication_detail_providers.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:app/features/calendar/data/models/medication_model.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'package:app/features/calendar/data/providers/repository_providers.dart';

part 'medication_detail_providers.g.dart';

/// Provider to fetch a single medication by ID
@riverpod
Future<Medication?> medicationById(MedicationByIdRef ref, String medicationId) async {
  final repo = ref.watch(medicationRepositoryProvider);
  return await repo.getMedicationById(medicationId);
}

/// Provider to fetch recent occurrences for a medication
@riverpod
Stream<List<MedicationOccurrence>> recentOccurrences(
  RecentOccurrencesRef ref,
  String medicationId,
) {
  final repo = ref.watch(occurrenceRepositoryProvider);
  // TODO: Implement getOccurrencesByMedication in repository
  // For now, return empty stream
  return Stream.value([]);
}
