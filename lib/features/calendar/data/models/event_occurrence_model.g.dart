// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_occurrence_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EventOccurrenceRescheduleImpl _$$EventOccurrenceRescheduleImplFromJson(
        Map<String, dynamic> json) =>
    _$EventOccurrenceRescheduleImpl(
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      newScheduledTime: const TimestampConverter()
          .fromJson(json['newScheduledTime'] as Timestamp),
      reason: json['reason'] as String,
      rescheduledAt: const TimestampConverter()
          .fromJson(json['rescheduledAt'] as Timestamp),
    );

Map<String, dynamic> _$$EventOccurrenceRescheduleImplToJson(
        _$EventOccurrenceRescheduleImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'userName': instance.userName,
      'newScheduledTime':
          const TimestampConverter().toJson(instance.newScheduledTime),
      'reason': instance.reason,
      'rescheduledAt':
          const TimestampConverter().toJson(instance.rescheduledAt),
    };

_$EventOccurrenceImpl _$$EventOccurrenceImplFromJson(
        Map<String, dynamic> json) =>
    _$EventOccurrenceImpl(
      occurrenceId: json['id'] as String,
      eventId: json['eventId'] as String,
      groupId: json['groupId'] as String,
      eventTitle: json['eventTitle'] as String,
      eventCategory: $enumDecode(_$EventCategoryEnumMap, json['eventCategory']),
      scheduledTime: const TimestampConverter()
          .fromJson(json['scheduledTime'] as Timestamp),
      isAllDay: json['isAllDay'] as bool? ?? false,
      status: $enumDecodeNullable(_$OccurrenceStatusEnumMap, json['status']) ??
          OccurrenceStatus.scheduled,
      description: json['description'] as String?,
      location: json['location'] as String?,
      participants: (json['participants'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      confirmations: (json['confirmations'] as List<dynamic>?)
              ?.map((e) =>
                  OccurrenceConfirmation.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      cancellation: json['cancellation'] == null
          ? null
          : OccurrenceCancellation.fromJson(
              json['cancellation'] as Map<String, dynamic>),
      reschedule: json['reschedule'] == null
          ? null
          : EventOccurrenceReschedule.fromJson(
              json['reschedule'] as Map<String, dynamic>),
      confirmedAt: _$JsonConverterFromJson<Timestamp, Timestamp>(
          json['confirmedAt'], const TimestampConverter().fromJson),
      completedAt: _$JsonConverterFromJson<Timestamp, Timestamp>(
          json['completedAt'], const TimestampConverter().fromJson),
    );

Map<String, dynamic> _$$EventOccurrenceImplToJson(
        _$EventOccurrenceImpl instance) =>
    <String, dynamic>{
      'id': instance.occurrenceId,
      'eventId': instance.eventId,
      'groupId': instance.groupId,
      'eventTitle': instance.eventTitle,
      'eventCategory': _$EventCategoryEnumMap[instance.eventCategory]!,
      'scheduledTime':
          const TimestampConverter().toJson(instance.scheduledTime),
      'isAllDay': instance.isAllDay,
      'status': _$OccurrenceStatusEnumMap[instance.status]!,
      'description': instance.description,
      'location': instance.location,
      'participants': instance.participants,
      'confirmations': instance.confirmations.map((e) => e.toJson()).toList(),
      'cancellation': instance.cancellation?.toJson(),
      'reschedule': instance.reschedule?.toJson(),
      'confirmedAt': _$JsonConverterToJson<Timestamp, Timestamp>(
          instance.confirmedAt, const TimestampConverter().toJson),
      'completedAt': _$JsonConverterToJson<Timestamp, Timestamp>(
          instance.completedAt, const TimestampConverter().toJson),
    };

const _$EventCategoryEnumMap = {
  EventCategory.medicalCare: 'medicalCare',
  EventCategory.socialLeisure: 'socialLeisure',
  EventCategory.specialEvents: 'specialEvents',
};

const _$OccurrenceStatusEnumMap = {
  OccurrenceStatus.scheduled: 'scheduled',
  OccurrenceStatus.taken: 'taken',
  OccurrenceStatus.skipped: 'skipped',
  OccurrenceStatus.cancelled: 'cancelled',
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
