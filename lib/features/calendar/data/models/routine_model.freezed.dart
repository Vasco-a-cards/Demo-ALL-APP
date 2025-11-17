// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'routine_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RoutineFrequency _$RoutineFrequencyFromJson(Map<String, dynamic> json) {
  switch (json['type']) {
    case 'everyDay':
      return EveryDayRoutineFrequency.fromJson(json);
    case 'weekdays':
      return WeekdaysRoutineFrequency.fromJson(json);
    case 'custom':
      return CustomRoutineFrequency.fromJson(json);

    default:
      throw CheckedFromJsonException(json, 'type', 'RoutineFrequency',
          'Invalid union type "${json['type']}"!');
  }
}

/// @nodoc
mixin _$RoutineFrequency {
  String get time => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String time) everyDay,
    required TResult Function(List<int> weekDays, String time) weekdays,
    required TResult Function(
            int intervalValue, RoutineIntervalUnit unit, String time)
        custom,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String time)? everyDay,
    TResult? Function(List<int> weekDays, String time)? weekdays,
    TResult? Function(int intervalValue, RoutineIntervalUnit unit, String time)?
        custom,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String time)? everyDay,
    TResult Function(List<int> weekDays, String time)? weekdays,
    TResult Function(int intervalValue, RoutineIntervalUnit unit, String time)?
        custom,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EveryDayRoutineFrequency value) everyDay,
    required TResult Function(WeekdaysRoutineFrequency value) weekdays,
    required TResult Function(CustomRoutineFrequency value) custom,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EveryDayRoutineFrequency value)? everyDay,
    TResult? Function(WeekdaysRoutineFrequency value)? weekdays,
    TResult? Function(CustomRoutineFrequency value)? custom,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EveryDayRoutineFrequency value)? everyDay,
    TResult Function(WeekdaysRoutineFrequency value)? weekdays,
    TResult Function(CustomRoutineFrequency value)? custom,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Serializes this RoutineFrequency to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RoutineFrequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RoutineFrequencyCopyWith<RoutineFrequency> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoutineFrequencyCopyWith<$Res> {
  factory $RoutineFrequencyCopyWith(
          RoutineFrequency value, $Res Function(RoutineFrequency) then) =
      _$RoutineFrequencyCopyWithImpl<$Res, RoutineFrequency>;
  @useResult
  $Res call({String time});
}

