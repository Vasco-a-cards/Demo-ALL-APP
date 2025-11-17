// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'emergency_contact.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EmergencyContactImpl _$$EmergencyContactImplFromJson(
        Map<String, dynamic> json) =>
    _$EmergencyContactImpl(
      id: json['id'] as String?,
      patientId: json['patientId'] as String,
      groupId: json['groupId'] as String,
      name: json['name'] as String,
      relationship: json['relationship'] as String,
      phoneNumber: json['phoneNumber'] as String,
      alternativePhone: json['alternativePhone'] as String?,
      email: json['email'] as String?,
      address: json['address'] as String?,
      priority: (json['priority'] as num?)?.toInt() ?? 1,
      canMakeMedicalDecisions:
          json['canMakeMedicalDecisions'] as bool? ?? false,
      livesWithPatient: json['livesWithPatient'] as bool? ?? false,
      notes: json['notes'] as String?,
      isActive: json['isActive'] as bool? ?? true,
      createdAt: _$JsonConverterFromJson<Timestamp, DateTime>(
          json['createdAt'], const TimestampConverter().fromJson),
      updatedAt: _$JsonConverterFromJson<Timestamp, DateTime>(
          json['updatedAt'], const TimestampConverter().fromJson),
    );

Map<String, dynamic> _$$EmergencyContactImplToJson(
        _$EmergencyContactImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'patientId': instance.patientId,
      'groupId': instance.groupId,
      'name': instance.name,
      'relationship': instance.relationship,
      'phoneNumber': instance.phoneNumber,
      'alternativePhone': instance.alternativePhone,
      'email': instance.email,
      'address': instance.address,
      'priority': instance.priority,
      'canMakeMedicalDecisions': instance.canMakeMedicalDecisions,
      'livesWithPatient': instance.livesWithPatient,
      'notes': instance.notes,
      'isActive': instance.isActive,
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

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) =>
    value == null ? null : toJson(value);
