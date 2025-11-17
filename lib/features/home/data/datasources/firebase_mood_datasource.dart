// lib/features/home/data/datasources/firebase_mood_datasource.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/home/data/models/daily_mood_model.dart';

class FirebaseMoodDatasource {
  final FirebaseFirestore _firestore;
  static const String _collection = 'dailyMoods';

  FirebaseMoodDatasource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Save or update mood (and optional sleep data) for a specific date
  Future<void> saveMood(DailyMood mood) async {
    try {
      final docId = _generateDocId(mood.userId, mood.date.toDate());
      final data = mood.toJson();
      data['updatedAt'] = FieldValue.serverTimestamp();

      await _firestore.collection(_collection).doc(docId).set(
            data,
            SetOptions(merge: true),
          );
    } catch (e) {
      throw Exception('Failed to save mood: $e');
    }
  }

  /// Save or update complete mood and sleep entry (alias for clarity)
  Future<void> saveMoodSleep(DailyMood moodSleep) async {
    return saveMood(moodSleep);
  }

  /// Get mood for a specific user and date
  Future<DailyMood?> getMoodForDate(String userId, DateTime date) async {
    try {
      final docId = _generateDocId(userId, date);
      final doc = await _firestore.collection(_collection).doc(docId).get();

      if (!doc.exists) {
        return null;
      }

      return DailyMood.fromJson({...doc.data()!, 'id': doc.id});
    } catch (e) {
      throw Exception('Failed to get mood: $e');
    }
  }

  /// Stream mood for a specific user and date
  Stream<DailyMood?> streamMoodForDate(String userId, DateTime date) {
    final docId = _generateDocId(userId, date);
    return _firestore.collection(_collection).doc(docId).snapshots().map(
      (doc) {
        if (!doc.exists) return null;
        return DailyMood.fromJson({...doc.data()!, 'id': doc.id});
      },
    );
  }

  /// Get moods for a user within a date range
  Stream<List<DailyMood>> streamMoodsForRange(
    String userId,
    DateTime startDate,
    DateTime endDate,
  ) {
    final start = DateTime(startDate.year, startDate.month, startDate.day);
    final end = DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59);

    return _firestore
        .collection(_collection)
        .where('userId', isEqualTo: userId)
        .where('date',
            isGreaterThanOrEqualTo: Timestamp.fromDate(start))
        .where('date', isLessThanOrEqualTo: Timestamp.fromDate(end))
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => DailyMood.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  /// Generate consistent document ID from userId and date
  String _generateDocId(String userId, DateTime date) {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    final dateStr = '${normalizedDate.year}${normalizedDate.month.toString().padLeft(2, '0')}${normalizedDate.day.toString().padLeft(2, '0')}';
    return '${userId}_$dateStr';
  }
}
