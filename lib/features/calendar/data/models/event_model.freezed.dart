// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EventFrequency _$EventFrequencyFromJson(Map<String, dynamic> json) {
  switch (json['type']) {
    case 'allDay':
      return AllDayFrequency.fromJson(json);
    case 'everyDay':
      return EveryDayEventFrequency.fromJson(json);
    case 'weekdays':
      return WeekdaysFrequency.fromJson(json);
    case 'custom':
      return CustomEventFrequency.fromJson(json);

    default:
      throw CheckedFromJsonException(json, 'type', 'EventFrequency',
          'Invalid union type "${json['type']}"!');
  }
}

/// @nodoc
mixin _$EventFrequency {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DateTime startDate, DateTime? endDate) allDay,
    required TResult Function(String time) everyDay,
    required TResult Function(List<int> weekDays, String time) weekdays,
    required TResult Function(
            int intervalValue, EventIntervalUnit unit, String time)
        custom,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DateTime startDate, DateTime? endDate)? allDay,
    TResult? Function(String time)? everyDay,
    TResult? Function(List<int> weekDays, String time)? weekdays,
    TResult? Function(int intervalValue, EventIntervalUnit unit, String time)?
        custom,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DateTime startDate, DateTime? endDate)? allDay,
    TResult Function(String time)? everyDay,
    TResult Function(List<int> weekDays, String time)? weekdays,
    TResult Function(int intervalValue, EventIntervalUnit unit, String time)?
        custom,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AllDayFrequency value) allDay,
    required TResult Function(EveryDayEventFrequency value) everyDay,
    required TResult Function(WeekdaysFrequency value) weekdays,
    required TResult Function(CustomEventFrequency value) custom,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AllDayFrequency value)? allDay,
    TResult? Function(EveryDayEventFrequency value)? everyDay,
    TResult? Function(WeekdaysFrequency value)? weekdays,
    TResult? Function(CustomEventFrequency value)? custom,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AllDayFrequency value)? allDay,
    TResult Function(EveryDayEventFrequency value)? everyDay,
    TResult Function(WeekdaysFrequency value)? weekdays,
    TResult Function(CustomEventFrequency value)? custom,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Serializes this EventFrequency to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventFrequencyCopyWith<$Res> {
  factory $EventFrequencyCopyWith(
          EventFrequency value, $Res Function(EventFrequency) then) =
      _$EventFrequencyCopyWithImpl<$Res, EventFrequency>;
}

