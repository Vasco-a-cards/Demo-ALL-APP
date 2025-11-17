// lib/features/calendar/data/datasources/local/event_local_datasource.dart

import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/datasources/local/calendar_database.dart';
import 'package:app/features/calendar/data/models/event_model.dart';
import 'package:app/features/calendar/data/models/event_occurrence_model.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'exceptions.dart';

/// Local data source for events using Drift
class EventLocalDataSource {
  final CalendarDatabase _db;

  EventLocalDataSource(this._db);

  // ============================================================================
  // EVENT METHODS
  // ============================================================================

  /// Get all events for a group
  Future<List<Event>> getEventsByGroup(String groupId) async {
    final localEvents = await _db.getEventsByGroup(groupId);
    return localEvents.map(_eventFromLocal).toList();
  }

  /// Get event by ID
  Future<Event?> getEventById(String id) async {
    final localEvent = await _db.getEventById(id);
    return localEvent != null ? _eventFromLocal(localEvent) : null;
  }

  /// Save or update event
  Future<void> saveEvent(Event event) async {
    final localData = _eventToLocal(event);
    await _db.upsertEvent(localData);
  }

  /// Delete event (soft delete)
  Future<void> deleteEvent(String id) async {
    await _db.deleteEvent(id);
  }

  /// Watch events for a group (real-time stream)
  Stream<List<Event>> watchEventsByGroup(String groupId) {
    return _db.watchEventsByGroup(groupId).map(
          (localEvents) => localEvents.map(_eventFromLocal).toList(),
        );
  }

  // ============================================================================
  // EVENT OCCURRENCE METHODS
  // ============================================================================

  /// Get event occurrences for a group and date
  Future<List<EventOccurrence>> getEventOccurrencesByGroupAndDate({
    required String groupId,
    required DateTime date,
  }) async {
    final localOccurrences = await _db.getEventOccurrencesByGroupAndDate(
      groupId: groupId,
      date: date,
    );
    return localOccurrences.map(_eventOccurrenceFromLocal).toList();
  }

  /// Get event occurrence by ID
  Future<EventOccurrence?> getEventOccurrenceById(String id) async {
    final localOccurrence = await _db.getEventOccurrenceById(id);
    return localOccurrence != null
        ? _eventOccurrenceFromLocal(localOccurrence)
        : null;
  }

  /// Save or update event occurrence
  Future<void> saveEventOccurrence(EventOccurrence occurrence) async {
    final localData = _eventOccurrenceToLocal(occurrence);
    await _db.upsertEventOccurrence(localData);
  }

  /// Batch save event occurrences
  Future<void> batchSaveEventOccurrences(
    List<EventOccurrence> occurrences,
  ) async {
    final localOccurrences = occurrences.map(_eventOccurrenceToLocal).toList();
    await _db.batchUpsertEventOccurrences(localOccurrences);
  }

  /// Watch event occurrences for a group and date (real-time stream)
  Stream<List<EventOccurrence>> watchEventOccurrencesByGroupAndDate({
    required String groupId,
    required DateTime date,
  }) {
    return _db
        .watchEventOccurrencesByGroupAndDate(
      groupId: groupId,
      date: date,
    )
        .map(
          (localOccs) => localOccs.map(_eventOccurrenceFromLocal).toList(),
        );
  }

  // ============================================================================
  // CONVERTERS: Event
  // ============================================================================

