// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gds5_assessment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$Gds5AssessmentImpl _$$Gds5AssessmentImplFromJson(Map<String, dynamic> json) =>
    _$Gds5AssessmentImpl(
      id: json['id'] as String?,
      userId: json['userId'] as String,
      groupId: json['groupId'] as String,
      assessmentDate: const TimestampConverter()
          .fromJson(json['assessmentDate'] as Timestamp),
      answers: Map<String, bool>.from(json['answers'] as Map),
      totalScore: (json['totalScore'] as num).toInt(),
      completedAt: _$JsonConverterFromJson<Timestamp, DateTime>(
          json['completedAt'], const TimestampConverter().fromJson),
      recordedBy: json['recordedBy'] as String?,
    );

Map<String, dynamic> _$$Gds5AssessmentImplToJson(
        _$Gds5AssessmentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'groupId': instance.groupId,
      'assessmentDate':
          const TimestampConverter().toJson(instance.assessmentDate),
      'answers': instance.answers,
      'totalScore': instance.totalScore,
      'completedAt': _$JsonConverterToJson<Timestamp, DateTime>(
          instance.completedAt, const TimestampConverter().toJson),
      'recordedBy': instance.recordedBy,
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