/// @nodoc
class _$EventFrequencyCopyWithImpl<$Res, $Val extends EventFrequency>
    implements $EventFrequencyCopyWith<$Res> {
  _$EventFrequencyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EventFrequency
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$AllDayFrequencyImplCopyWith<$Res> {
  factory _$$AllDayFrequencyImplCopyWith(_$AllDayFrequencyImpl value,
          $Res Function(_$AllDayFrequencyImpl) then) =
      __$$AllDayFrequencyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({DateTime startDate, DateTime? endDate});
}

/// @nodoc
class __$$AllDayFrequencyImplCopyWithImpl<$Res>
    extends _$EventFrequencyCopyWithImpl<$Res, _$AllDayFrequencyImpl>
    implements _$$AllDayFrequencyImplCopyWith<$Res> {
  __$$AllDayFrequencyImplCopyWithImpl(
      _$AllDayFrequencyImpl _value, $Res Function(_$AllDayFrequencyImpl) _then)
      : super(_value, _then);

  /// Create a copy of EventFrequency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startDate = null,
    Object? endDate = freezed,
  }) {
    return _then(_$AllDayFrequencyImpl(
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AllDayFrequencyImpl implements AllDayFrequency {
  const _$AllDayFrequencyImpl(
      {required this.startDate, this.endDate, final String? $type})
      : $type = $type ?? 'allDay';

  factory _$AllDayFrequencyImpl.fromJson(Map<String, dynamic> json) =>
      _$$AllDayFrequencyImplFromJson(json);

  @override
  final DateTime startDate;
  @override
  final DateTime? endDate;

  @JsonKey(name: 'type')
  final String $type;

  @override
  String toString() {
    return 'EventFrequency.allDay(startDate: $startDate, endDate: $endDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AllDayFrequencyImpl &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, startDate, endDate);

  /// Create a copy of EventFrequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AllDayFrequencyImplCopyWith<_$AllDayFrequencyImpl> get copyWith =>
      __$$AllDayFrequencyImplCopyWithImpl<_$AllDayFrequencyImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DateTime startDate, DateTime? endDate) allDay,
    required TResult Function(String time) everyDay,
    required TResult Function(List<int> weekDays, String time) weekdays,
    required TResult Function(
            int intervalValue, EventIntervalUnit unit, String time)
        custom,
  }) {
    return allDay(startDate, endDate);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DateTime startDate, DateTime? endDate)? allDay,
    TResult? Function(String time)? everyDay,
    TResult? Function(List<int> weekDays, String time)? weekdays,
    TResult? Function(int intervalValue, EventIntervalUnit unit, String time)?
        custom,
  }) {
    return allDay?.call(startDate, endDate);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DateTime startDate, DateTime? endDate)? allDay,
    TResult Function(String time)? everyDay,
    TResult Function(List<int> weekDays, String time)? weekdays,
    TResult Function(int intervalValue, EventIntervalUnit unit, String time)?
        custom,
    required TResult orElse(),
  }) {
    if (allDay != null) {
      return allDay(startDate, endDate);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AllDayFrequency value) allDay,
    required TResult Function(EveryDayEventFrequency value) everyDay,
    required TResult Function(WeekdaysFrequency value) weekdays,
    required TResult Function(CustomEventFrequency value) custom,
  }) {
    return allDay(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AllDayFrequency value)? allDay,
    TResult? Function(EveryDayEventFrequency value)? everyDay,
    TResult? Function(WeekdaysFrequency value)? weekdays,
    TResult? Function(CustomEventFrequency value)? custom,
  }) {
    return allDay?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AllDayFrequency value)? allDay,
    TResult Function(EveryDayEventFrequency value)? everyDay,
    TResult Function(WeekdaysFrequency value)? weekdays,
    TResult Function(CustomEventFrequency value)? custom,
    required TResult orElse(),
  }) {
    if (allDay != null) {
      return allDay(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$AllDayFrequencyImplToJson(
      this,
    );
  }
}

abstract class AllDayFrequency implements EventFrequency {
  const factory AllDayFrequency(
      {required final DateTime startDate,
      final DateTime? endDate}) = _$AllDayFrequencyImpl;

  factory AllDayFrequency.fromJson(Map<String, dynamic> json) =
      _$AllDayFrequencyImpl.fromJson;

  DateTime get startDate;
  DateTime? get endDate;

  /// Create a copy of EventFrequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AllDayFrequencyImplCopyWith<_$AllDayFrequencyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$EveryDayEventFrequencyImplCopyWith<$Res> {
  factory _$$EveryDayEventFrequencyImplCopyWith(
          _$EveryDayEventFrequencyImpl value,
          $Res Function(_$EveryDayEventFrequencyImpl) then) =
      __$$EveryDayEventFrequencyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String time});
}

