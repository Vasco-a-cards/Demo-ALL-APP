// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medication_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DosageImpl _$$DosageImplFromJson(Map<String, dynamic> json) => _$DosageImpl(
      time: json['time'] as String,
      quantity: (json['quantity'] as num).toDouble(),
    );

Map<String, dynamic> _$$DosageImplToJson(_$DosageImpl instance) =>
    <String, dynamic>{
      'time': instance.time,
      'quantity': instance.quantity,
    };

_$EveryDayFrequencyImpl _$$EveryDayFrequencyImplFromJson(
        Map<String, dynamic> json) =>
    _$EveryDayFrequencyImpl(
      dosages: (json['dosages'] as List<dynamic>)
          .map((e) => Dosage.fromJson(e as Map<String, dynamic>))
          .toList(),
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$$EveryDayFrequencyImplToJson(
        _$EveryDayFrequencyImpl instance) =>
    <String, dynamic>{
      'dosages': instance.dosages.map((e) => e.toJson()).toList(),
      'type': instance.$type,
    };

_$SpecificDaysFrequencyImpl _$$SpecificDaysFrequencyImplFromJson(
        Map<String, dynamic> json) =>
    _$SpecificDaysFrequencyImpl(
      weekDays: (json['weekDays'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      dosages: (json['dosages'] as List<dynamic>)
          .map((e) => Dosage.fromJson(e as Map<String, dynamic>))
          .toList(),
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$$SpecificDaysFrequencyImplToJson(
        _$SpecificDaysFrequencyImpl instance) =>
    <String, dynamic>{
      'weekDays': instance.weekDays,
      'dosages': instance.dosages.map((e) => e.toJson()).toList(),
      'type': instance.$type,
    };

_$IntervalFrequencyImpl _$$IntervalFrequencyImplFromJson(
        Map<String, dynamic> json) =>
    _$IntervalFrequencyImpl(
      intervalValue: (json['intervalValue'] as num).toInt(),
      unit: $enumDecode(_$IntervalUnitEnumMap, json['unit']),
      dosages: (json['dosages'] as List<dynamic>)
          .map((e) => Dosage.fromJson(e as Map<String, dynamic>))
          .toList(),
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$$IntervalFrequencyImplToJson(
        _$IntervalFrequencyImpl instance) =>
    <String, dynamic>{
      'intervalValue': instance.intervalValue,
      'unit': _$IntervalUnitEnumMap[instance.unit]!,
      'dosages': instance.dosages.map((e) => e.toJson()).toList(),
      'type': instance.$type,
    };

const _$IntervalUnitEnumMap = {
  IntervalUnit.hours: 'hours',
  IntervalUnit.days: 'days',
  IntervalUnit.weeks: 'weeks',
};

_$MedicationImpl _$$MedicationImplFromJson(Map<String, dynamic> json) =>
    _$MedicationImpl(
      id: json['id'] as String?,
      name: json['name'] as String,
      type: json['type'] as String,
      groupId: json['groupId'] as String,
      frequency: Frequency.fromJson(json['frequency'] as Map<String, dynamic>),
      isActive: json['isActive'] as bool? ?? true,
      createdAt:
          const TimestampConverter().fromJson(json['createdAt'] as Timestamp),
      startDate:
          const TimestampConverter().fromJson(json['startDate'] as Timestamp),
      timeZone: json['timeZone'] as String,
      occurrencesGeneratedUntil: _$JsonConverterFromJson<Timestamp, Timestamp>(
          json['occurrencesGeneratedUntil'],
          const TimestampConverter().fromJson),
      endDate: _$JsonConverterFromJson<Timestamp, Timestamp>(
          json['endDate'], const TimestampConverter().fromJson),
      reminderMinutesBefore:
          (json['reminderMinutesBefore'] as num?)?.toInt() ?? 15,
      useAlarm: json['useAlarm'] as bool? ?? false,
      foodTiming:
          $enumDecodeNullable(_$FoodTimingEnumMap, json['foodTiming']) ??
              FoodTiming.anytime,
      foodTimingNotes: json['foodTimingNotes'] as String?,
    );

Map<String, dynamic> _$$MedicationImplToJson(_$MedicationImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'groupId': instance.groupId,
      'frequency': instance.frequency.toJson(),
      'isActive': instance.isActive,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
      'startDate': const TimestampConverter().toJson(instance.startDate),
      'timeZone': instance.timeZone,
      'occurrencesGeneratedUntil': _$JsonConverterToJson<Timestamp, Timestamp>(
          instance.occurrencesGeneratedUntil,
          const TimestampConverter().toJson),
      'endDate': _$JsonConverterToJson<Timestamp, Timestamp>(
          instance.endDate, const TimestampConverter().toJson),
      'reminderMinutesBefore': instance.reminderMinutesBefore,
      'useAlarm': instance.useAlarm,
      'foodTiming': _$FoodTimingEnumMap[instance.foodTiming]!,
      'foodTimingNotes': instance.foodTimingNotes,
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) =>
    json == null ? null : fromJson(json as Json);

const _$FoodTimingEnumMap = {
  FoodTiming.anytime: 'anytime',
  FoodTiming.withFood: 'withFood',
  FoodTiming.afterFood: 'afterFood',
  FoodTiming.beforeFood: 'beforeFood',
  FoodTiming.empty: 'empty',
};

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) =>
    value == null ? null : toJson(value);
