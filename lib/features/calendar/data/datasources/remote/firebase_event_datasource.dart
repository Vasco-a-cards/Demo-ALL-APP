// lib/features/calendar/data/datasources/remote/firebase_event_datasource.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/models/event_model.dart';

class FirebaseEventDatasource {
  final FirebaseFirestore _firestore;
  static const String _collection = 'events';

  FirebaseEventDatasource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Create a new event
  Future<String> createEvent(Event event) async {
    try {
      final docRef = await _firestore.collection(_collection).add(
            event.toJson(),
          );
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to create event: $e');
    }
  }

  /// Update an existing event
  Future<void> updateEvent(Event event) async {
    if (event.id == null) {
      throw Exception('Cannot update event without id');
    }

    try {
      await _firestore
          .collection(_collection)
          .doc(event.id)
          .update(event.toJson());
    } catch (e) {
      throw Exception('Failed to update event: $e');
    }
  }

  /// Delete an event (soft delete by setting isActive = false)
  Future<void> deleteEvent(String eventId) async {
    try {
      await _firestore.collection(_collection).doc(eventId).update({
        'isActive': false,
      });
    } catch (e) {
      throw Exception('Failed to delete event: $e');
    }
  }

  /// Get all events for a group
  Stream<List<Event>> getEventsByGroup(String groupId) {
    return _firestore
        .collection(_collection)
        .where('groupId', isEqualTo: groupId)
        .where('isActive', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Event.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  /// Get a single event by id
  Future<Event?> getEventById(String eventId) async {
    try {
      final doc =
          await _firestore.collection(_collection).doc(eventId).get();

      if (!doc.exists) {
        return null;
      }

      return Event.fromJson({...doc.data()!, 'id': doc.id});
    } catch (e) {
      throw Exception('Failed to get event: $e');
    }
  }
}
