// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AllDayFrequencyImpl _$$AllDayFrequencyImplFromJson(
        Map<String, dynamic> json) =>
    _$AllDayFrequencyImpl(
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$$AllDayFrequencyImplToJson(
        _$AllDayFrequencyImpl instance) =>
    <String, dynamic>{
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate?.toIso8601String(),
      'type': instance.$type,
    };

_$EveryDayEventFrequencyImpl _$$EveryDayEventFrequencyImplFromJson(
        Map<String, dynamic> json) =>
    _$EveryDayEventFrequencyImpl(
      time: json['time'] as String,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$$EveryDayEventFrequencyImplToJson(
        _$EveryDayEventFrequencyImpl instance) =>
    <String, dynamic>{
      'time': instance.time,
      'type': instance.$type,
    };

_$WeekdaysFrequencyImpl _$$WeekdaysFrequencyImplFromJson(
        Map<String, dynamic> json) =>
    _$WeekdaysFrequencyImpl(
      weekDays: (json['weekDays'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      time: json['time'] as String,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$$WeekdaysFrequencyImplToJson(
        _$WeekdaysFrequencyImpl instance) =>
    <String, dynamic>{
      'weekDays': instance.weekDays,
      'time': instance.time,
      'type': instance.$type,
    };

_$CustomEventFrequencyImpl _$$CustomEventFrequencyImplFromJson(
        Map<String, dynamic> json) =>
    _$CustomEventFrequencyImpl(
      intervalValue: (json['intervalValue'] as num).toInt(),
      unit: $enumDecode(_$EventIntervalUnitEnumMap, json['unit']),
      time: json['time'] as String,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$$CustomEventFrequencyImplToJson(
        _$CustomEventFrequencyImpl instance) =>
    <String, dynamic>{
      'intervalValue': instance.intervalValue,
      'unit': _$EventIntervalUnitEnumMap[instance.unit]!,
      'time': instance.time,
      'type': instance.$type,
    };

const _$EventIntervalUnitEnumMap = {
  EventIntervalUnit.hours: 'hours',
  EventIntervalUnit.days: 'days',
  EventIntervalUnit.weeks: 'weeks',
  EventIntervalUnit.months: 'months',
  EventIntervalUnit.years: 'years',
};

_$EventImpl _$$EventImplFromJson(Map<String, dynamic> json) => _$EventImpl(
      id: json['id'] as String?,
      title: json['title'] as String,
      category: $enumDecode(_$EventCategoryEnumMap, json['category']),
      groupId: json['groupId'] as String,
      frequency:
          EventFrequency.fromJson(json['frequency'] as Map<String, dynamic>),
      isActive: json['isActive'] as bool? ?? true,
      createdAt:
          const TimestampConverter().fromJson(json['createdAt'] as Timestamp),
      timeZone: json['timeZone'] as String,
      occurrencesGeneratedUntil: _$JsonConverterFromJson<Timestamp, Timestamp>(
          json['occurrencesGeneratedUntil'],
          const TimestampConverter().fromJson),
      description: json['description'] as String?,
      location: json['location'] as String?,
      participants: (json['participants'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      reminderMinutesBefore:
          (json['reminderMinutesBefore'] as num?)?.toInt() ?? 15,
      useAlarm: json['useAlarm'] as bool? ?? false,
      createdBy: json['createdBy'] as String,
    );

Map<String, dynamic> _$$EventImplToJson(_$EventImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'category': _$EventCategoryEnumMap[instance.category]!,
      'groupId': instance.groupId,
      'frequency': instance.frequency.toJson(),
      'isActive': instance.isActive,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
      'timeZone': instance.timeZone,
      'occurrencesGeneratedUntil': _$JsonConverterToJson<Timestamp, Timestamp>(
          instance.occurrencesGeneratedUntil,
          const TimestampConverter().toJson),
      'description': instance.description,
      'location': instance.location,
      'participants': instance.participants,
      'reminderMinutesBefore': instance.reminderMinutesBefore,
      'useAlarm': instance.useAlarm,
      'createdBy': instance.createdBy,
    };

const _$EventCategoryEnumMap = {
  EventCategory.medicalCare: 'medicalCare',
  EventCategory.socialLeisure: 'socialLeisure',
  EventCategory.specialEvents: 'specialEvents',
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
