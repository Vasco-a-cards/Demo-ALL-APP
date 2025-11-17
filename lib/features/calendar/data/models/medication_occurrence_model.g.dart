// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medication_occurrence_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OccurrenceConfirmationImpl _$$OccurrenceConfirmationImplFromJson(
        Map<String, dynamic> json) =>
    _$OccurrenceConfirmationImpl(
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      confirmedAt:
          const TimestampConverter().fromJson(json['confirmedAt'] as Timestamp),
      takenAt: _$JsonConverterFromJson<Timestamp, Timestamp>(
          json['takenAt'], const TimestampConverter().fromJson),
    );

Map<String, dynamic> _$$OccurrenceConfirmationImplToJson(
        _$OccurrenceConfirmationImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'userName': instance.userName,
      'confirmedAt': const TimestampConverter().toJson(instance.confirmedAt),
      'takenAt': _$JsonConverterToJson<Timestamp, Timestamp>(
          instance.takenAt, const TimestampConverter().toJson),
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

_$OccurrenceCancellationImpl _$$OccurrenceCancellationImplFromJson(
        Map<String, dynamic> json) =>
    _$OccurrenceCancellationImpl(
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      reason: json['reason'] as String,
      cancelledAt:
          const TimestampConverter().fromJson(json['cancelledAt'] as Timestamp),
    );

Map<String, dynamic> _$$OccurrenceCancellationImplToJson(
        _$OccurrenceCancellationImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'userName': instance.userName,
      'reason': instance.reason,
      'cancelledAt': const TimestampConverter().toJson(instance.cancelledAt),
    };

_$OccurrenceRescheduleImpl _$$OccurrenceRescheduleImplFromJson(
        Map<String, dynamic> json) =>
    _$OccurrenceRescheduleImpl(
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      newScheduledTime: const TimestampConverter()
          .fromJson(json['newScheduledTime'] as Timestamp),
      newQuantity: (json['newQuantity'] as num).toDouble(),
      newFoodTiming: $enumDecode(_$FoodTimingEnumMap, json['newFoodTiming']),
      newFoodTimingNotes: json['newFoodTimingNotes'] as String?,
      reason: json['reason'] as String,
      rescheduledAt: const TimestampConverter()
          .fromJson(json['rescheduledAt'] as Timestamp),
    );

Map<String, dynamic> _$$OccurrenceRescheduleImplToJson(
        _$OccurrenceRescheduleImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'userName': instance.userName,
      'newScheduledTime':
          const TimestampConverter().toJson(instance.newScheduledTime),
      'newQuantity': instance.newQuantity,
      'newFoodTiming': _$FoodTimingEnumMap[instance.newFoodTiming]!,
      'newFoodTimingNotes': instance.newFoodTimingNotes,
      'reason': instance.reason,
      'rescheduledAt':
          const TimestampConverter().toJson(instance.rescheduledAt),
    };

const _$FoodTimingEnumMap = {
  FoodTiming.anytime: 'anytime',
  FoodTiming.withFood: 'withFood',
  FoodTiming.afterFood: 'afterFood',
  FoodTiming.beforeFood: 'beforeFood',
  FoodTiming.empty: 'empty',
};

_$MedicationOccurrenceImpl _$$MedicationOccurrenceImplFromJson(
        Map<String, dynamic> json) =>
    _$MedicationOccurrenceImpl(
      occurrenceId: json['id'] as String,
      medicationId: json['medicationId'] as String,
      groupId: json['groupId'] as String,
      medicationName: json['medicationName'] as String,
      medicationType: json['medicationType'] as String,
      scheduledTime: const TimestampConverter()
          .fromJson(json['scheduledTime'] as Timestamp),
      quantity: (json['quantity'] as num).toDouble(),
      status: $enumDecodeNullable(_$OccurrenceStatusEnumMap, json['status']) ??
          OccurrenceStatus.scheduled,
      foodTiming:
          $enumDecodeNullable(_$FoodTimingEnumMap, json['foodTiming']) ??
              FoodTiming.anytime,
      foodTimingNotes: json['foodTimingNotes'] as String?,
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
          : OccurrenceReschedule.fromJson(
              json['reschedule'] as Map<String, dynamic>),
      confirmedAt: _$JsonConverterFromJson<Timestamp, Timestamp>(
          json['confirmedAt'], const TimestampConverter().fromJson),
      takenAt: _$JsonConverterFromJson<Timestamp, Timestamp>(
          json['takenAt'], const TimestampConverter().fromJson),
    );

Map<String, dynamic> _$$MedicationOccurrenceImplToJson(
        _$MedicationOccurrenceImpl instance) =>
    <String, dynamic>{
      'id': instance.occurrenceId,
      'medicationId': instance.medicationId,
      'groupId': instance.groupId,
      'medicationName': instance.medicationName,
      'medicationType': instance.medicationType,
      'scheduledTime':
          const TimestampConverter().toJson(instance.scheduledTime),
      'quantity': instance.quantity,
      'status': _$OccurrenceStatusEnumMap[instance.status]!,
      'foodTiming': _$FoodTimingEnumMap[instance.foodTiming]!,
      'foodTimingNotes': instance.foodTimingNotes,
      'confirmations': instance.confirmations.map((e) => e.toJson()).toList(),
      'cancellation': instance.cancellation?.toJson(),
      'reschedule': instance.reschedule?.toJson(),
      'confirmedAt': _$JsonConverterToJson<Timestamp, Timestamp>(
          instance.confirmedAt, const TimestampConverter().toJson),
      'takenAt': _$JsonConverterToJson<Timestamp, Timestamp>(
          instance.takenAt, const TimestampConverter().toJson),
    };

const _$OccurrenceStatusEnumMap = {
  OccurrenceStatus.scheduled: 'scheduled',
  OccurrenceStatus.taken: 'taken',
  OccurrenceStatus.skipped: 'skipped',
  OccurrenceStatus.cancelled: 'cancelled',
};
