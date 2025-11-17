// lib/features/calendar/data/repositories/event_repository.dart

import 'dart:async';
import 'package:app/features/calendar/data/models/event_model.dart';
import 'package:app/features/calendar/data/datasources/remote/firebase_event_datasource.dart';
import 'package:app/features/calendar/data/datasources/local/event_local_datasource.dart';
import 'package:rxdart/rxdart.dart';

/// Repository with dual-source pattern for Events
///
/// IMPORTANT: Call dispose() when repository is no longer needed to prevent memory leaks
class EventRepository {
  final FirebaseEventDatasource _remoteDataSource;
  final EventLocalDataSource _localDataSource;
  final List<StreamSubscription> _subscriptions = [];

  EventRepository({
    FirebaseEventDatasource? remoteDataSource,
    required EventLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource ?? FirebaseEventDatasource(),
        _localDataSource = localDataSource;

  /// Create a new event
  Future<String> createEvent(Event event) async {
    final eventId = await _remoteDataSource.createEvent(event);
    final eventWithId = event.copyWith(id: eventId);
    await _localDataSource.saveEvent(eventWithId);
    return eventId;
  }

  /// Update an existing event
  Future<void> updateEvent(Event event) async {
    await _remoteDataSource.updateEvent(event);
    await _localDataSource.saveEvent(event);
  }

  /// Delete an event (soft delete)
  Future<void> deleteEvent(String eventId) async {
    await _remoteDataSource.deleteEvent(eventId);
    await _localDataSource.deleteEvent(eventId);
  }

  /// Get all active events for a group with offline-first support
  Stream<List<Event>> getEventsByGroup(String groupId) {
    final remoteStream = _remoteDataSource.getEventsByGroup(groupId);
    final localStream = _localDataSource.watchEventsByGroup(groupId);

    // Sync remote to local (store subscription for cleanup)
    final syncSubscription = remoteStream.listen((remoteEvents) {
      for (final event in remoteEvents) {
        _localDataSource.saveEvent(event);
      }
    });
    _subscriptions.add(syncSubscription);

    // Emit local first, then remote
    return Rx.concat([
      localStream.take(1),
      remoteStream,
    ]).distinct((prev, next) {
      if (prev.length != next.length) return false;
      String hash(List<Event> list) => list.map((e) => '${e.id}_${e.title}').join('|');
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

  /// Get a single event by id
  Future<Event?> getEventById(String eventId) async {
    final localEvent = await _localDataSource.getEventById(eventId);
    if (localEvent != null) return localEvent;

    final remoteEvent = await _remoteDataSource.getEventById(eventId);
    if (remoteEvent != null) {
      await _localDataSource.saveEvent(remoteEvent);
    }
    return remoteEvent;
  }
}