/// @nodoc
class _$RoutineFrequencyCopyWithImpl<$Res, $Val extends RoutineFrequency>
    implements $RoutineFrequencyCopyWith<$Res> {
  _$RoutineFrequencyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RoutineFrequency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? time = null,
  }) {
    return _then(_value.copyWith(
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EveryDayRoutineFrequencyImplCopyWith<$Res>
    implements $RoutineFrequencyCopyWith<$Res> {
  factory _$$EveryDayRoutineFrequencyImplCopyWith(
          _$EveryDayRoutineFrequencyImpl value,
          $Res Function(_$EveryDayRoutineFrequencyImpl) then) =
      __$$EveryDayRoutineFrequencyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String time});
}

/// @nodoc
class __$$EveryDayRoutineFrequencyImplCopyWithImpl<$Res>
    extends _$RoutineFrequencyCopyWithImpl<$Res, _$EveryDayRoutineFrequencyImpl>
    implements _$$EveryDayRoutineFrequencyImplCopyWith<$Res> {
  __$$EveryDayRoutineFrequencyImplCopyWithImpl(
      _$EveryDayRoutineFrequencyImpl _value,
      $Res Function(_$EveryDayRoutineFrequencyImpl) _then)
      : super(_value, _then);

  /// Create a copy of RoutineFrequency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? time = null,
  }) {
    return _then(_$EveryDayRoutineFrequencyImpl(
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EveryDayRoutineFrequencyImpl implements EveryDayRoutineFrequency {
  const _$EveryDayRoutineFrequencyImpl(
      {required this.time, final String? $type})
      : $type = $type ?? 'everyDay';

  factory _$EveryDayRoutineFrequencyImpl.fromJson(Map<String, dynamic> json) =>
      _$$EveryDayRoutineFrequencyImplFromJson(json);

  @override
  final String time;

  @JsonKey(name: 'type')
  final String $type;

  @override
  String toString() {
    return 'RoutineFrequency.everyDay(time: $time)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EveryDayRoutineFrequencyImpl &&
            (identical(other.time, time) || other.time == time));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, time);

  /// Create a copy of RoutineFrequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EveryDayRoutineFrequencyImplCopyWith<_$EveryDayRoutineFrequencyImpl>
      get copyWith => __$$EveryDayRoutineFrequencyImplCopyWithImpl<
          _$EveryDayRoutineFrequencyImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String time) everyDay,
    required TResult Function(List<int> weekDays, String time) weekdays,
    required TResult Function(
            int intervalValue, RoutineIntervalUnit unit, String time)
        custom,
  }) {
    return everyDay(time);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String time)? everyDay,
    TResult? Function(List<int> weekDays, String time)? weekdays,
    TResult? Function(int intervalValue, RoutineIntervalUnit unit, String time)?
        custom,
  }) {
    return everyDay?.call(time);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String time)? everyDay,
    TResult Function(List<int> weekDays, String time)? weekdays,
    TResult Function(int intervalValue, RoutineIntervalUnit unit, String time)?
        custom,
    required TResult orElse(),
  }) {
    if (everyDay != null) {
      return everyDay(time);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EveryDayRoutineFrequency value) everyDay,
    required TResult Function(WeekdaysRoutineFrequency value) weekdays,
    required TResult Function(CustomRoutineFrequency value) custom,
  }) {
    return everyDay(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EveryDayRoutineFrequency value)? everyDay,
    TResult? Function(WeekdaysRoutineFrequency value)? weekdays,
    TResult? Function(CustomRoutineFrequency value)? custom,
  }) {
    return everyDay?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EveryDayRoutineFrequency value)? everyDay,
    TResult Function(WeekdaysRoutineFrequency value)? weekdays,
    TResult Function(CustomRoutineFrequency value)? custom,
    required TResult orElse(),
  }) {
    if (everyDay != null) {
      return everyDay(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$EveryDayRoutineFrequencyImplToJson(
      this,
    );
  }
}

abstract class EveryDayRoutineFrequency implements RoutineFrequency {
  const factory EveryDayRoutineFrequency({required final String time}) =
      _$EveryDayRoutineFrequencyImpl;

  factory EveryDayRoutineFrequency.fromJson(Map<String, dynamic> json) =
      _$EveryDayRoutineFrequencyImpl.fromJson;

  @override
  String get time;

  /// Create a copy of RoutineFrequency
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EveryDayRoutineFrequencyImplCopyWith<_$EveryDayRoutineFrequencyImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WeekdaysRoutineFrequencyImplCopyWith<$Res>
    implements $RoutineFrequencyCopyWith<$Res> {
  factory _$$WeekdaysRoutineFrequencyImplCopyWith(
          _$WeekdaysRoutineFrequencyImpl value,
          $Res Function(_$WeekdaysRoutineFrequencyImpl) then) =
      __$$WeekdaysRoutineFrequencyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<int> weekDays, String time});
}

