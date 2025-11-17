// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_mood_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DailyMood _$DailyMoodFromJson(Map<String, dynamic> json) {
  return _DailyMood.fromJson(json);
}

/// @nodoc
mixin _$DailyMood {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp get date => throw _privateConstructorUsedError;
  PatientMood get mood => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp get createdAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp? get updatedAt => throw _privateConstructorUsedError;
  String? get recordedBy =>
      throw _privateConstructorUsedError; // User who recorded the mood
// Sleep-related fields (optional for backward compatibility)
  String? get bedtime =>
      throw _privateConstructorUsedError; // Format: "HH:mm" (e.g., "22:30")
  String? get waketime =>
      throw _privateConstructorUsedError; // Format: "HH:mm" (e.g., "07:00")
  double? get sleepHours =>
      throw _privateConstructorUsedError; // Total hours of sleep (e.g., 7.5)
  int? get awakenings =>
      throw _privateConstructorUsedError; // Number of times woken up during night
  @JsonKey(name: 'sleepQuality')
  int? get sleepQualityValue => throw _privateConstructorUsedError;

  /// Serializes this DailyMood to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DailyMood
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DailyMoodCopyWith<DailyMood> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailyMoodCopyWith<$Res> {
  factory $DailyMoodCopyWith(DailyMood value, $Res Function(DailyMood) then) =
      _$DailyMoodCopyWithImpl<$Res, DailyMood>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String userId,
      String groupId,
      @TimestampConverter() Timestamp date,
      PatientMood mood,
      String? notes,
      @TimestampConverter() Timestamp createdAt,
      @TimestampConverter() Timestamp? updatedAt,
      String? recordedBy,
      String? bedtime,
      String? waketime,
      double? sleepHours,
      int? awakenings,
      @JsonKey(name: 'sleepQuality') int? sleepQualityValue});
}

/// @nodoc
class _$DailyMoodCopyWithImpl<$Res, $Val extends DailyMood>
    implements $DailyMoodCopyWith<$Res> {
  _$DailyMoodCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DailyMood
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = null,
    Object? groupId = null,
    Object? date = null,
    Object? mood = null,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? recordedBy = freezed,
    Object? bedtime = freezed,
    Object? waketime = freezed,
    Object? sleepHours = freezed,
    Object? awakenings = freezed,
    Object? sleepQualityValue = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      mood: null == mood
          ? _value.mood
          : mood // ignore: cast_nullable_to_non_nullable
              as PatientMood,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
      recordedBy: freezed == recordedBy
          ? _value.recordedBy
          : recordedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      bedtime: freezed == bedtime
          ? _value.bedtime
          : bedtime // ignore: cast_nullable_to_non_nullable
              as String?,
      waketime: freezed == waketime
          ? _value.waketime
          : waketime // ignore: cast_nullable_to_non_nullable
              as String?,
      sleepHours: freezed == sleepHours
          ? _value.sleepHours
          : sleepHours // ignore: cast_nullable_to_non_nullable
              as double?,
      awakenings: freezed == awakenings
          ? _value.awakenings
          : awakenings // ignore: cast_nullable_to_non_nullable
              as int?,
      sleepQualityValue: freezed == sleepQualityValue
          ? _value.sleepQualityValue
          : sleepQualityValue // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DailyMoodImplCopyWith<$Res>
    implements $DailyMoodCopyWith<$Res> {
  factory _$$DailyMoodImplCopyWith(
          _$DailyMoodImpl value, $Res Function(_$DailyMoodImpl) then) =
      __$$DailyMoodImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String userId,
      String groupId,
      @TimestampConverter() Timestamp date,
      PatientMood mood,
      String? notes,
      @TimestampConverter() Timestamp createdAt,
      @TimestampConverter() Timestamp? updatedAt,
      String? recordedBy,
      String? bedtime,
      String? waketime,
      double? sleepHours,
      int? awakenings,
      @JsonKey(name: 'sleepQuality') int? sleepQualityValue});
}

