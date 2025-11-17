// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ActivityLogImpl _$$ActivityLogImplFromJson(Map<String, dynamic> json) =>
    _$ActivityLogImpl(
      id: json['id'] as String,
      groupId: json['groupId'] as String,
      type: $enumDecode(_$ActivityTypeEnumMap, json['type']),
      performedBy: json['performedBy'] as String,
      performedByName: json['performedByName'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
      targetUserId: json['targetUserId'] as String?,
      targetUserName: json['targetUserName'] as String?,
    );

Map<String, dynamic> _$$ActivityLogImplToJson(_$ActivityLogImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'groupId': instance.groupId,
      'type': _$ActivityTypeEnumMap[instance.type]!,
      'performedBy': instance.performedBy,
      'performedByName': instance.performedByName,
      'timestamp': instance.timestamp.toIso8601String(),
      'metadata': instance.metadata,
      'targetUserId': instance.targetUserId,
      'targetUserName': instance.targetUserName,
    };

const _$ActivityTypeEnumMap = {
  ActivityType.memberJoined: 'memberJoined',
  ActivityType.memberRemoved: 'memberRemoved',
  ActivityType.memberRoleChanged: 'memberRoleChanged',
  ActivityType.memberPermissionsChanged: 'memberPermissionsChanged',
  ActivityType.memberPromotedToAdmin: 'memberPromotedToAdmin',
  ActivityType.memberDemotedFromAdmin: 'memberDemotedFromAdmin',
  ActivityType.superAdminTransferred: 'superAdminTransferred',
  ActivityType.medicationCreated: 'medicationCreated',
  ActivityType.medicationEdited: 'medicationEdited',
  ActivityType.medicationDeleted: 'medicationDeleted',
  ActivityType.eventCreated: 'eventCreated',
  ActivityType.eventEdited: 'eventEdited',
  ActivityType.eventDeleted: 'eventDeleted',
  ActivityType.routineCreated: 'routineCreated',
  ActivityType.routineEdited: 'routineEdited',
  ActivityType.routineDeleted: 'routineDeleted',
  ActivityType.occurrenceConfirmed: 'occurrenceConfirmed',
  ActivityType.occurrenceCancelled: 'occurrenceCancelled',
  ActivityType.occurrenceRescheduled: 'occurrenceRescheduled',
  ActivityType.groupSettingsChanged: 'groupSettingsChanged',
  ActivityType.inviteCreated: 'inviteCreated',
};