/// @nodoc
class __$$WeekdaysRoutineFrequencyImplCopyWithImpl<$Res>
    extends _$RoutineFrequencyCopyWithImpl<$Res, _$WeekdaysRoutineFrequencyImpl>
    implements _$$WeekdaysRoutineFrequencyImplCopyWith<$Res> {
  __$$WeekdaysRoutineFrequencyImplCopyWithImpl(
      _$WeekdaysRoutineFrequencyImpl _value,
      $Res Function(_$WeekdaysRoutineFrequencyImpl) _then)
      : super(_value, _then);

  /// Create a copy of RoutineFrequency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekDays = null,
    Object? time = null,
  }) {
    return _then(_$WeekdaysRoutineFrequencyImpl(
      weekDays: null == weekDays
          ? _value._weekDays
          : weekDays // ignore: cast_nullable_to_non_nullable
              as List<int>,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WeekdaysRoutineFrequencyImpl implements WeekdaysRoutineFrequency {
  const _$WeekdaysRoutineFrequencyImpl(
      {required final List<int> weekDays,
      required this.time,
      final String? $type})
      : _weekDays = weekDays,
        $type = $type ?? 'weekdays';

  factory _$WeekdaysRoutineFrequencyImpl.fromJson(Map<String, dynamic> json) =>
      _$$WeekdaysRoutineFrequencyImplFromJson(json);

  final List<int> _weekDays;
  @override
  List<int> get weekDays {
    if (_weekDays is EqualUnmodifiableListView) return _weekDays;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_weekDays);
  }

// 1=Monday, 7=Sunday (ISO 8601)
  @override
  final String time;

  @JsonKey(name: 'type')
  final String $type;

  @override
  String toString() {
    return 'RoutineFrequency.weekdays(weekDays: $weekDays, time: $time)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WeekdaysRoutineFrequencyImpl &&
            const DeepCollectionEquality().equals(other._weekDays, _weekDays) &&
            (identical(other.time, time) || other.time == time));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_weekDays), time);

  /// Create a copy of RoutineFrequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WeekdaysRoutineFrequencyImplCopyWith<_$WeekdaysRoutineFrequencyImpl>
      get copyWith => __$$WeekdaysRoutineFrequencyImplCopyWithImpl<
          _$WeekdaysRoutineFrequencyImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String time) everyDay,
    required TResult Function(List<int> weekDays, String time) weekdays,
    required TResult Function(
            int intervalValue, RoutineIntervalUnit unit, String time)
        custom,
  }) {
    return weekdays(weekDays, time);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String time)? everyDay,
    TResult? Function(List<int> weekDays, String time)? weekdays,
    TResult? Function(int intervalValue, RoutineIntervalUnit unit, String time)?
        custom,
  }) {
    return weekdays?.call(weekDays, time);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String time)? everyDay,
    TResult Function(List<int> weekDays, String time)? weekdays,
    TResult Function(int intervalValue, RoutineIntervalUnit unit, String time)?
        custom,
    required TResult orElse(),
  }) {
    if (weekdays != null) {
      return weekdays(weekDays, time);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EveryDayRoutineFrequency value) everyDay,
    required TResult Function(WeekdaysRoutineFrequency value) weekdays,
    required TResult Function(CustomRoutineFrequency value) custom,
  }) {
    return weekdays(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EveryDayRoutineFrequency value)? everyDay,
    TResult? Function(WeekdaysRoutineFrequency value)? weekdays,
    TResult? Function(CustomRoutineFrequency value)? custom,
  }) {
    return weekdays?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EveryDayRoutineFrequency value)? everyDay,
    TResult Function(WeekdaysRoutineFrequency value)? weekdays,
    TResult Function(CustomRoutineFrequency value)? custom,
    required TResult orElse(),
  }) {
    if (weekdays != null) {
      return weekdays(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WeekdaysRoutineFrequencyImplToJson(
      this,
    );
  }
}

abstract class WeekdaysRoutineFrequency implements RoutineFrequency {
  const factory WeekdaysRoutineFrequency(
      {required final List<int> weekDays,
      required final String time}) = _$WeekdaysRoutineFrequencyImpl;

  factory WeekdaysRoutineFrequency.fromJson(Map<String, dynamic> json) =
      _$WeekdaysRoutineFrequencyImpl.fromJson;

  List<int> get weekDays; // 1=Monday, 7=Sunday (ISO 8601)
  @override
  String get time;

  /// Create a copy of RoutineFrequency
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WeekdaysRoutineFrequencyImplCopyWith<_$WeekdaysRoutineFrequencyImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CustomRoutineFrequencyImplCopyWith<$Res>
    implements $RoutineFrequencyCopyWith<$Res> {
  factory _$$CustomRoutineFrequencyImplCopyWith(
          _$CustomRoutineFrequencyImpl value,
          $Res Function(_$CustomRoutineFrequencyImpl) then) =
      __$$CustomRoutineFrequencyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int intervalValue, RoutineIntervalUnit unit, String time});
}

