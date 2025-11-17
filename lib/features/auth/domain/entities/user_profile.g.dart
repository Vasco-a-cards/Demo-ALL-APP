// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserProfileImpl _$$UserProfileImplFromJson(Map<String, dynamic> json) =>
    _$UserProfileImpl(
      id: json['id'] as String?,
      uid: json['uid'] as String? ?? '',
      email: json['email'] as String? ?? '',
      name: json['name'] as String? ?? '',
      gender: const GenderConverter().fromJson(json['gender'] as String?),
      dateOfBirth:
          const FlexibleDateTimeConverter().fromJson(json['dateOfBirth']),
      address: json['address'] as String? ?? '',
      phoneNumber: json['phoneNumber'] as String? ?? '',
      photoUrl: json['photoUrl'] as String?,
      groupId: json['groupId'] as String?,
      role: $enumDecodeNullable(_$UserRoleEnumMap, json['role']) ??
          UserRole.patient,
      isProfileComplete: json['isProfileComplete'] as bool? ?? false,
      canConfirmMedication: json['canConfirmMedication'] as bool? ?? false,
      notificationsEnabled: json['notificationsEnabled'] as bool? ?? true,
      createdAt: const FlexibleDateTimeConverter().fromJson(json['createdAt']),
      updatedAt: const FlexibleDateTimeConverter().fromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$UserProfileImplToJson(_$UserProfileImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'uid': instance.uid,
      'email': instance.email,
      'name': instance.name,
      'gender': const GenderConverter().toJson(instance.gender),
      'dateOfBirth':
          const FlexibleDateTimeConverter().toJson(instance.dateOfBirth),
      'address': instance.address,
      'phoneNumber': instance.phoneNumber,
      'photoUrl': instance.photoUrl,
      'groupId': instance.groupId,
      'role': _$UserRoleEnumMap[instance.role]!,
      'isProfileComplete': instance.isProfileComplete,
      'canConfirmMedication': instance.canConfirmMedication,
      'notificationsEnabled': instance.notificationsEnabled,
      'createdAt': const FlexibleDateTimeConverter().toJson(instance.createdAt),
      'updatedAt': const FlexibleDateTimeConverter().toJson(instance.updatedAt),
    };

const _$UserRoleEnumMap = {
  UserRole.patient: 'patient',
  UserRole.caregiver: 'caregiver',
  UserRole.family: 'family',
};