/// @nodoc
class __$$EveryDayEventFrequencyImplCopyWithImpl<$Res>
    extends _$EventFrequencyCopyWithImpl<$Res, _$EveryDayEventFrequencyImpl>
    implements _$$EveryDayEventFrequencyImplCopyWith<$Res> {
  __$$EveryDayEventFrequencyImplCopyWithImpl(
      _$EveryDayEventFrequencyImpl _value,
      $Res Function(_$EveryDayEventFrequencyImpl) _then)
      : super(_value, _then);

  /// Create a copy of EventFrequency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? time = null,
  }) {
    return _then(_$EveryDayEventFrequencyImpl(
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EveryDayEventFrequencyImpl implements EveryDayEventFrequency {
  const _$EveryDayEventFrequencyImpl({required this.time, final String? $type})
      : $type = $type ?? 'everyDay';

  factory _$EveryDayEventFrequencyImpl.fromJson(Map<String, dynamic> json) =>
      _$$EveryDayEventFrequencyImplFromJson(json);

  @override
  final String time;

  @JsonKey(name: 'type')
  final String $type;

  @override
  String toString() {
    return 'EventFrequency.everyDay(time: $time)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EveryDayEventFrequencyImpl &&
            (identical(other.time, time) || other.time == time));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, time);

  /// Create a copy of EventFrequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EveryDayEventFrequencyImplCopyWith<_$EveryDayEventFrequencyImpl>
      get copyWith => __$$EveryDayEventFrequencyImplCopyWithImpl<
          _$EveryDayEventFrequencyImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DateTime startDate, DateTime? endDate) allDay,
    required TResult Function(String time) everyDay,
    required TResult Function(List<int> weekDays, String time) weekdays,
    required TResult Function(
            int intervalValue, EventIntervalUnit unit, String time)
        custom,
  }) {
    return everyDay(time);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DateTime startDate, DateTime? endDate)? allDay,
    TResult? Function(String time)? everyDay,
    TResult? Function(List<int> weekDays, String time)? weekdays,
    TResult? Function(int intervalValue, EventIntervalUnit unit, String time)?
        custom,
  }) {
    return everyDay?.call(time);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DateTime startDate, DateTime? endDate)? allDay,
    TResult Function(String time)? everyDay,
    TResult Function(List<int> weekDays, String time)? weekdays,
    TResult Function(int intervalValue, EventIntervalUnit unit, String time)?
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
    required TResult Function(AllDayFrequency value) allDay,
    required TResult Function(EveryDayEventFrequency value) everyDay,
    required TResult Function(WeekdaysFrequency value) weekdays,
    required TResult Function(CustomEventFrequency value) custom,
  }) {
    return everyDay(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AllDayFrequency value)? allDay,
    TResult? Function(EveryDayEventFrequency value)? everyDay,
    TResult? Function(WeekdaysFrequency value)? weekdays,
    TResult? Function(CustomEventFrequency value)? custom,
  }) {
    return everyDay?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AllDayFrequency value)? allDay,
    TResult Function(EveryDayEventFrequency value)? everyDay,
    TResult Function(WeekdaysFrequency value)? weekdays,
    TResult Function(CustomEventFrequency value)? custom,
    required TResult orElse(),
  }) {
    if (everyDay != null) {
      return everyDay(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$EveryDayEventFrequencyImplToJson(
      this,
    );
  }
}

abstract class EveryDayEventFrequency implements EventFrequency {
  const factory EveryDayEventFrequency({required final String time}) =
      _$EveryDayEventFrequencyImpl;

  factory EveryDayEventFrequency.fromJson(Map<String, dynamic> json) =
      _$EveryDayEventFrequencyImpl.fromJson;

  String get time;

  /// Create a copy of EventFrequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EveryDayEventFrequencyImplCopyWith<_$EveryDayEventFrequencyImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WeekdaysFrequencyImplCopyWith<$Res> {
  factory _$$WeekdaysFrequencyImplCopyWith(_$WeekdaysFrequencyImpl value,
          $Res Function(_$WeekdaysFrequencyImpl) then) =
      __$$WeekdaysFrequencyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<int> weekDays, String time});
}