/// @nodoc
class __$$CustomRoutineFrequencyImplCopyWithImpl<$Res>
    extends _$RoutineFrequencyCopyWithImpl<$Res, _$CustomRoutineFrequencyImpl>
    implements _$$CustomRoutineFrequencyImplCopyWith<$Res> {
  __$$CustomRoutineFrequencyImplCopyWithImpl(
      _$CustomRoutineFrequencyImpl _value,
      $Res Function(_$CustomRoutineFrequencyImpl) _then)
      : super(_value, _then);

  /// Create a copy of RoutineFrequency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? intervalValue = null,
    Object? unit = null,
    Object? time = null,
  }) {
    return _then(_$CustomRoutineFrequencyImpl(
      intervalValue: null == intervalValue
          ? _value.intervalValue
          : intervalValue // ignore: cast_nullable_to_non_nullable
              as int,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as RoutineIntervalUnit,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CustomRoutineFrequencyImpl implements CustomRoutineFrequency {
  const _$CustomRoutineFrequencyImpl(
      {required this.intervalValue,
      required this.unit,
      required this.time,
      final String? $type})
      : $type = $type ?? 'custom';

  factory _$CustomRoutineFrequencyImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomRoutineFrequencyImplFromJson(json);

  @override
  final int intervalValue;
  @override
  final RoutineIntervalUnit unit;
  @override
  final String time;

  @JsonKey(name: 'type')
  final String $type;

  @override
  String toString() {
    return 'RoutineFrequency.custom(intervalValue: $intervalValue, unit: $unit, time: $time)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomRoutineFrequencyImpl &&
            (identical(other.intervalValue, intervalValue) ||
                other.intervalValue == intervalValue) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.time, time) || other.time == time));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, intervalValue, unit, time);

  /// Create a copy of RoutineFrequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomRoutineFrequencyImplCopyWith<_$CustomRoutineFrequencyImpl>
      get copyWith => __$$CustomRoutineFrequencyImplCopyWithImpl<
          _$CustomRoutineFrequencyImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String time) everyDay,
    required TResult Function(List<int> weekDays, String time) weekdays,
    required TResult Function(
            int intervalValue, RoutineIntervalUnit unit, String time)
        custom,
  }) {
    return custom(intervalValue, unit, time);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String time)? everyDay,
    TResult? Function(List<int> weekDays, String time)? weekdays,
    TResult? Function(int intervalValue, RoutineIntervalUnit unit, String time)?
        custom,
  }) {
    return custom?.call(intervalValue, unit, time);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String time)? everyDay,
    TResult Function(List<int> weekDays, String time)? weekdays,
    TResult Function(int intervalValue, RoutineIntervalUnit unit, String time)?
        custom,
    required TResult orElse(),
  }) {
    if (custom != null) {
      return custom(intervalValue, unit, time);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EveryDayRoutineFrequency value) everyDay,
    required TResult Function(WeekdaysRoutineFrequency value) weekdays,
    required TResult Function(CustomRoutineFrequency value) custom,
  }) {
    return custom(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EveryDayRoutineFrequency value)? everyDay,
    TResult? Function(WeekdaysRoutineFrequency value)? weekdays,
    TResult? Function(CustomRoutineFrequency value)? custom,
  }) {
    return custom?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EveryDayRoutineFrequency value)? everyDay,
    TResult Function(WeekdaysRoutineFrequency value)? weekdays,
    TResult Function(CustomRoutineFrequency value)? custom,
    required TResult orElse(),
  }) {
    if (custom != null) {
      return custom(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$CustomRoutineFrequencyImplToJson(
      this,
    );
  }
}

abstract class CustomRoutineFrequency implements RoutineFrequency {
  const factory CustomRoutineFrequency(
      {required final int intervalValue,
      required final RoutineIntervalUnit unit,
      required final String time}) = _$CustomRoutineFrequencyImpl;

  factory CustomRoutineFrequency.fromJson(Map<String, dynamic> json) =
      _$CustomRoutineFrequencyImpl.fromJson;

  int get intervalValue;
  RoutineIntervalUnit get unit;
  @override
  String get time;

  /// Create a copy of RoutineFrequency
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomRoutineFrequencyImplCopyWith<_$CustomRoutineFrequencyImpl>
      get copyWith => throw _privateConstructorUsedError;
}

RoutineStep _$RoutineStepFromJson(Map<String, dynamic> json) {
  return _RoutineStep.fromJson(json);
}

/// @nodoc
mixin _$RoutineStep {
  String get description => throw _privateConstructorUsedError;
  String? get iconName => throw _privateConstructorUsedError;

  /// Serializes this RoutineStep to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RoutineStep
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RoutineStepCopyWith<RoutineStep> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoutineStepCopyWith<$Res> {
  factory $RoutineStepCopyWith(
          RoutineStep value, $Res Function(RoutineStep) then) =
      _$RoutineStepCopyWithImpl<$Res, RoutineStep>;
  @useResult
  $Res call({String description, String? iconName});
}

/// @nodoc
class _$RoutineStepCopyWithImpl<$Res, $Val extends RoutineStep>
    implements $RoutineStepCopyWith<$Res> {
  _$RoutineStepCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RoutineStep
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
    Object? iconName = freezed,
  }) {
    return _then(_value.copyWith(
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      iconName: freezed == iconName
          ? _value.iconName
          : iconName // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoutineStepImplCopyWith<$Res>
    implements $RoutineStepCopyWith<$Res> {
  factory _$$RoutineStepImplCopyWith(
          _$RoutineStepImpl value, $Res Function(_$RoutineStepImpl) then) =
      __$$RoutineStepImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String description, String? iconName});
}

/// @nodoc
class __$$RoutineStepImplCopyWithImpl<$Res>
    extends _$RoutineStepCopyWithImpl<$Res, _$RoutineStepImpl>
    implements _$$RoutineStepImplCopyWith<$Res> {
  __$$RoutineStepImplCopyWithImpl(
      _$RoutineStepImpl _value, $Res Function(_$RoutineStepImpl) _then)
      : super(_value, _then);

  /// Create a copy of RoutineStep
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = null,
    Object? iconName = freezed,
  }) {
    return _then(_$RoutineStepImpl(
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      iconName: freezed == iconName
          ? _value.iconName
          : iconName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoutineStepImpl implements _RoutineStep {
  const _$RoutineStepImpl({required this.description, this.iconName});

  factory _$RoutineStepImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoutineStepImplFromJson(json);

  @override
  final String description;
  @override
  final String? iconName;

  @override
  String toString() {
    return 'RoutineStep(description: $description, iconName: $iconName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoutineStepImpl &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.iconName, iconName) ||
                other.iconName == iconName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, description, iconName);

  /// Create a copy of RoutineStep
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RoutineStepImplCopyWith<_$RoutineStepImpl> get copyWith =>
      __$$RoutineStepImplCopyWithImpl<_$RoutineStepImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoutineStepImplToJson(
      this,
    );
  }
}

abstract class _RoutineStep implements RoutineStep {
  const factory _RoutineStep(
      {required final String description,
      final String? iconName}) = _$RoutineStepImpl;

  factory _RoutineStep.fromJson(Map<String, dynamic> json) =
      _$RoutineStepImpl.fromJson;

  @override
  String get description;
  @override
  String? get iconName;

  /// Create a copy of RoutineStep
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RoutineStepImplCopyWith<_$RoutineStepImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Routine _$RoutineFromJson(Map<String, dynamic> json) {
  return _Routine.fromJson(json);
}

/// @nodoc
mixin _$Routine {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get patientId => throw _privateConstructorUsedError; // Main details
  String get title => throw _privateConstructorUsedError;
  String? get goal => throw _privateConstructorUsedError;
  RoutineCategory get category =>
      throw _privateConstructorUsedError; // Routine structure
  List<RoutineStep> get steps =>
      throw _privateConstructorUsedError; // Scheduling
  RoutineFrequency get frequency => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp get createdAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp get startDate => throw _privateConstructorUsedError;
  String get timeZone =>
      throw _privateConstructorUsedError; // IANA timezone (e.g., "Europe/Lisbon")
  @TimestampConverter()
  Timestamp? get occurrencesGeneratedUntil =>
      throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp? get endDate =>
      throw _privateConstructorUsedError; // People and reinforcement
  List<String> get participants => throw _privateConstructorUsedError;
  String? get positiveReinforcement =>
      throw _privateConstructorUsedError; // Optional fields
  int get reminderMinutesBefore => throw _privateConstructorUsedError;
  bool get useAlarm => throw _privateConstructorUsedError; // Metadata
  String get createdBy => throw _privateConstructorUsedError;

  /// Serializes this Routine to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Routine
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RoutineCopyWith<Routine> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoutineCopyWith<$Res> {
  factory $RoutineCopyWith(Routine value, $Res Function(Routine) then) =
      _$RoutineCopyWithImpl<$Res, Routine>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String groupId,
      String patientId,
      String title,
      String? goal,
      RoutineCategory category,
      List<RoutineStep> steps,
      RoutineFrequency frequency,
      bool isActive,
      @TimestampConverter() Timestamp createdAt,
      @TimestampConverter() Timestamp startDate,
      String timeZone,
      @TimestampConverter() Timestamp? occurrencesGeneratedUntil,
      @TimestampConverter() Timestamp? endDate,
      List<String> participants,
      String? positiveReinforcement,
      int reminderMinutesBefore,
      bool useAlarm,
      String createdBy});

  $RoutineFrequencyCopyWith<$Res> get frequency;
}

/// @nodoc
class _$RoutineCopyWithImpl<$Res, $Val extends Routine>
    implements $RoutineCopyWith<$Res> {
  _$RoutineCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Routine
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? groupId = null,
    Object? patientId = null,
    Object? title = null,
    Object? goal = freezed,
    Object? category = null,
    Object? steps = null,
    Object? frequency = null,
    Object? isActive = null,
    Object? createdAt = null,
    Object? startDate = null,
    Object? timeZone = null,
    Object? occurrencesGeneratedUntil = freezed,
    Object? endDate = freezed,
    Object? participants = null,
    Object? positiveReinforcement = freezed,
    Object? reminderMinutesBefore = null,
    Object? useAlarm = null,
    Object? createdBy = null,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      patientId: null == patientId
          ? _value.patientId
          : patientId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      goal: freezed == goal
          ? _value.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as String?,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as RoutineCategory,
      steps: null == steps
          ? _value.steps
          : steps // ignore: cast_nullable_to_non_nullable
              as List<RoutineStep>,
      frequency: null == frequency
          ? _value.frequency
          : frequency // ignore: cast_nullable_to_non_nullable
              as RoutineFrequency,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      timeZone: null == timeZone
          ? _value.timeZone
          : timeZone // ignore: cast_nullable_to_non_nullable
              as String,
      occurrencesGeneratedUntil: freezed == occurrencesGeneratedUntil
          ? _value.occurrencesGeneratedUntil
          : occurrencesGeneratedUntil // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
      participants: null == participants
          ? _value.participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<String>,
      positiveReinforcement: freezed == positiveReinforcement
          ? _value.positiveReinforcement
          : positiveReinforcement // ignore: cast_nullable_to_non_nullable
              as String?,
      reminderMinutesBefore: null == reminderMinutesBefore
          ? _value.reminderMinutesBefore
          : reminderMinutesBefore // ignore: cast_nullable_to_non_nullable
              as int,
      useAlarm: null == useAlarm
          ? _value.useAlarm
          : useAlarm // ignore: cast_nullable_to_non_nullable
              as bool,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  /// Create a copy of Routine
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RoutineFrequencyCopyWith<$Res> get frequency {
    return $RoutineFrequencyCopyWith<$Res>(_value.frequency, (value) {
      return _then(_value.copyWith(frequency: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RoutineImplCopyWith<$Res> implements $RoutineCopyWith<$Res> {
  factory _$$RoutineImplCopyWith(
          _$RoutineImpl value, $Res Function(_$RoutineImpl) then) =
      __$$RoutineImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String groupId,
      String patientId,
      String title,
      String? goal,
      RoutineCategory category,
      List<RoutineStep> steps,
      RoutineFrequency frequency,
      bool isActive,
      @TimestampConverter() Timestamp createdAt,
      @TimestampConverter() Timestamp startDate,
      String timeZone,
      @TimestampConverter() Timestamp? occurrencesGeneratedUntil,
      @TimestampConverter() Timestamp? endDate,
      List<String> participants,
      String? positiveReinforcement,
      int reminderMinutesBefore,
      bool useAlarm,
      String createdBy});

  @override
  $RoutineFrequencyCopyWith<$Res> get frequency;
}

/// @nodoc
class __$$RoutineImplCopyWithImpl<$Res>
    extends _$RoutineCopyWithImpl<$Res, _$RoutineImpl>
    implements _$$RoutineImplCopyWith<$Res> {
  __$$RoutineImplCopyWithImpl(
      _$RoutineImpl _value, $Res Function(_$RoutineImpl) _then)
      : super(_value, _then);

  /// Create a copy of Routine
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? groupId = null,
    Object? patientId = null,
    Object? title = null,
    Object? goal = freezed,
    Object? category = null,
    Object? steps = null,
    Object? frequency = null,
    Object? isActive = null,
    Object? createdAt = null,
    Object? startDate = null,
    Object? timeZone = null,
    Object? occurrencesGeneratedUntil = freezed,
    Object? endDate = freezed,
    Object? participants = null,
    Object? positiveReinforcement = freezed,
    Object? reminderMinutesBefore = null,
    Object? useAlarm = null,
    Object? createdBy = null,
  }) {
    return _then(_$RoutineImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      patientId: null == patientId
          ? _value.patientId
          : patientId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      goal: freezed == goal
          ? _value.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as String?,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as RoutineCategory,
      steps: null == steps
          ? _value._steps
          : steps // ignore: cast_nullable_to_non_nullable
              as List<RoutineStep>,
      frequency: null == frequency
          ? _value.frequency
          : frequency // ignore: cast_nullable_to_non_nullable
              as RoutineFrequency,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      timeZone: null == timeZone
          ? _value.timeZone
          : timeZone // ignore: cast_nullable_to_non_nullable
              as String,
      occurrencesGeneratedUntil: freezed == occurrencesGeneratedUntil
          ? _value.occurrencesGeneratedUntil
          : occurrencesGeneratedUntil // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
      participants: null == participants
          ? _value._participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<String>,
      positiveReinforcement: freezed == positiveReinforcement
          ? _value.positiveReinforcement
          : positiveReinforcement // ignore: cast_nullable_to_non_nullable
              as String?,
      reminderMinutesBefore: null == reminderMinutesBefore
          ? _value.reminderMinutesBefore
          : reminderMinutesBefore // ignore: cast_nullable_to_non_nullable
              as int,
      useAlarm: null == useAlarm
          ? _value.useAlarm
          : useAlarm // ignore: cast_nullable_to_non_nullable
              as bool,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoutineImpl implements _Routine {
  const _$RoutineImpl(
      {@JsonKey(name: 'id') this.id,
      required this.groupId,
      required this.patientId,
      required this.title,
      this.goal,
      this.category = RoutineCategory.personalCare,
      final List<RoutineStep> steps = const [],
      required this.frequency,
      this.isActive = true,
      @TimestampConverter() required this.createdAt,
      @TimestampConverter() required this.startDate,
      required this.timeZone,
      @TimestampConverter() this.occurrencesGeneratedUntil,
      @TimestampConverter() this.endDate,
      final List<String> participants = const [],
      this.positiveReinforcement,
      this.reminderMinutesBefore = 15,
      this.useAlarm = false,
      required this.createdBy})
      : _steps = steps,
        _participants = participants;

  factory _$RoutineImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoutineImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  final String groupId;
  @override
  final String patientId;
// Main details
  @override
  final String title;
  @override
  final String? goal;
  @override
  @JsonKey()
  final RoutineCategory category;
// Routine structure
  final List<RoutineStep> _steps;
// Routine structure
  @override
  @JsonKey()
  List<RoutineStep> get steps {
    if (_steps is EqualUnmodifiableListView) return _steps;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_steps);
  }

// Scheduling
  @override
  final RoutineFrequency frequency;
  @override
  @JsonKey()
  final bool isActive;
  @override
  @TimestampConverter()
  final Timestamp createdAt;
  @override
  @TimestampConverter()
  final Timestamp startDate;
  @override
  final String timeZone;
// IANA timezone (e.g., "Europe/Lisbon")
  @override
  @TimestampConverter()
  final Timestamp? occurrencesGeneratedUntil;
  @override
  @TimestampConverter()
  final Timestamp? endDate;
// People and reinforcement
  final List<String> _participants;
// People and reinforcement
  @override
  @JsonKey()
  List<String> get participants {
    if (_participants is EqualUnmodifiableListView) return _participants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_participants);
  }

  @override
  final String? positiveReinforcement;
// Optional fields
  @override
  @JsonKey()
  final int reminderMinutesBefore;
  @override
  @JsonKey()
  final bool useAlarm;
// Metadata
  @override
  final String createdBy;

  @override
  String toString() {
    return 'Routine(id: $id, groupId: $groupId, patientId: $patientId, title: $title, goal: $goal, category: $category, steps: $steps, frequency: $frequency, isActive: $isActive, createdAt: $createdAt, startDate: $startDate, timeZone: $timeZone, occurrencesGeneratedUntil: $occurrencesGeneratedUntil, endDate: $endDate, participants: $participants, positiveReinforcement: $positiveReinforcement, reminderMinutesBefore: $reminderMinutesBefore, useAlarm: $useAlarm, createdBy: $createdBy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoutineImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.patientId, patientId) ||
                other.patientId == patientId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality().equals(other._steps, _steps) &&
            (identical(other.frequency, frequency) ||
                other.frequency == frequency) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.timeZone, timeZone) ||
                other.timeZone == timeZone) &&
            (identical(other.occurrencesGeneratedUntil,
                    occurrencesGeneratedUntil) ||
                other.occurrencesGeneratedUntil == occurrencesGeneratedUntil) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            const DeepCollectionEquality()
                .equals(other._participants, _participants) &&
            (identical(other.positiveReinforcement, positiveReinforcement) ||
                other.positiveReinforcement == positiveReinforcement) &&
            (identical(other.reminderMinutesBefore, reminderMinutesBefore) ||
                other.reminderMinutesBefore == reminderMinutesBefore) &&
            (identical(other.useAlarm, useAlarm) ||
                other.useAlarm == useAlarm) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        groupId,
        patientId,
        title,
        goal,
        category,
        const DeepCollectionEquality().hash(_steps),
        frequency,
        isActive,
        createdAt,
        startDate,
        timeZone,
        occurrencesGeneratedUntil,
        endDate,
        const DeepCollectionEquality().hash(_participants),
        positiveReinforcement,
        reminderMinutesBefore,
        useAlarm,
        createdBy
      ]);

  /// Create a copy of Routine
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RoutineImplCopyWith<_$RoutineImpl> get copyWith =>
      __$$RoutineImplCopyWithImpl<_$RoutineImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoutineImplToJson(
      this,
    );
  }
}

abstract class _Routine implements Routine {
  const factory _Routine(
      {@JsonKey(name: 'id') final String? id,
      required final String groupId,
      required final String patientId,
      required final String title,
      final String? goal,
      final RoutineCategory category,
      final List<RoutineStep> steps,
      required final RoutineFrequency frequency,
      final bool isActive,
      @TimestampConverter() required final Timestamp createdAt,
      @TimestampConverter() required final Timestamp startDate,
      required final String timeZone,
      @TimestampConverter() final Timestamp? occurrencesGeneratedUntil,
      @TimestampConverter() final Timestamp? endDate,
      final List<String> participants,
      final String? positiveReinforcement,
      final int reminderMinutesBefore,
      final bool useAlarm,
      required final String createdBy}) = _$RoutineImpl;

  factory _Routine.fromJson(Map<String, dynamic> json) = _$RoutineImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String? get id;
  @override
  String get groupId;
  @override
  String get patientId; // Main details
  @override
  String get title;
  @override
  String? get goal;
  @override
  RoutineCategory get category; // Routine structure
  @override
  List<RoutineStep> get steps; // Scheduling
  @override
  RoutineFrequency get frequency;
  @override
  bool get isActive;
  @override
  @TimestampConverter()
  Timestamp get createdAt;
  @override
  @TimestampConverter()
  Timestamp get startDate;
  @override
  String get timeZone; // IANA timezone (e.g., "Europe/Lisbon")
  @override
  @TimestampConverter()
  Timestamp? get occurrencesGeneratedUntil;
  @override
  @TimestampConverter()
  Timestamp? get endDate; // People and reinforcement
  @override
  List<String> get participants;
  @override
  String? get positiveReinforcement; // Optional fields
  @override
  int get reminderMinutesBefore;
  @override
  bool get useAlarm; // Metadata
  @override
  String get createdBy;

  /// Create a copy of Routine
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RoutineImplCopyWith<_$RoutineImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
