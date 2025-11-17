// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routine_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EveryDayRoutineFrequencyImpl _$$EveryDayRoutineFrequencyImplFromJson(
        Map<String, dynamic> json) =>
    _$EveryDayRoutineFrequencyImpl(
      time: json['time'] as String,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$$EveryDayRoutineFrequencyImplToJson(
        _$EveryDayRoutineFrequencyImpl instance) =>
    <String, dynamic>{
      'time': instance.time,
      'type': instance.$type,
    };

_$WeekdaysRoutineFrequencyImpl _$$WeekdaysRoutineFrequencyImplFromJson(
        Map<String, dynamic> json) =>
    _$WeekdaysRoutineFrequencyImpl(
      weekDays: (json['weekDays'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      time: json['time'] as String,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$$WeekdaysRoutineFrequencyImplToJson(
        _$WeekdaysRoutineFrequencyImpl instance) =>
    <String, dynamic>{
      'weekDays': instance.weekDays,
      'time': instance.time,
      'type': instance.$type,
    };

_$CustomRoutineFrequencyImpl _$$CustomRoutineFrequencyImplFromJson(
        Map<String, dynamic> json) =>
    _$CustomRoutineFrequencyImpl(
      intervalValue: (json['intervalValue'] as num).toInt(),
      unit: $enumDecode(_$RoutineIntervalUnitEnumMap, json['unit']),
      time: json['time'] as String,
      $type: json['type'] as String?,
    );

Map<String, dynamic> _$$CustomRoutineFrequencyImplToJson(
        _$CustomRoutineFrequencyImpl instance) =>
    <String, dynamic>{
      'intervalValue': instance.intervalValue,
      'unit': _$RoutineIntervalUnitEnumMap[instance.unit]!,
      'time': instance.time,
      'type': instance.$type,
    };

const _$RoutineIntervalUnitEnumMap = {
  RoutineIntervalUnit.hours: 'hours',
  RoutineIntervalUnit.days: 'days',
  RoutineIntervalUnit.weeks: 'weeks',
  RoutineIntervalUnit.months: 'months',
  RoutineIntervalUnit.years: 'years',
};

_$RoutineStepImpl _$$RoutineStepImplFromJson(Map<String, dynamic> json) =>
    _$RoutineStepImpl(
      description: json['description'] as String,
      iconName: json['iconName'] as String?,
    );

Map<String, dynamic> _$$RoutineStepImplToJson(_$RoutineStepImpl instance) =>
    <String, dynamic>{
      'description': instance.description,
      'iconName': instance.iconName,
    };

_$RoutineImpl _$$RoutineImplFromJson(Map<String, dynamic> json) =>
    _$RoutineImpl(
      id: json['id'] as String?,
      groupId: json['groupId'] as String,
      patientId: json['patientId'] as String,
      title: json['title'] as String,
      goal: json['goal'] as String?,
      category:
          $enumDecodeNullable(_$RoutineCategoryEnumMap, json['category']) ??
              RoutineCategory.personalCare,
      steps: (json['steps'] as List<dynamic>?)
              ?.map((e) => RoutineStep.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      frequency:
          RoutineFrequency.fromJson(json['frequency'] as Map<String, dynamic>),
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
      participants: (json['participants'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      positiveReinforcement: json['positiveReinforcement'] as String?,
      reminderMinutesBefore:
          (json['reminderMinutesBefore'] as num?)?.toInt() ?? 15,
      useAlarm: json['useAlarm'] as bool? ?? false,
      createdBy: json['createdBy'] as String,
    );

Map<String, dynamic> _$$RoutineImplToJson(_$RoutineImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'groupId': instance.groupId,
      'patientId': instance.patientId,
      'title': instance.title,
      'goal': instance.goal,
      'category': _$RoutineCategoryEnumMap[instance.category]!,
      'steps': instance.steps.map((e) => e.toJson()).toList(),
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
      'participants': instance.participants,
      'positiveReinforcement': instance.positiveReinforcement,
      'reminderMinutesBefore': instance.reminderMinutesBefore,
      'useAlarm': instance.useAlarm,
      'createdBy': instance.createdBy,
    };

const _$RoutineCategoryEnumMap = {
  RoutineCategory.personalCare: 'personalCare',
  RoutineCategory.mobilityHousehold: 'mobilityHousehold',
  RoutineCategory.cognitiveSocial: 'cognitiveSocial',
  RoutineCategory.medicalSelfChecks: 'medicalSelfChecks',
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
