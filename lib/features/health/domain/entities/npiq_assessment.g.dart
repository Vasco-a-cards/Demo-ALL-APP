// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'npiq_assessment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NpiqDomainImpl _$$NpiqDomainImplFromJson(Map<String, dynamic> json) =>
    _$NpiqDomainImpl(
      name: json['name'] as String,
      isPresent: json['isPresent'] as bool,
      severity: (json['severity'] as num?)?.toInt() ?? 0,
      distress: (json['distress'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$NpiqDomainImplToJson(_$NpiqDomainImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'isPresent': instance.isPresent,
      'severity': instance.severity,
      'distress': instance.distress,
    };

_$NpiqAssessmentImpl _$$NpiqAssessmentImplFromJson(Map<String, dynamic> json) =>
    _$NpiqAssessmentImpl(
      id: json['id'] as String?,
      userId: json['userId'] as String,
      groupId: json['groupId'] as String,
      assessmentDate: const TimestampConverter()
          .fromJson(json['assessmentDate'] as Timestamp),
      domains: (json['domains'] as List<dynamic>)
          .map((e) => NpiqDomain.fromJson(e as Map<String, dynamic>))
          .toList(),
      severityTotal: (json['severityTotal'] as num).toInt(),
      distressTotal: (json['distressTotal'] as num).toInt(),
      completedAt: _$JsonConverterFromJson<Timestamp, DateTime>(
          json['completedAt'], const TimestampConverter().fromJson),
      recordedBy: json['recordedBy'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$NpiqAssessmentImplToJson(
        _$NpiqAssessmentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'groupId': instance.groupId,
      'assessmentDate':
          const TimestampConverter().toJson(instance.assessmentDate),
      'domains': instance.domains.map((e) => e.toJson()).toList(),
      'severityTotal': instance.severityTotal,
      'distressTotal': instance.distressTotal,
      'completedAt': _$JsonConverterToJson<Timestamp, DateTime>(
          instance.completedAt, const TimestampConverter().toJson),
      'recordedBy': instance.recordedBy,
      'notes': instance.notes,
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
