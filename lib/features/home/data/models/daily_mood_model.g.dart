// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_mood_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DailyMoodImpl _$$DailyMoodImplFromJson(Map<String, dynamic> json) =>
    _$DailyMoodImpl(
      id: json['id'] as String?,
      userId: json['userId'] as String,
      groupId: json['groupId'] as String,
      date: const TimestampConverter().fromJson(json['date'] as Timestamp),
      mood: $enumDecode(_$PatientMoodEnumMap, json['mood']),
      notes: json['notes'] as String?,
      createdAt:
          const TimestampConverter().fromJson(json['createdAt'] as Timestamp),
      updatedAt: _$JsonConverterFromJson<Timestamp, Timestamp>(
          json['updatedAt'], const TimestampConverter().fromJson),
      recordedBy: json['recordedBy'] as String?,
      bedtime: json['bedtime'] as String?,
      waketime: json['waketime'] as String?,
      sleepHours: (json['sleepHours'] as num?)?.toDouble(),
      awakenings: (json['awakenings'] as num?)?.toInt(),
      sleepQualityValue: (json['sleepQuality'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$DailyMoodImplToJson(_$DailyMoodImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'groupId': instance.groupId,
      'date': const TimestampConverter().toJson(instance.date),
      'mood': _$PatientMoodEnumMap[instance.mood]!,
      'notes': instance.notes,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
      'updatedAt': _$JsonConverterToJson<Timestamp, Timestamp>(
          instance.updatedAt, const TimestampConverter().toJson),
      'recordedBy': instance.recordedBy,
      'bedtime': instance.bedtime,
      'waketime': instance.waketime,
      'sleepHours': instance.sleepHours,
      'awakenings': instance.awakenings,
      'sleepQuality': instance.sleepQualityValue,
    };

const _$PatientMoodEnumMap = {
  PatientMood.veryHappy: 'veryHappy',
  PatientMood.happy: 'happy',
  PatientMood.neutral: 'neutral',
  PatientMood.sad: 'sad',
  PatientMood.angry: 'angry',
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
