// lib/features/health/data/datasources/firebase_assessment_datasource.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/health/domain/entities/gds5_assessment.dart';
import 'package:app/features/health/domain/entities/adl_assessment.dart';
import 'package:app/features/health/domain/entities/mini_cog_assessment.dart';
import 'package:app/features/health/domain/entities/npiq_assessment.dart';
import 'package:app/features/health/domain/entities/health_dashboard.dart';

/// Firebase datasource for health assessments
///
/// Handles all Firestore operations for clinical assessments and health dashboard
class FirebaseAssessmentDatasource {
  final FirebaseFirestore _firestore;

  FirebaseAssessmentDatasource({
    FirebaseFirestore? firestore,
  }) : _firestore = firestore ?? FirebaseFirestore.instance;

  // Collection names
  static const String _gds5Collection = 'assessments_gds5';
  static const String _adlCollection = 'assessments_adl';
  static const String _miniCogCollection = 'assessments_minicog';
  static const String _npiqCollection = 'assessments_npiq';
  static const String _dashboardCollection = 'health_dashboards';

  // ==================== GDS-5 Assessment ====================

  /// Save GDS-5 assessment
  Future<void> saveGds5(Gds5Assessment assessment) async {
    final docRef = assessment.id != null
        ? _firestore.collection(_gds5Collection).doc(assessment.id)
        : _firestore.collection(_gds5Collection).doc();

    final data = assessment.copyWith(id: docRef.id).toJson();
    await docRef.set(data, SetOptions(merge: true));
  }

  /// Get GDS-5 assessment by ID
  Future<Gds5Assessment?> getGds5ById(String id) async {
    final doc = await _firestore.collection(_gds5Collection).doc(id).get();
    if (!doc.exists || doc.data() == null) return null;
    return Gds5Assessment.fromJson(doc.data()!);
  }