/// @nodoc
class __$$WeekdaysFrequencyImplCopyWithImpl<$Res>
    extends _$EventFrequencyCopyWithImpl<$Res, _$WeekdaysFrequencyImpl>
    implements _$$WeekdaysFrequencyImplCopyWith<$Res> {
  __$$WeekdaysFrequencyImplCopyWithImpl(_$WeekdaysFrequencyImpl _value,
      $Res Function(_$WeekdaysFrequencyImpl) _then)
      : super(_value, _then);

  /// Create a copy of EventFrequency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekDays = null,
    Object? time = null,
  }) {
    return _then(_$WeekdaysFrequencyImpl(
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
class _$WeekdaysFrequencyImpl implements WeekdaysFrequency {
  const _$WeekdaysFrequencyImpl(
      {required final List<int> weekDays,
      required this.time,
      final String? $type})
      : _weekDays = weekDays,
        $type = $type ?? 'weekdays';

  factory _$WeekdaysFrequencyImpl.fromJson(Map<String, dynamic> json) =>
      _$$WeekdaysFrequencyImplFromJson(json);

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
    return 'EventFrequency.weekdays(weekDays: $weekDays, time: $time)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WeekdaysFrequencyImpl &&
            const DeepCollectionEquality().equals(other._weekDays, _weekDays) &&
            (identical(other.time, time) || other.time == time));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_weekDays), time);

  /// Create a copy of EventFrequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WeekdaysFrequencyImplCopyWith<_$WeekdaysFrequencyImpl> get copyWith =>
      __$$WeekdaysFrequencyImplCopyWithImpl<_$WeekdaysFrequencyImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DateTime startDate, DateTime? endDate) allDay,
    required TResult Function(String time) everyDay,
    required TResult Function(List<int> weekDays, String time) weekdays,
    required TResult Function(
            int intervalValue, EventIntervalUnit unit, String time)
        custom,
  }) {
    return weekdays(weekDays, time);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DateTime startDate, DateTime? endDate)? allDay,
    TResult? Function(String time)? everyDay,
    TResult? Function(List<int> weekDays, String time)? weekdays,
    TResult? Function(int intervalValue, EventIntervalUnit unit, String time)?
        custom,
  }) {
    return weekdays?.call(weekDays, time);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DateTime startDate, DateTime? endDate)? allDay,
    TResult Function(String time)? everyDay,
    TResult Function(List<int> weekDays, String time)? weekdays,
    TResult Function(int intervalValue, EventIntervalUnit unit, String time)?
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
    required TResult Function(AllDayFrequency value) allDay,
    required TResult Function(EveryDayEventFrequency value) everyDay,
    required TResult Function(WeekdaysFrequency value) weekdays,
    required TResult Function(CustomEventFrequency value) custom,
  }) {
    return weekdays(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AllDayFrequency value)? allDay,
    TResult? Function(EveryDayEventFrequency value)? everyDay,
    TResult? Function(WeekdaysFrequency value)? weekdays,
    TResult? Function(CustomEventFrequency value)? custom,
  }) {
    return weekdays?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AllDayFrequency value)? allDay,
    TResult Function(EveryDayEventFrequency value)? everyDay,
    TResult Function(WeekdaysFrequency value)? weekdays,
    TResult Function(CustomEventFrequency value)? custom,
    required TResult orElse(),
  }) {
    if (weekdays != null) {
      return weekdays(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$WeekdaysFrequencyImplToJson(
      this,
    );
  }
}

abstract class WeekdaysFrequency implements EventFrequency {
  const factory WeekdaysFrequency(
      {required final List<int> weekDays,
      required final String time}) = _$WeekdaysFrequencyImpl;

  factory WeekdaysFrequency.fromJson(Map<String, dynamic> json) =
      _$WeekdaysFrequencyImpl.fromJson;

  List<int> get weekDays; // 1=Monday, 7=Sunday (ISO 8601)
  String get time;

  /// Create a copy of EventFrequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WeekdaysFrequencyImplCopyWith<_$WeekdaysFrequencyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CustomEventFrequencyImplCopyWith<$Res> {
  factory _$$CustomEventFrequencyImplCopyWith(_$CustomEventFrequencyImpl value,
          $Res Function(_$CustomEventFrequencyImpl) then) =
      __$$CustomEventFrequencyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int intervalValue, EventIntervalUnit unit, String time});
}

