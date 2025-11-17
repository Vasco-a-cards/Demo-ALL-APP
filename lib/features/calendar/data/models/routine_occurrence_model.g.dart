// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routine_occurrence_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoutineOccurrenceRescheduleImpl _$$RoutineOccurrenceRescheduleImplFromJson(
        Map<String, dynamic> json) =>
    _$RoutineOccurrenceRescheduleImpl(
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      newScheduledTime: const TimestampConverter()
          .fromJson(json['newScheduledTime'] as Timestamp),
      reason: json['reason'] as String,
      rescheduledAt: const TimestampConverter()
          .fromJson(json['rescheduledAt'] as Timestamp),
    );

Map<String, dynamic> _$$RoutineOccurrenceRescheduleImplToJson(
        _$RoutineOccurrenceRescheduleImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'userName': instance.userName,
      'newScheduledTime':
          const TimestampConverter().toJson(instance.newScheduledTime),
      'reason': instance.reason,
      'rescheduledAt':
          const TimestampConverter().toJson(instance.rescheduledAt),
    };

_$RoutineOccurrenceImpl _$$RoutineOccurrenceImplFromJson(
        Map<String, dynamic> json) =>
    _$RoutineOccurrenceImpl(
      occurrenceId: json['id'] as String,
      routineId: json['routineId'] as String,
      groupId: json['groupId'] as String,
      patientId: json['patientId'] as String,
      routineTitle: json['routineTitle'] as String,
      routineCategory:
          $enumDecode(_$RoutineCategoryEnumMap, json['routineCategory']),
      scheduledTime: const TimestampConverter()
          .fromJson(json['scheduledTime'] as Timestamp),
      status: $enumDecodeNullable(_$OccurrenceStatusEnumMap, json['status']) ??
          OccurrenceStatus.scheduled,
      goal: json['goal'] as String?,
      participants: (json['participants'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      positiveReinforcement: json['positiveReinforcement'] as String?,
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
          : RoutineOccurrenceReschedule.fromJson(
              json['reschedule'] as Map<String, dynamic>),
      confirmedAt: _$JsonConverterFromJson<Timestamp, Timestamp>(
          json['confirmedAt'], const TimestampConverter().fromJson),
      completedAt: _$JsonConverterFromJson<Timestamp, Timestamp>(
          json['completedAt'], const TimestampConverter().fromJson),
    );

Map<String, dynamic> _$$RoutineOccurrenceImplToJson(
        _$RoutineOccurrenceImpl instance) =>
    <String, dynamic>{
      'id': instance.occurrenceId,
      'routineId': instance.routineId,
      'groupId': instance.groupId,
      'patientId': instance.patientId,
      'routineTitle': instance.routineTitle,
      'routineCategory': _$RoutineCategoryEnumMap[instance.routineCategory]!,
      'scheduledTime':
          const TimestampConverter().toJson(instance.scheduledTime),
      'status': _$OccurrenceStatusEnumMap[instance.status]!,
      'goal': instance.goal,
      'participants': instance.participants,
      'positiveReinforcement': instance.positiveReinforcement,
      'confirmations': instance.confirmations.map((e) => e.toJson()).toList(),
      'cancellation': instance.cancellation?.toJson(),
      'reschedule': instance.reschedule?.toJson(),
      'confirmedAt': _$JsonConverterToJson<Timestamp, Timestamp>(
          instance.confirmedAt, const TimestampConverter().toJson),
      'completedAt': _$JsonConverterToJson<Timestamp, Timestamp>(
          instance.completedAt, const TimestampConverter().toJson),
    };

const _$RoutineCategoryEnumMap = {
  RoutineCategory.personalCare: 'personalCare',
  RoutineCategory.mobilityHousehold: 'mobilityHousehold',
  RoutineCategory.cognitiveSocial: 'cognitiveSocial',
  RoutineCategory.medicalSelfChecks: 'medicalSelfChecks',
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
