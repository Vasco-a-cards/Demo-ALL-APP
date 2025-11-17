// lib/features/calendar/presentation/providers/occurrence_detail_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'package:app/features/calendar/data/providers/repository_providers.dart';

part 'occurrence_detail_provider.g.dart';

/// Provides a real-time stream of a medication occurrence
///
/// This uses Firestore's snapshots() for efficient real-time updates
/// instead of polling, which reduces network usage and improves responsiveness
@riverpod
Stream<MedicationOccurrence?> occurrenceDetail(
  Ref ref,
  String occurrenceId,
) {
  final repo = ref.watch(occurrenceRepositoryProvider);

  // Use real-time Firestore stream instead of polling
  // This automatically updates when the document changes
  return repo.streamOccurrenceById(occurrenceId);
}