/// @nodoc
class __$$CustomEventFrequencyImplCopyWithImpl<$Res>
    extends _$EventFrequencyCopyWithImpl<$Res, _$CustomEventFrequencyImpl>
    implements _$$CustomEventFrequencyImplCopyWith<$Res> {
  __$$CustomEventFrequencyImplCopyWithImpl(_$CustomEventFrequencyImpl _value,
      $Res Function(_$CustomEventFrequencyImpl) _then)
      : super(_value, _then);

  /// Create a copy of EventFrequency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? intervalValue = null,
    Object? unit = null,
    Object? time = null,
  }) {
    return _then(_$CustomEventFrequencyImpl(
      intervalValue: null == intervalValue
          ? _value.intervalValue
          : intervalValue // ignore: cast_nullable_to_non_nullable
              as int,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as EventIntervalUnit,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CustomEventFrequencyImpl implements CustomEventFrequency {
  const _$CustomEventFrequencyImpl(
      {required this.intervalValue,
      required this.unit,
      required this.time,
      final String? $type})
      : $type = $type ?? 'custom';

  factory _$CustomEventFrequencyImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomEventFrequencyImplFromJson(json);

  @override
  final int intervalValue;
  @override
  final EventIntervalUnit unit;
  @override
  final String time;

  @JsonKey(name: 'type')
  final String $type;

  @override
  String toString() {
    return 'EventFrequency.custom(intervalValue: $intervalValue, unit: $unit, time: $time)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomEventFrequencyImpl &&
            (identical(other.intervalValue, intervalValue) ||
                other.intervalValue == intervalValue) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.time, time) || other.time == time));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, intervalValue, unit, time);

  /// Create a copy of EventFrequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomEventFrequencyImplCopyWith<_$CustomEventFrequencyImpl>
      get copyWith =>
          __$$CustomEventFrequencyImplCopyWithImpl<_$CustomEventFrequencyImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(DateTime startDate, DateTime? endDate) allDay,
    required TResult Function(String time) everyDay,
    required TResult Function(List<int> weekDays, String time) weekdays,
    required TResult Function(
            int intervalValue, EventIntervalUnit unit, String time)
        custom,
  }) {
    return custom(intervalValue, unit, time);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(DateTime startDate, DateTime? endDate)? allDay,
    TResult? Function(String time)? everyDay,
    TResult? Function(List<int> weekDays, String time)? weekdays,
    TResult? Function(int intervalValue, EventIntervalUnit unit, String time)?
        custom,
  }) {
    return custom?.call(intervalValue, unit, time);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(DateTime startDate, DateTime? endDate)? allDay,
    TResult Function(String time)? everyDay,
    TResult Function(List<int> weekDays, String time)? weekdays,
    TResult Function(int intervalValue, EventIntervalUnit unit, String time)?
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
    required TResult Function(AllDayFrequency value) allDay,
    required TResult Function(EveryDayEventFrequency value) everyDay,
    required TResult Function(WeekdaysFrequency value) weekdays,
    required TResult Function(CustomEventFrequency value) custom,
  }) {
    return custom(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AllDayFrequency value)? allDay,
    TResult? Function(EveryDayEventFrequency value)? everyDay,
    TResult? Function(WeekdaysFrequency value)? weekdays,
    TResult? Function(CustomEventFrequency value)? custom,
  }) {
    return custom?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AllDayFrequency value)? allDay,
    TResult Function(EveryDayEventFrequency value)? everyDay,
    TResult Function(WeekdaysFrequency value)? weekdays,
    TResult Function(CustomEventFrequency value)? custom,
    required TResult orElse(),
  }) {
    if (custom != null) {
      return custom(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$CustomEventFrequencyImplToJson(
      this,
    );
  }
}

abstract class CustomEventFrequency implements EventFrequency {
  const factory CustomEventFrequency(
      {required final int intervalValue,
      required final EventIntervalUnit unit,
      required final String time}) = _$CustomEventFrequencyImpl;

  factory CustomEventFrequency.fromJson(Map<String, dynamic> json) =
      _$CustomEventFrequencyImpl.fromJson;

  int get intervalValue;
  EventIntervalUnit get unit;
  String get time;

  /// Create a copy of EventFrequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomEventFrequencyImplCopyWith<_$CustomEventFrequencyImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Event _$EventFromJson(Map<String, dynamic> json) {
  return _Event.fromJson(json);
}

/// @nodoc
mixin _$Event {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  EventCategory get category => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  EventFrequency get frequency => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp get createdAt => throw _privateConstructorUsedError;
  String get timeZone =>
      throw _privateConstructorUsedError; // IANA timezone (e.g., "Europe/Lisbon")
  @TimestampConverter()
  Timestamp? get occurrencesGeneratedUntil =>
      throw _privateConstructorUsedError; // Optional fields
  String? get description => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  List<String> get participants => throw _privateConstructorUsedError;
  int get reminderMinutesBefore => throw _privateConstructorUsedError;
  bool get useAlarm => throw _privateConstructorUsedError; // Metadata
  String get createdBy => throw _privateConstructorUsedError;

  /// Serializes this Event to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EventCopyWith<Event> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventCopyWith<$Res> {
  factory $EventCopyWith(Event value, $Res Function(Event) then) =
      _$EventCopyWithImpl<$Res, Event>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String title,
      EventCategory category,
      String groupId,
      EventFrequency frequency,
      bool isActive,
      @TimestampConverter() Timestamp createdAt,
      String timeZone,
      @TimestampConverter() Timestamp? occurrencesGeneratedUntil,
      String? description,
      String? location,
      List<String> participants,
      int reminderMinutesBefore,
      bool useAlarm,
      String createdBy});

  $EventFrequencyCopyWith<$Res> get frequency;
}

