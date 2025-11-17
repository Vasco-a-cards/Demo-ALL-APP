// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_invite.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GroupInviteImpl _$$GroupInviteImplFromJson(Map<String, dynamic> json) =>
    _$GroupInviteImpl(
      id: json['id'] as String,
      groupId: json['groupId'] as String,
      groupName: json['groupName'] as String,
      patientName: json['patientName'] as String,
      code: json['code'] as String,
      deepLink: json['deepLink'] as String?,
      createdBy: json['createdBy'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      maxUses: (json['maxUses'] as num?)?.toInt() ?? 10,
      currentUses: (json['currentUses'] as num?)?.toInt() ?? 0,
      isActive: json['isActive'] as bool? ?? true,
    );

Map<String, dynamic> _$$GroupInviteImplToJson(_$GroupInviteImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'groupId': instance.groupId,
      'groupName': instance.groupName,
      'patientName': instance.patientName,
      'code': instance.code,
      'deepLink': instance.deepLink,
      'createdBy': instance.createdBy,
      'createdAt': instance.createdAt.toIso8601String(),
      'expiresAt': instance.expiresAt.toIso8601String(),
      'maxUses': instance.maxUses,
      'currentUses': instance.currentUses,
      'isActive': instance.isActive,
    };
