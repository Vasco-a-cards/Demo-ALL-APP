// lib/features/calendar/presentation/providers/event_detail_providers.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:app/features/calendar/data/models/event_model.dart';
import 'package:app/features/calendar/data/providers/repository_providers.dart';

part 'event_detail_providers.g.dart';

/// Provider for fetching event by ID
@riverpod
Future<Event?> eventById(EventByIdRef ref, String eventId) async {
  final repository = ref.watch(eventRepositoryProvider);
  return await repository.getEventById(eventId);
}