/// @nodoc
class _$EventCopyWithImpl<$Res, $Val extends Event>
    implements $EventCopyWith<$Res> {
  _$EventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = null,
    Object? category = null,
    Object? groupId = null,
    Object? frequency = null,
    Object? isActive = null,
    Object? createdAt = null,
    Object? timeZone = null,
    Object? occurrencesGeneratedUntil = freezed,
    Object? description = freezed,
    Object? location = freezed,
    Object? participants = null,
    Object? reminderMinutesBefore = null,
    Object? useAlarm = null,
    Object? createdBy = null,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as EventCategory,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      frequency: null == frequency
          ? _value.frequency
          : frequency // ignore: cast_nullable_to_non_nullable
              as EventFrequency,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      timeZone: null == timeZone
          ? _value.timeZone
          : timeZone // ignore: cast_nullable_to_non_nullable
              as String,
      occurrencesGeneratedUntil: freezed == occurrencesGeneratedUntil
          ? _value.occurrencesGeneratedUntil
          : occurrencesGeneratedUntil // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      participants: null == participants
          ? _value.participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<String>,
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

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EventFrequencyCopyWith<$Res> get frequency {
    return $EventFrequencyCopyWith<$Res>(_value.frequency, (value) {
      return _then(_value.copyWith(frequency: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EventImplCopyWith<$Res> implements $EventCopyWith<$Res> {
  factory _$$EventImplCopyWith(
          _$EventImpl value, $Res Function(_$EventImpl) then) =
      __$$EventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String title,
      EventCategory category,
      String groupId,
      EventFrequency frequency,
      bool isActive,
      @TimestampConverter() Timestamp createdAt,
      String timeZone,
      @TimestampConverter() Timestamp? occurrencesGeneratedUntil,
      String? description,
      String? location,
      List<String> participants,
      int reminderMinutesBefore,
      bool useAlarm,
      String createdBy});

  @override
  $EventFrequencyCopyWith<$Res> get frequency;
}

/// @nodoc
class __$$EventImplCopyWithImpl<$Res>
    extends _$EventCopyWithImpl<$Res, _$EventImpl>
    implements _$$EventImplCopyWith<$Res> {
  __$$EventImplCopyWithImpl(
      _$EventImpl _value, $Res Function(_$EventImpl) _then)
      : super(_value, _then);

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = null,
    Object? category = null,
    Object? groupId = null,
    Object? frequency = null,
    Object? isActive = null,
    Object? createdAt = null,
    Object? timeZone = null,
    Object? occurrencesGeneratedUntil = freezed,
    Object? description = freezed,
    Object? location = freezed,
    Object? participants = null,
    Object? reminderMinutesBefore = null,
    Object? useAlarm = null,
    Object? createdBy = null,
  }) {
    return _then(_$EventImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as EventCategory,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      frequency: null == frequency
          ? _value.frequency
          : frequency // ignore: cast_nullable_to_non_nullable
              as EventFrequency,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      timeZone: null == timeZone
          ? _value.timeZone
          : timeZone // ignore: cast_nullable_to_non_nullable
              as String,
      occurrencesGeneratedUntil: freezed == occurrencesGeneratedUntil
          ? _value.occurrencesGeneratedUntil
          : occurrencesGeneratedUntil // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      participants: null == participants
          ? _value._participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<String>,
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
class _$EventImpl implements _Event {
  const _$EventImpl(
      {@JsonKey(name: 'id') this.id,
      required this.title,
      required this.category,
      required this.groupId,
      required this.frequency,
      this.isActive = true,
      @TimestampConverter() required this.createdAt,
      required this.timeZone,
      @TimestampConverter() this.occurrencesGeneratedUntil,
      this.description,
      this.location,
      final List<String> participants = const [],
      this.reminderMinutesBefore = 15,
      this.useAlarm = false,
      required this.createdBy})
      : _participants = participants;

  factory _$EventImpl.fromJson(Map<String, dynamic> json) =>
      _$$EventImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  final String title;
  @override
  final EventCategory category;
  @override
  final String groupId;
  @override
  final EventFrequency frequency;
  @override
  @JsonKey()
  final bool isActive;
  @override
  @TimestampConverter()
  final Timestamp createdAt;
  @override
  final String timeZone;
// IANA timezone (e.g., "Europe/Lisbon")
  @override
  @TimestampConverter()
  final Timestamp? occurrencesGeneratedUntil;
// Optional fields
  @override
  final String? description;
  @override
  final String? location;
  final List<String> _participants;
  @override
  @JsonKey()
  List<String> get participants {
    if (_participants is EqualUnmodifiableListView) return _participants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_participants);
  }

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
    return 'Event(id: $id, title: $title, category: $category, groupId: $groupId, frequency: $frequency, isActive: $isActive, createdAt: $createdAt, timeZone: $timeZone, occurrencesGeneratedUntil: $occurrencesGeneratedUntil, description: $description, location: $location, participants: $participants, reminderMinutesBefore: $reminderMinutesBefore, useAlarm: $useAlarm, createdBy: $createdBy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.frequency, frequency) ||
                other.frequency == frequency) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.timeZone, timeZone) ||
                other.timeZone == timeZone) &&
            (identical(other.occurrencesGeneratedUntil,
                    occurrencesGeneratedUntil) ||
                other.occurrencesGeneratedUntil == occurrencesGeneratedUntil) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.location, location) ||
                other.location == location) &&
            const DeepCollectionEquality()
                .equals(other._participants, _participants) &&
            (identical(other.reminderMinutesBefore, reminderMinutesBefore) ||
                other.reminderMinutesBefore == reminderMinutesBefore) &&
            (identical(other.useAlarm, useAlarm) ||
                other.useAlarm == useAlarm) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      category,
      groupId,
      frequency,
      isActive,
      createdAt,
      timeZone,
      occurrencesGeneratedUntil,
      description,
      location,
      const DeepCollectionEquality().hash(_participants),
      reminderMinutesBefore,
      useAlarm,
      createdBy);

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EventImplCopyWith<_$EventImpl> get copyWith =>
      __$$EventImplCopyWithImpl<_$EventImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EventImplToJson(
      this,
    );
  }
}

