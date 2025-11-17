// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allergy.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AllergyImpl _$$AllergyImplFromJson(Map<String, dynamic> json) =>
    _$AllergyImpl(
      id: json['id'] as String?,
      patientId: json['patientId'] as String,
      groupId: json['groupId'] as String,
      allergen: json['allergen'] as String,
      allergyType:
          $enumDecodeNullable(_$AllergyTypeEnumMap, json['allergyType']) ??
              AllergyType.other,
      severity:
          $enumDecodeNullable(_$AllergySeverityEnumMap, json['severity']) ??
              AllergySeverity.moderate,
      reaction: json['reaction'] as String?,
      notes: json['notes'] as String?,
      identifiedDate: _$JsonConverterFromJson<Timestamp, DateTime>(
          json['identifiedDate'], const TimestampConverter().fromJson),
      isActive: json['isActive'] as bool? ?? true,
      createdAt: _$JsonConverterFromJson<Timestamp, DateTime>(
          json['createdAt'], const TimestampConverter().fromJson),
      updatedAt: _$JsonConverterFromJson<Timestamp, DateTime>(
          json['updatedAt'], const TimestampConverter().fromJson),
    );

Map<String, dynamic> _$$AllergyImplToJson(_$AllergyImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'patientId': instance.patientId,
      'groupId': instance.groupId,
      'allergen': instance.allergen,
      'allergyType': _$AllergyTypeEnumMap[instance.allergyType]!,
      'severity': _$AllergySeverityEnumMap[instance.severity]!,
      'reaction': instance.reaction,
      'notes': instance.notes,
      'identifiedDate': _$JsonConverterToJson<Timestamp, DateTime>(
          instance.identifiedDate, const TimestampConverter().toJson),
      'isActive': instance.isActive,
      'createdAt': _$JsonConverterToJson<Timestamp, DateTime>(
          instance.createdAt, const TimestampConverter().toJson),
      'updatedAt': _$JsonConverterToJson<Timestamp, DateTime>(
          instance.updatedAt, const TimestampConverter().toJson),
    };

const _$AllergyTypeEnumMap = {
  AllergyType.food: 'food',
  AllergyType.medication: 'medication',
  AllergyType.environmental: 'environmental',
  AllergyType.other: 'other',
};

const _$AllergySeverityEnumMap = {
  AllergySeverity.mild: 'mild',
  AllergySeverity.moderate: 'moderate',
  AllergySeverity.severe: 'severe',
  AllergySeverity.lifeThreatening: 'life_threatening',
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
