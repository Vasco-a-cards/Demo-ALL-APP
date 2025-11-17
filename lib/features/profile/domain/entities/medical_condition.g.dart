// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medical_condition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MedicalConditionImpl _$$MedicalConditionImplFromJson(
        Map<String, dynamic> json) =>
    _$MedicalConditionImpl(
      id: json['id'] as String?,
      patientId: json['patientId'] as String,
      groupId: json['groupId'] as String,
      name: json['name'] as String,
      diagnosisDate: _$JsonConverterFromJson<Timestamp, DateTime>(
          json['diagnosisDate'], const TimestampConverter().fromJson),
      severity:
          $enumDecodeNullable(_$ConditionSeverityEnumMap, json['severity']) ??
              ConditionSeverity.moderate,
      notes: json['notes'] as String?,
      isActive: json['isActive'] as bool? ?? true,
      treatment: json['treatment'] as String?,
      createdAt: _$JsonConverterFromJson<Timestamp, DateTime>(
          json['createdAt'], const TimestampConverter().fromJson),
      updatedAt: _$JsonConverterFromJson<Timestamp, DateTime>(
          json['updatedAt'], const TimestampConverter().fromJson),
    );

Map<String, dynamic> _$$MedicalConditionImplToJson(
        _$MedicalConditionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'patientId': instance.patientId,
      'groupId': instance.groupId,
      'name': instance.name,
      'diagnosisDate': _$JsonConverterToJson<Timestamp, DateTime>(
          instance.diagnosisDate, const TimestampConverter().toJson),
      'severity': _$ConditionSeverityEnumMap[instance.severity]!,
      'notes': instance.notes,
      'isActive': instance.isActive,
      'treatment': instance.treatment,
      'createdAt': _$JsonConverterToJson<Timestamp, DateTime>(
          instance.createdAt, const TimestampConverter().toJson),
      'updatedAt': _$JsonConverterToJson<Timestamp, DateTime>(
          instance.updatedAt, const TimestampConverter().toJson),
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) =>
    json == null ? null : fromJson(json as Json);

const _$ConditionSeverityEnumMap = {
  ConditionSeverity.mild: 'mild',
  ConditionSeverity.moderate: 'moderate',
  ConditionSeverity.severe: 'severe',
};

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) =>
    value == null ? null : toJson(value);