abstract class _Event implements Event {
  const factory _Event(
      {@JsonKey(name: 'id') final String? id,
      required final String title,
      required final EventCategory category,
      required final String groupId,
      required final EventFrequency frequency,
      final bool isActive,
      @TimestampConverter() required final Timestamp createdAt,
      required final String timeZone,
      @TimestampConverter() final Timestamp? occurrencesGeneratedUntil,
      final String? description,
      final String? location,
      final List<String> participants,
      final int reminderMinutesBefore,
      final bool useAlarm,
      required final String createdBy}) = _$EventImpl;

  factory _Event.fromJson(Map<String, dynamic> json) = _$EventImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String? get id;
  @override
  String get title;
  @override
  EventCategory get category;
  @override
  String get groupId;
  @override
  EventFrequency get frequency;
  @override
  bool get isActive;
  @override
  @TimestampConverter()
  Timestamp get createdAt;
  @override
  String get timeZone; // IANA timezone (e.g., "Europe/Lisbon")
  @override
  @TimestampConverter()
  Timestamp? get occurrencesGeneratedUntil; // Optional fields
  @override
  String? get description;
  @override
  String? get location;
  @override
  List<String> get participants;
  @override
  int get reminderMinutesBefore;
  @override
  bool get useAlarm; // Metadata
  @override
  String get createdBy;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventImplCopyWith<_$EventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
