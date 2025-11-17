// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_dashboard.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ScoreSnapshotImpl _$$ScoreSnapshotImplFromJson(Map<String, dynamic> json) =>
    _$ScoreSnapshotImpl(
      score: (json['score'] as num).toInt(),
      date: const TimestampConverter().fromJson(json['date'] as Timestamp),
    );

Map<String, dynamic> _$$ScoreSnapshotImplToJson(_$ScoreSnapshotImpl instance) =>
    <String, dynamic>{
      'score': instance.score,
      'date': const TimestampConverter().toJson(instance.date),
    };

_$AdherenceMetricsImpl _$$AdherenceMetricsImplFromJson(
        Map<String, dynamic> json) =>
    _$AdherenceMetricsImpl(
      last7Days: (json['last7Days'] as num?)?.toDouble() ?? 0.0,
      last30Days: (json['last30Days'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$AdherenceMetricsImplToJson(
        _$AdherenceMetricsImpl instance) =>
    <String, dynamic>{
      'last7Days': instance.last7Days,
      'last30Days': instance.last30Days,
    };

_$HealthDashboardImpl _$$HealthDashboardImplFromJson(
        Map<String, dynamic> json) =>
    _$HealthDashboardImpl(
      id: json['id'] as String?,
      patientId: json['patientId'] as String,
      groupId: json['groupId'] as String,
      latestAdl: json['latestAdl'] == null
          ? null
          : ScoreSnapshot.fromJson(json['latestAdl'] as Map<String, dynamic>),
      latestIadl: json['latestIadl'] == null
          ? null
          : ScoreSnapshot.fromJson(json['latestIadl'] as Map<String, dynamic>),
      latestMiniCog: json['latestMiniCog'] == null
          ? null
          : ScoreSnapshot.fromJson(
              json['latestMiniCog'] as Map<String, dynamic>),
      latestGds5: json['latestGds5'] == null
          ? null
          : ScoreSnapshot.fromJson(json['latestGds5'] as Map<String, dynamic>),
      latestNpiq: json['latestNpiq'] == null
          ? null
          : ScoreSnapshot.fromJson(json['latestNpiq'] as Map<String, dynamic>),
      medicationAdherence: json['medicationAdherence'] == null
          ? null
          : AdherenceMetrics.fromJson(
              json['medicationAdherence'] as Map<String, dynamic>),
      routineCompletion: json['routineCompletion'] == null
          ? null
          : AdherenceMetrics.fromJson(
              json['routineCompletion'] as Map<String, dynamic>),
      lastUpdated: _$JsonConverterFromJson<Timestamp, DateTime>(
          json['lastUpdated'], const TimestampConverter().fromJson),
      totalAssessments: (json['totalAssessments'] as num?)?.toInt() ?? 0,
      assessmentsThisMonth:
          (json['assessmentsThisMonth'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$HealthDashboardImplToJson(
        _$HealthDashboardImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'patientId': instance.patientId,
      'groupId': instance.groupId,
      'latestAdl': instance.latestAdl?.toJson(),
      'latestIadl': instance.latestIadl?.toJson(),
      'latestMiniCog': instance.latestMiniCog?.toJson(),
      'latestGds5': instance.latestGds5?.toJson(),
      'latestNpiq': instance.latestNpiq?.toJson(),
      'medicationAdherence': instance.medicationAdherence?.toJson(),
      'routineCompletion': instance.routineCompletion?.toJson(),
      'lastUpdated': _$JsonConverterToJson<Timestamp, DateTime>(
          instance.lastUpdated, const TimestampConverter().toJson),
      'totalAssessments': instance.totalAssessments,
      'assessmentsThisMonth': instance.assessmentsThisMonth,
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) =>
    json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) =>
    value == null ? null : toJson(value);