/// @nodoc
class __$$DailyMoodImplCopyWithImpl<$Res>
    extends _$DailyMoodCopyWithImpl<$Res, _$DailyMoodImpl>
    implements _$$DailyMoodImplCopyWith<$Res> {
  __$$DailyMoodImplCopyWithImpl(
      _$DailyMoodImpl _value, $Res Function(_$DailyMoodImpl) _then)
      : super(_value, _then);

  /// Create a copy of DailyMood
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = null,
    Object? groupId = null,
    Object? date = null,
    Object? mood = null,
    Object? notes = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? recordedBy = freezed,
    Object? bedtime = freezed,
    Object? waketime = freezed,
    Object? sleepHours = freezed,
    Object? awakenings = freezed,
    Object? sleepQualityValue = freezed,
  }) {
    return _then(_$DailyMoodImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      mood: null == mood
          ? _value.mood
          : mood // ignore: cast_nullable_to_non_nullable
              as PatientMood,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
      recordedBy: freezed == recordedBy
          ? _value.recordedBy
          : recordedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      bedtime: freezed == bedtime
          ? _value.bedtime
          : bedtime // ignore: cast_nullable_to_non_nullable
              as String?,
      waketime: freezed == waketime
          ? _value.waketime
          : waketime // ignore: cast_nullable_to_non_nullable
              as String?,
      sleepHours: freezed == sleepHours
          ? _value.sleepHours
          : sleepHours // ignore: cast_nullable_to_non_nullable
              as double?,
      awakenings: freezed == awakenings
          ? _value.awakenings
          : awakenings // ignore: cast_nullable_to_non_nullable
              as int?,
      sleepQualityValue: freezed == sleepQualityValue
          ? _value.sleepQualityValue
          : sleepQualityValue // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DailyMoodImpl implements _DailyMood {
  const _$DailyMoodImpl(
      {@JsonKey(name: 'id') this.id,
      required this.userId,
      required this.groupId,
      @TimestampConverter() required this.date,
      required this.mood,
      this.notes,
      @TimestampConverter() required this.createdAt,
      @TimestampConverter() this.updatedAt,
      this.recordedBy,
      this.bedtime,
      this.waketime,
      this.sleepHours,
      this.awakenings,
      @JsonKey(name: 'sleepQuality') this.sleepQualityValue});

  factory _$DailyMoodImpl.fromJson(Map<String, dynamic> json) =>
      _$$DailyMoodImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  final String userId;
  @override
  final String groupId;
  @override
  @TimestampConverter()
  final Timestamp date;
  @override
  final PatientMood mood;
  @override
  final String? notes;
  @override
  @TimestampConverter()
  final Timestamp createdAt;
  @override
  @TimestampConverter()
  final Timestamp? updatedAt;
  @override
  final String? recordedBy;
// User who recorded the mood
// Sleep-related fields (optional for backward compatibility)
  @override
  final String? bedtime;
// Format: "HH:mm" (e.g., "22:30")
  @override
  final String? waketime;
// Format: "HH:mm" (e.g., "07:00")
  @override
  final double? sleepHours;
// Total hours of sleep (e.g., 7.5)
  @override
  final int? awakenings;
// Number of times woken up during night
  @override
  @JsonKey(name: 'sleepQuality')
  final int? sleepQualityValue;

  @override
  String toString() {
    return 'DailyMood(id: $id, userId: $userId, groupId: $groupId, date: $date, mood: $mood, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt, recordedBy: $recordedBy, bedtime: $bedtime, waketime: $waketime, sleepHours: $sleepHours, awakenings: $awakenings, sleepQualityValue: $sleepQualityValue)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DailyMoodImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.mood, mood) || other.mood == mood) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.recordedBy, recordedBy) ||
                other.recordedBy == recordedBy) &&
            (identical(other.bedtime, bedtime) || other.bedtime == bedtime) &&
            (identical(other.waketime, waketime) ||
                other.waketime == waketime) &&
            (identical(other.sleepHours, sleepHours) ||
                other.sleepHours == sleepHours) &&
            (identical(other.awakenings, awakenings) ||
                other.awakenings == awakenings) &&
            (identical(other.sleepQualityValue, sleepQualityValue) ||
                other.sleepQualityValue == sleepQualityValue));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      groupId,
      date,
      mood,
      notes,
      createdAt,
      updatedAt,
      recordedBy,
      bedtime,
      waketime,
      sleepHours,
      awakenings,
      sleepQualityValue);

  /// Create a copy of DailyMood
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DailyMoodImplCopyWith<_$DailyMoodImpl> get copyWith =>
      __$$DailyMoodImplCopyWithImpl<_$DailyMoodImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DailyMoodImplToJson(
      this,
    );
  }
}

abstract class _DailyMood implements DailyMood {
  const factory _DailyMood(
          {@JsonKey(name: 'id') final String? id,
          required final String userId,
          required final String groupId,
          @TimestampConverter() required final Timestamp date,
          required final PatientMood mood,
          final String? notes,
          @TimestampConverter() required final Timestamp createdAt,
          @TimestampConverter() final Timestamp? updatedAt,
          final String? recordedBy,
          final String? bedtime,
          final String? waketime,
          final double? sleepHours,
          final int? awakenings,
          @JsonKey(name: 'sleepQuality') final int? sleepQualityValue}) =
      _$DailyMoodImpl;

  factory _DailyMood.fromJson(Map<String, dynamic> json) =
      _$DailyMoodImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String? get id;
  @override
  String get userId;
  @override
  String get groupId;
  @override
  @TimestampConverter()
  Timestamp get date;
  @override
  PatientMood get mood;
  @override
  String? get notes;
  @override
  @TimestampConverter()
  Timestamp get createdAt;
  @override
  @TimestampConverter()
  Timestamp? get updatedAt;
  @override
  String? get recordedBy; // User who recorded the mood
// Sleep-related fields (optional for backward compatibility)
  @override
  String? get bedtime; // Format: "HH:mm" (e.g., "22:30")
  @override
  String? get waketime; // Format: "HH:mm" (e.g., "07:00")
  @override
  double? get sleepHours; // Total hours of sleep (e.g., 7.5)
  @override
  int? get awakenings; // Number of times woken up during night
  @override
  @JsonKey(name: 'sleepQuality')
  int? get sleepQualityValue;

  /// Create a copy of DailyMood
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DailyMoodImplCopyWith<_$DailyMoodImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
