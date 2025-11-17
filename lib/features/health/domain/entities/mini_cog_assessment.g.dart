// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mini_cog_assessment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MiniCogAssessmentImpl _$$MiniCogAssessmentImplFromJson(
        Map<String, dynamic> json) =>
    _$MiniCogAssessmentImpl(
      id: json['id'] as String?,
      userId: json['userId'] as String,
      groupId: json['groupId'] as String,
      assessmentDate: const TimestampConverter()
          .fromJson(json['assessmentDate'] as Timestamp),
      recallScore: (json['recallScore'] as num).toInt(),
      clockScore: (json['clockScore'] as num?)?.toInt(),
      clockDrawingUrl: json['clockDrawingUrl'] as String?,
      totalScore: (json['totalScore'] as num).toInt(),
      completedAt: _$JsonConverterFromJson<Timestamp, DateTime>(
          json['completedAt'], const TimestampConverter().fromJson),
      recordedBy: json['recordedBy'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$MiniCogAssessmentImplToJson(
        _$MiniCogAssessmentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'groupId': instance.groupId,
      'assessmentDate':
          const TimestampConverter().toJson(instance.assessmentDate),
      'recallScore': instance.recallScore,
      'clockScore': instance.clockScore,
      'clockDrawingUrl': instance.clockDrawingUrl,
      'totalScore': instance.totalScore,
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