  /// Stream GDS-5 history for a user
  Stream<List<Gds5Assessment>> getGds5History(String userId) {
    return _firestore
        .collection(_gds5Collection)
        .where('userId', isEqualTo: userId)
        .orderBy('assessmentDate', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Gds5Assessment.fromJson(doc.data()))
            .toList());
  }

  /// Get latest GDS-5 assessment
  Future<Gds5Assessment?> getLatestGds5(String userId) async {
    final querySnapshot = await _firestore
        .collection(_gds5Collection)
        .where('userId', isEqualTo: userId)
        .orderBy('assessmentDate', descending: true)
        .limit(1)
        .get();

    if (querySnapshot.docs.isEmpty) return null;
    return Gds5Assessment.fromJson(querySnapshot.docs.first.data());
  }

  // ==================== ADL/IADL Assessment ====================

  /// Save ADL assessment
  Future<void> saveAdl(AdlAssessment assessment) async {
    final docRef = assessment.id != null
        ? _firestore.collection(_adlCollection).doc(assessment.id)
        : _firestore.collection(_adlCollection).doc();

    final data = assessment.copyWith(id: docRef.id).toJson();
    await docRef.set(data, SetOptions(merge: true));
  }

  /// Get ADL assessment by ID
  Future<AdlAssessment?> getAdlById(String id) async {
    final doc = await _firestore.collection(_adlCollection).doc(id).get();
    if (!doc.exists || doc.data() == null) return null;
    return AdlAssessment.fromJson(doc.data()!);
  }

  /// Stream ADL history for a user (filtered by type)
  Stream<List<AdlAssessment>> getAdlHistory(String userId, AdlType type) {
    return _firestore
        .collection(_adlCollection)
        .where('userId', isEqualTo: userId)
        .where('type', isEqualTo: type.name.toUpperCase())
        .orderBy('assessmentDate', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => AdlAssessment.fromJson(doc.data()))
            .toList());
  }

  /// Get latest ADL assessment by type
  Future<AdlAssessment?> getLatestAdl(String userId, AdlType type) async {
    final querySnapshot = await _firestore
        .collection(_adlCollection)
        .where('userId', isEqualTo: userId)
        .where('type', isEqualTo: type.name.toUpperCase())
        .orderBy('assessmentDate', descending: true)
        .limit(1)
        .get();

    if (querySnapshot.docs.isEmpty) return null;
    return AdlAssessment.fromJson(querySnapshot.docs.first.data());
  }

  // ==================== Mini-Cog Assessment ====================

  /// Save Mini-Cog assessment
  Future<void> saveMiniCog(MiniCogAssessment assessment) async {
    final docRef = assessment.id != null
        ? _firestore.collection(_miniCogCollection).doc(assessment.id)
        : _firestore.collection(_miniCogCollection).doc();

    final data = assessment.copyWith(id: docRef.id).toJson();
    await docRef.set(data, SetOptions(merge: true));
  }

  /// Get Mini-Cog assessment by ID
  Future<MiniCogAssessment?> getMiniCogById(String id) async {
    final doc = await _firestore.collection(_miniCogCollection).doc(id).get();
    if (!doc.exists || doc.data() == null) return null;
    return MiniCogAssessment.fromJson(doc.data()!);
  }

  /// Stream Mini-Cog history for a user
  Stream<List<MiniCogAssessment>> getMiniCogHistory(String userId) {
    return _firestore
        .collection(_miniCogCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('assessmentDate', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => MiniCogAssessment.fromJson(doc.data()))
            .toList());
  }

  /// Get latest Mini-Cog assessment
  Future<MiniCogAssessment?> getLatestMiniCog(String userId) async {
    final querySnapshot = await _firestore
        .collection(_miniCogCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('assessmentDate', descending: true)
        .limit(1)
        .get();

    if (querySnapshot.docs.isEmpty) return null;
    return MiniCogAssessment.fromJson(querySnapshot.docs.first.data());
  }

  // ==================== NPI-Q Assessment ====================

  /// Save NPI-Q assessment
  Future<void> saveNpiq(NpiqAssessment assessment) async {
    final docRef = assessment.id != null
        ? _firestore.collection(_npiqCollection).doc(assessment.id)
        : _firestore.collection(_npiqCollection).doc();

    final data = assessment.copyWith(id: docRef.id).toJson();
    await docRef.set(data, SetOptions(merge: true));
  }

  /// Get NPI-Q assessment by ID
  Future<NpiqAssessment?> getNpiqById(String id) async {
    final doc = await _firestore.collection(_npiqCollection).doc(id).get();
    if (!doc.exists || doc.data() == null) return null;
    return NpiqAssessment.fromJson(doc.data()!);
  }

  /// Stream NPI-Q history for a user
  Stream<List<NpiqAssessment>> getNpiqHistory(String userId) {
    return _firestore
        .collection(_npiqCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('assessmentDate', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => NpiqAssessment.fromJson(doc.data()))
            .toList());
  }

  /// Get latest NPI-Q assessment
  Future<NpiqAssessment?> getLatestNpiq(String userId) async {
    final querySnapshot = await _firestore
        .collection(_npiqCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('assessmentDate', descending: true)
        .limit(1)
        .get();

    if (querySnapshot.docs.isEmpty) return null;
    return NpiqAssessment.fromJson(querySnapshot.docs.first.data());
  }

  // ==================== Health Dashboard ====================

  /// Stream health dashboard for a patient
  Stream<HealthDashboard?> getHealthDashboard(String patientId) {
    return _firestore
        .collection(_dashboardCollection)
        .doc(patientId)
        .snapshots()
        .map((doc) {
      if (!doc.exists || doc.data() == null) return null;
      return HealthDashboard.fromJson(doc.data()!);
    });
  }

  /// Save/update health dashboard
  Future<void> saveHealthDashboard(HealthDashboard dashboard) async {
    final docRef = _firestore.collection(_dashboardCollection).doc(dashboard.patientId);
    final data = dashboard.copyWith(
      id: dashboard.patientId,
      lastUpdated: DateTime.now(),
    ).toJson();
    await docRef.set(data, SetOptions(merge: true));
  }

  /// Calculate and refresh health dashboard
  Future<void> refreshHealthDashboard(String patientId, String groupId) async {
    // Fetch latest scores for all assessments
    final latestGds5 = await getLatestGds5(patientId);
    final latestAdl = await getLatestAdl(patientId, AdlType.adl);
    final latestIadl = await getLatestAdl(patientId, AdlType.iadl);
    final latestMiniCog = await getLatestMiniCog(patientId);
    final latestNpiq = await getLatestNpiq(patientId);

    // Count total assessments
    final now = DateTime.now();
    final monthStart = DateTime(now.year, now.month, 1);

    final gds5Count = await _countAssessments(_gds5Collection, patientId, monthStart);
    final adlCount = await _countAssessments(_adlCollection, patientId, monthStart);
    final miniCogCount = await _countAssessments(_miniCogCollection, patientId, monthStart);
    final npiqCount = await _countAssessments(_npiqCollection, patientId, monthStart);

    final assessmentsThisMonth = gds5Count + adlCount + miniCogCount + npiqCount;

    // Create dashboard
    final dashboard = HealthDashboard(
      id: patientId,
      patientId: patientId,
      groupId: groupId,
      latestGds5: latestGds5 != null
          ? ScoreSnapshot(
              score: latestGds5.totalScore,
              date: latestGds5.assessmentDate,
            )
          : null,
      latestAdl: latestAdl != null
          ? ScoreSnapshot(
              score: latestAdl.totalScore,
              date: latestAdl.assessmentDate,
            )
          : null,
      latestIadl: latestIadl != null
          ? ScoreSnapshot(
              score: latestIadl.totalScore,
              date: latestIadl.assessmentDate,
            )
          : null,
      latestMiniCog: latestMiniCog != null
          ? ScoreSnapshot(
              score: latestMiniCog.totalScore,
              date: latestMiniCog.assessmentDate,
            )
          : null,
      latestNpiq: latestNpiq != null
          ? ScoreSnapshot(
              score: latestNpiq.severityTotal,
              date: latestNpiq.assessmentDate,
            )
          : null,
      medicationAdherence: null, // TODO: Calculate from medication repository
      routineCompletion: null, // TODO: Calculate from routine repository
      lastUpdated: DateTime.now(),
      totalAssessments: 0, // TODO: Calculate total count
      assessmentsThisMonth: assessmentsThisMonth,
    );

    await saveHealthDashboard(dashboard);
  }

  /// Helper to count assessments in a date range
  Future<int> _countAssessments(
    String collection,
    String userId,
    DateTime startDate,
  ) async {
    final snapshot = await _firestore
        .collection(collection)
        .where('userId', isEqualTo: userId)
        .where('assessmentDate', isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
        .get();
    return snapshot.docs.length;
  }

  // ==================== Batch Operations ====================

  /// Get all latest assessments for quick overview
  Future<Map<String, dynamic>> getLatestAssessmentsSummary(String userId) async {
    final results = await Future.wait([
      getLatestGds5(userId),
      getLatestAdl(userId, AdlType.adl),
      getLatestAdl(userId, AdlType.iadl),
      getLatestMiniCog(userId),
      getLatestNpiq(userId),
    ]);

    return {
      'gds5': results[0],
      'adl': results[1],
      'iadl': results[2],
      'miniCog': results[3],
      'npiq': results[4],
    };
  }

  /// Delete assessment by ID and type
  Future<void> deleteAssessment(String id, String assessmentType) async {
    String collection;
    switch (assessmentType.toLowerCase()) {
      case 'gds5':
        collection = _gds5Collection;
        break;
      case 'adl':
      case 'iadl':
        collection = _adlCollection;
        break;
      case 'minicog':
        collection = _miniCogCollection;
        break;
      case 'npiq':
        collection = _npiqCollection;
        break;
      default:
        throw ArgumentError('Unknown assessment type: $assessmentType');
    }

    await _firestore.collection(collection).doc(id).delete();
  }
}
