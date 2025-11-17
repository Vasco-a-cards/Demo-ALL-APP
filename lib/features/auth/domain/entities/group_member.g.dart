// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GroupMemberImpl _$$GroupMemberImplFromJson(Map<String, dynamic> json) =>
    _$GroupMemberImpl(
      userId: json['userId'] as String,
      groupId: json['groupId'] as String,
      userName: json['userName'] as String,
      userEmail: json['userEmail'] as String,
      role: $enumDecode(_$UserRoleEnumMap, json['role']),
      accessLevel: $enumDecode(_$AccessLevelEnumMap, json['accessLevel']),
      permissions: (json['permissions'] as List<dynamic>)
          .map((e) => $enumDecode(_$PermissionEnumMap, e))
          .toList(),
      joinedAt: DateTime.parse(json['joinedAt'] as String),
      invitedBy: json['invitedBy'] as String?,
      lastActive: json['lastActive'] == null
          ? null
          : DateTime.parse(json['lastActive'] as String),
      isActive: json['isActive'] as bool? ?? true,
    );

Map<String, dynamic> _$$GroupMemberImplToJson(_$GroupMemberImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'groupId': instance.groupId,
      'userName': instance.userName,
      'userEmail': instance.userEmail,
      'role': _$UserRoleEnumMap[instance.role]!,
      'accessLevel': _$AccessLevelEnumMap[instance.accessLevel]!,
      'permissions':
          instance.permissions.map((e) => _$PermissionEnumMap[e]!).toList(),
      'joinedAt': instance.joinedAt.toIso8601String(),
      'invitedBy': instance.invitedBy,
      'lastActive': instance.lastActive?.toIso8601String(),
      'isActive': instance.isActive,
    };

const _$UserRoleEnumMap = {
  UserRole.patient: 'patient',
  UserRole.caregiver: 'caregiver',
  UserRole.family: 'family',
};

const _$AccessLevelEnumMap = {
  AccessLevel.superAdmin: 'superAdmin',
  AccessLevel.admin: 'admin',
  AccessLevel.member: 'member',
};

const _$PermissionEnumMap = {
  Permission.manageEntities: 'manageEntities',
  Permission.confirmEntities: 'confirmEntities',
  Permission.manageMembers: 'manageMembers',
  Permission.managePhotoAlbum: 'managePhotoAlbum',
  Permission.viewPhotoAlbum: 'viewPhotoAlbum',
  Permission.viewSensitiveData: 'viewSensitiveData',
  Permission.manageGroupSettings: 'manageGroupSettings',
};
