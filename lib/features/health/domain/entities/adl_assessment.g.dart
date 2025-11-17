// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'adl_assessment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdlAssessmentImpl _$$AdlAssessmentImplFromJson(Map<String, dynamic> json) =>
    _$AdlAssessmentImpl(
      id: json['id'] as String?,
      userId: json['userId'] as String,
      groupId: json['groupId'] as String,
      assessmentDate: const TimestampConverter()
          .fromJson(json['assessmentDate'] as Timestamp),
      type: $enumDecode(_$AdlTypeEnumMap, json['type']),
      responses: (json['responses'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, $enumDecode(_$FunctionalScoreEnumMap, e)),
      ),
      totalScore: (json['totalScore'] as num).toInt(),
      maxScore: (json['maxScore'] as num).toInt(),
      completedAt: _$JsonConverterFromJson<Timestamp, DateTime>(
          json['completedAt'], const TimestampConverter().fromJson),
      recordedBy: json['recordedBy'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$AdlAssessmentImplToJson(_$AdlAssessmentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'groupId': instance.groupId,
      'assessmentDate':
          const TimestampConverter().toJson(instance.assessmentDate),
      'type': _$AdlTypeEnumMap[instance.type]!,
      'responses': instance.responses
          .map((k, e) => MapEntry(k, _$FunctionalScoreEnumMap[e]!)),
      'totalScore': instance.totalScore,
      'maxScore': instance.maxScore,
      'completedAt': _$JsonConverterToJson<Timestamp, DateTime>(
          instance.completedAt, const TimestampConverter().toJson),
      'recordedBy': instance.recordedBy,
      'notes': instance.notes,
    };

const _$AdlTypeEnumMap = {
  AdlType.adl: 'ADL',
  AdlType.iadl: 'IADL',
};

const _$FunctionalScoreEnumMap = {
  FunctionalScore.independent: 'independent',
  FunctionalScore.needsAssistance: 'needsAssistance',
  FunctionalScore.dependent: 'dependent',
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