  /// Convert local event data to domain model
  Event _eventFromLocal(LocalEventData local) {
    try {
      return Event(
        id: local.id,
        title: local.title,
        category: _eventCategoryFromString(local.category),
        groupId: local.groupId,
        frequency: _safeParseEventFrequency(local.frequencyJson, local.id),
        isActive: local.isActive,
        createdAt: Timestamp.fromDate(local.createdAt),
        timeZone: local.timeZone,
        occurrencesGeneratedUntil: local.occurrencesGeneratedUntil != null
            ? Timestamp.fromDate(local.occurrencesGeneratedUntil!)
            : null,
        description: local.description,
        location: local.location,
        participants: _safeParseParticipants(local.participantsJson, local.id),
        reminderMinutesBefore: local.reminderMinutesBefore,
        useAlarm: local.useAlarm,
        createdBy: local.createdBy,
      );
    } catch (e, stackTrace) {
      throw LocalDataCorruptionException(
        'Failed to parse event from local data',
        entityId: local.id,
        entityType: 'Event',
        originalError: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Convert domain event model to local data
  LocalEventData _eventToLocal(Event event) {
    return LocalEventData(
      id: event.id ?? '',
      title: event.title,
      category: event.category.name,
      groupId: event.groupId,
      frequencyJson: jsonEncode(event.frequency.toJson()),
      isActive: event.isActive,
      createdAt: event.createdAt.toDate(),
      timeZone: event.timeZone,
      occurrencesGeneratedUntil: event.occurrencesGeneratedUntil?.toDate(),
      description: event.description,
      location: event.location,
      participantsJson: jsonEncode(event.participants),
      reminderMinutesBefore: event.reminderMinutesBefore,
      useAlarm: event.useAlarm,
      createdBy: event.createdBy,
      lastSyncedAt: DateTime.now(),
      isDirty: false,
      syncStatus: 'synced',
    );
  }

  // ============================================================================
  // CONVERTERS: EventOccurrence
  // ============================================================================

  /// Convert local event occurrence data to domain model
  EventOccurrence _eventOccurrenceFromLocal(LocalEventOccurrenceData local) {
    try {
      return EventOccurrence(
        occurrenceId: local.id,
        eventId: local.eventId,
        groupId: local.groupId,
        eventTitle: local.eventTitle,
        eventCategory: _eventCategoryFromString(local.eventCategory),
        scheduledTime: Timestamp.fromDate(local.scheduledTime),
        isAllDay: local.isAllDay,
        status: _occurrenceStatusFromString(local.status),
        description: local.description,
        location: local.location,
        participants: _safeParseParticipants(local.participantsJson, local.id),
        confirmations: _safeParseConfirmations(local.confirmationsJson, local.id),
        cancellation: _safeParseCancellation(local.cancellationJson, local.id),
        reschedule: _safeParseEventReschedule(local.rescheduleJson, local.id),
        confirmedAt: local.confirmedAt != null
            ? Timestamp.fromDate(local.confirmedAt!)
            : null,
        completedAt: local.completedAt != null
            ? Timestamp.fromDate(local.completedAt!)
            : null,
      );
    } catch (e, stackTrace) {
      throw LocalDataCorruptionException(
        'Failed to parse event occurrence from local data',
        entityId: local.id,
        entityType: 'EventOccurrence',
        originalError: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Convert domain event occurrence model to local data
  LocalEventOccurrenceData _eventOccurrenceToLocal(EventOccurrence occurrence) {
    return LocalEventOccurrenceData(
      id: occurrence.occurrenceId,
      eventId: occurrence.eventId,
      groupId: occurrence.groupId,
      eventTitle: occurrence.eventTitle,
      eventCategory: occurrence.eventCategory.name,
      scheduledTime: occurrence.scheduledTime.toDate(),
      isAllDay: occurrence.isAllDay,
      status: occurrence.status.name,
      description: occurrence.description,
      location: occurrence.location,
      participantsJson: jsonEncode(occurrence.participants),
      confirmationsJson: jsonEncode(
        occurrence.confirmations.map((c) => c.toJson()).toList(),
      ),
      cancellationJson: occurrence.cancellation != null
          ? jsonEncode(occurrence.cancellation!.toJson())
          : null,
      rescheduleJson: occurrence.reschedule != null
          ? jsonEncode(occurrence.reschedule!.toJson())
          : null,
      confirmedAt: occurrence.confirmedAt?.toDate(),
      completedAt: occurrence.completedAt?.toDate(),
      lastSyncedAt: DateTime.now(),
      isDirty: false,
      syncStatus: 'synced',
    );
  }

  // ============================================================================
  // HELPER METHODS WITH ERROR HANDLING
  // ============================================================================

  /// Safely parse event frequency JSON with fallback to default
  EventFrequency _safeParseEventFrequency(String frequencyJson, String eventId) {
    try {
      final decoded = jsonDecode(frequencyJson);
      return EventFrequency.fromJson(decoded);
    } catch (e) {
      print('⚠️ Invalid frequency JSON for event $eventId: $e');
      print('   Using default frequency (all day single day)');
      return EventFrequency.allDay(startDate: DateTime.now());
    }
  }

  /// Safely parse participants JSON with fallback to empty list
  List<String> _safeParseParticipants(String participantsJson, String entityId) {
    try {
      final List<dynamic> list = jsonDecode(participantsJson);
      return list.cast<String>();
    } catch (e) {
      print('⚠️ Invalid participants JSON for $entityId: $e');
      print('   Using empty participants list');
      return [];
    }
  }

  /// Safely parse confirmations JSON with fallback to empty list
  List<OccurrenceConfirmation> _safeParseConfirmations(
    String confirmationsJson,
    String occurrenceId,
  ) {
    try {
      final List<dynamic> list = jsonDecode(confirmationsJson);
      return list
          .map((item) => OccurrenceConfirmation.fromJson(item))
          .toList();
    } catch (e) {
      print('⚠️ Invalid confirmations JSON for occurrence $occurrenceId: $e');
      print('   Using empty confirmations list');
      return [];
    }
  }

  /// Safely parse cancellation JSON with fallback to null
  OccurrenceCancellation? _safeParseCancellation(
    String? cancellationJson,
    String occurrenceId,
  ) {
    if (cancellationJson == null) return null;

    try {
      final decoded = jsonDecode(cancellationJson);
      return OccurrenceCancellation.fromJson(decoded);
    } catch (e) {
      print('⚠️ Invalid cancellation JSON for occurrence $occurrenceId: $e');
      print('   Ignoring cancellation data');
      return null;
    }
  }

  /// Safely parse event reschedule JSON with fallback to null
  EventOccurrenceReschedule? _safeParseEventReschedule(
    String? rescheduleJson,
    String occurrenceId,
  ) {
    if (rescheduleJson == null) return null;

    try {
      final decoded = jsonDecode(rescheduleJson);
      return EventOccurrenceReschedule.fromJson(decoded);
    } catch (e) {
      print('⚠️ Invalid reschedule JSON for occurrence $occurrenceId: $e');
      print('   Ignoring reschedule data');
      return null;
    }
  }

  EventCategory _eventCategoryFromString(String value) {
    return EventCategory.values.firstWhere(
      (e) => e.name == value,
      orElse: () => EventCategory.medicalCare,
    );
  }

  OccurrenceStatus _occurrenceStatusFromString(String value) {
    return OccurrenceStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => OccurrenceStatus.scheduled,
    );
  }
}
