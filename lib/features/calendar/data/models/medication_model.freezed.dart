// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'medication_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Dosage _$DosageFromJson(Map<String, dynamic> json) {
  return _Dosage.fromJson(json);
}

/// @nodoc
mixin _$Dosage {
  String get time =>
      throw _privateConstructorUsedError; // Format: "HH:mm" (24h)
  double get quantity => throw _privateConstructorUsedError;

  /// Serializes this Dosage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Dosage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DosageCopyWith<Dosage> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DosageCopyWith<$Res> {
  factory $DosageCopyWith(Dosage value, $Res Function(Dosage) then) =
      _$DosageCopyWithImpl<$Res, Dosage>;
  @useResult
  $Res call({String time, double quantity});
}

/// @nodoc
class _$DosageCopyWithImpl<$Res, $Val extends Dosage>
    implements $DosageCopyWith<$Res> {
  _$DosageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Dosage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? time = null,
    Object? quantity = null,
  }) {
    return _then(_value.copyWith(
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DosageImplCopyWith<$Res> implements $DosageCopyWith<$Res> {
  factory _$$DosageImplCopyWith(
          _$DosageImpl value, $Res Function(_$DosageImpl) then) =
      __$$DosageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String time, double quantity});
}

/// @nodoc
class __$$DosageImplCopyWithImpl<$Res>
    extends _$DosageCopyWithImpl<$Res, _$DosageImpl>
    implements _$$DosageImplCopyWith<$Res> {
  __$$DosageImplCopyWithImpl(
      _$DosageImpl _value, $Res Function(_$DosageImpl) _then)
      : super(_value, _then);

  /// Create a copy of Dosage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? time = null,
    Object? quantity = null,
  }) {
    return _then(_$DosageImpl(
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DosageImpl implements _Dosage {
  const _$DosageImpl({required this.time, required this.quantity});

  factory _$DosageImpl.fromJson(Map<String, dynamic> json) =>
      _$$DosageImplFromJson(json);

  @override
  final String time;
// Format: "HH:mm" (24h)
  @override
  final double quantity;

  @override
  String toString() {
    return 'Dosage(time: $time, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DosageImpl &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, time, quantity);

  /// Create a copy of Dosage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DosageImplCopyWith<_$DosageImpl> get copyWith =>
      __$$DosageImplCopyWithImpl<_$DosageImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DosageImplToJson(
      this,
    );
  }
}

abstract class _Dosage implements Dosage {
  const factory _Dosage(
      {required final String time,
      required final double quantity}) = _$DosageImpl;

  factory _Dosage.fromJson(Map<String, dynamic> json) = _$DosageImpl.fromJson;

  @override
  String get time; // Format: "HH:mm" (24h)
  @override
  double get quantity;

  /// Create a copy of Dosage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DosageImplCopyWith<_$DosageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Frequency _$FrequencyFromJson(Map<String, dynamic> json) {
  switch (json['type']) {
    case 'everyDay':
      return EveryDayFrequency.fromJson(json);
    case 'specificDays':
      return SpecificDaysFrequency.fromJson(json);
    case 'interval':
      return IntervalFrequency.fromJson(json);

    default:
      throw CheckedFromJsonException(
          json, 'type', 'Frequency', 'Invalid union type "${json['type']}"!');
  }
}

/// @nodoc
mixin _$Frequency {
  List<Dosage> get dosages => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<Dosage> dosages) everyDay,
    required TResult Function(List<int> weekDays, List<Dosage> dosages)
        specificDays,
    required TResult Function(
            int intervalValue, IntervalUnit unit, List<Dosage> dosages)
        interval,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<Dosage> dosages)? everyDay,
    TResult? Function(List<int> weekDays, List<Dosage> dosages)? specificDays,
    TResult? Function(
            int intervalValue, IntervalUnit unit, List<Dosage> dosages)?
        interval,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<Dosage> dosages)? everyDay,
    TResult Function(List<int> weekDays, List<Dosage> dosages)? specificDays,
    TResult Function(
            int intervalValue, IntervalUnit unit, List<Dosage> dosages)?
        interval,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EveryDayFrequency value) everyDay,
    required TResult Function(SpecificDaysFrequency value) specificDays,
    required TResult Function(IntervalFrequency value) interval,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EveryDayFrequency value)? everyDay,
    TResult? Function(SpecificDaysFrequency value)? specificDays,
    TResult? Function(IntervalFrequency value)? interval,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EveryDayFrequency value)? everyDay,
    TResult Function(SpecificDaysFrequency value)? specificDays,
    TResult Function(IntervalFrequency value)? interval,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Serializes this Frequency to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FrequencyCopyWith<Frequency> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FrequencyCopyWith<$Res> {
  factory $FrequencyCopyWith(Frequency value, $Res Function(Frequency) then) =
      _$FrequencyCopyWithImpl<$Res, Frequency>;
  @useResult
  $Res call({List<Dosage> dosages});
}

/// @nodoc
class _$FrequencyCopyWithImpl<$Res, $Val extends Frequency>
    implements $FrequencyCopyWith<$Res> {
  _$FrequencyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dosages = null,
  }) {
    return _then(_value.copyWith(
      dosages: null == dosages
          ? _value.dosages
          : dosages // ignore: cast_nullable_to_non_nullable
              as List<Dosage>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EveryDayFrequencyImplCopyWith<$Res>
    implements $FrequencyCopyWith<$Res> {
  factory _$$EveryDayFrequencyImplCopyWith(_$EveryDayFrequencyImpl value,
          $Res Function(_$EveryDayFrequencyImpl) then) =
      __$$EveryDayFrequencyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Dosage> dosages});
}

/// @nodoc
class __$$EveryDayFrequencyImplCopyWithImpl<$Res>
    extends _$FrequencyCopyWithImpl<$Res, _$EveryDayFrequencyImpl>
    implements _$$EveryDayFrequencyImplCopyWith<$Res> {
  __$$EveryDayFrequencyImplCopyWithImpl(_$EveryDayFrequencyImpl _value,
      $Res Function(_$EveryDayFrequencyImpl) _then)
      : super(_value, _then);

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dosages = null,
  }) {
    return _then(_$EveryDayFrequencyImpl(
      dosages: null == dosages
          ? _value._dosages
          : dosages // ignore: cast_nullable_to_non_nullable
              as List<Dosage>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EveryDayFrequencyImpl implements EveryDayFrequency {
  const _$EveryDayFrequencyImpl(
      {required final List<Dosage> dosages, final String? $type})
      : _dosages = dosages,
        $type = $type ?? 'everyDay';

  factory _$EveryDayFrequencyImpl.fromJson(Map<String, dynamic> json) =>
      _$$EveryDayFrequencyImplFromJson(json);

  final List<Dosage> _dosages;
  @override
  List<Dosage> get dosages {
    if (_dosages is EqualUnmodifiableListView) return _dosages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dosages);
  }

  @JsonKey(name: 'type')
  final String $type;

  @override
  String toString() {
    return 'Frequency.everyDay(dosages: $dosages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EveryDayFrequencyImpl &&
            const DeepCollectionEquality().equals(other._dosages, _dosages));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_dosages));

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EveryDayFrequencyImplCopyWith<_$EveryDayFrequencyImpl> get copyWith =>
      __$$EveryDayFrequencyImplCopyWithImpl<_$EveryDayFrequencyImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<Dosage> dosages) everyDay,
    required TResult Function(List<int> weekDays, List<Dosage> dosages)
        specificDays,
    required TResult Function(
            int intervalValue, IntervalUnit unit, List<Dosage> dosages)
        interval,
  }) {
    return everyDay(dosages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<Dosage> dosages)? everyDay,
    TResult? Function(List<int> weekDays, List<Dosage> dosages)? specificDays,
    TResult? Function(
            int intervalValue, IntervalUnit unit, List<Dosage> dosages)?
        interval,
  }) {
    return everyDay?.call(dosages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<Dosage> dosages)? everyDay,
    TResult Function(List<int> weekDays, List<Dosage> dosages)? specificDays,
    TResult Function(
            int intervalValue, IntervalUnit unit, List<Dosage> dosages)?
        interval,
    required TResult orElse(),
  }) {
    if (everyDay != null) {
      return everyDay(dosages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EveryDayFrequency value) everyDay,
    required TResult Function(SpecificDaysFrequency value) specificDays,
    required TResult Function(IntervalFrequency value) interval,
  }) {
    return everyDay(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EveryDayFrequency value)? everyDay,
    TResult? Function(SpecificDaysFrequency value)? specificDays,
    TResult? Function(IntervalFrequency value)? interval,
  }) {
    return everyDay?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EveryDayFrequency value)? everyDay,
    TResult Function(SpecificDaysFrequency value)? specificDays,
    TResult Function(IntervalFrequency value)? interval,
    required TResult orElse(),
  }) {
    if (everyDay != null) {
      return everyDay(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$EveryDayFrequencyImplToJson(
      this,
    );
  }
}

abstract class EveryDayFrequency implements Frequency {
  const factory EveryDayFrequency({required final List<Dosage> dosages}) =
      _$EveryDayFrequencyImpl;

  factory EveryDayFrequency.fromJson(Map<String, dynamic> json) =
      _$EveryDayFrequencyImpl.fromJson;

  @override
  List<Dosage> get dosages;

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EveryDayFrequencyImplCopyWith<_$EveryDayFrequencyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SpecificDaysFrequencyImplCopyWith<$Res>
    implements $FrequencyCopyWith<$Res> {
  factory _$$SpecificDaysFrequencyImplCopyWith(
          _$SpecificDaysFrequencyImpl value,
          $Res Function(_$SpecificDaysFrequencyImpl) then) =
      __$$SpecificDaysFrequencyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<int> weekDays, List<Dosage> dosages});
}

/// @nodoc
class __$$SpecificDaysFrequencyImplCopyWithImpl<$Res>
    extends _$FrequencyCopyWithImpl<$Res, _$SpecificDaysFrequencyImpl>
    implements _$$SpecificDaysFrequencyImplCopyWith<$Res> {
  __$$SpecificDaysFrequencyImplCopyWithImpl(_$SpecificDaysFrequencyImpl _value,
      $Res Function(_$SpecificDaysFrequencyImpl) _then)
      : super(_value, _then);

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekDays = null,
    Object? dosages = null,
  }) {
    return _then(_$SpecificDaysFrequencyImpl(
      weekDays: null == weekDays
          ? _value._weekDays
          : weekDays // ignore: cast_nullable_to_non_nullable
              as List<int>,
      dosages: null == dosages
          ? _value._dosages
          : dosages // ignore: cast_nullable_to_non_nullable
              as List<Dosage>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SpecificDaysFrequencyImpl implements SpecificDaysFrequency {
  const _$SpecificDaysFrequencyImpl(
      {required final List<int> weekDays,
      required final List<Dosage> dosages,
      final String? $type})
      : _weekDays = weekDays,
        _dosages = dosages,
        $type = $type ?? 'specificDays';

  factory _$SpecificDaysFrequencyImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpecificDaysFrequencyImplFromJson(json);

  final List<int> _weekDays;
  @override
  List<int> get weekDays {
    if (_weekDays is EqualUnmodifiableListView) return _weekDays;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_weekDays);
  }

// 1=Monday, 7=Sunday (ISO 8601)
  final List<Dosage> _dosages;
// 1=Monday, 7=Sunday (ISO 8601)
  @override
  List<Dosage> get dosages {
    if (_dosages is EqualUnmodifiableListView) return _dosages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dosages);
  }

  @JsonKey(name: 'type')
  final String $type;

  @override
  String toString() {
    return 'Frequency.specificDays(weekDays: $weekDays, dosages: $dosages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpecificDaysFrequencyImpl &&
            const DeepCollectionEquality().equals(other._weekDays, _weekDays) &&
            const DeepCollectionEquality().equals(other._dosages, _dosages));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_weekDays),
      const DeepCollectionEquality().hash(_dosages));

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpecificDaysFrequencyImplCopyWith<_$SpecificDaysFrequencyImpl>
      get copyWith => __$$SpecificDaysFrequencyImplCopyWithImpl<
          _$SpecificDaysFrequencyImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<Dosage> dosages) everyDay,
    required TResult Function(List<int> weekDays, List<Dosage> dosages)
        specificDays,
    required TResult Function(
            int intervalValue, IntervalUnit unit, List<Dosage> dosages)
        interval,
  }) {
    return specificDays(weekDays, dosages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<Dosage> dosages)? everyDay,
    TResult? Function(List<int> weekDays, List<Dosage> dosages)? specificDays,
    TResult? Function(
            int intervalValue, IntervalUnit unit, List<Dosage> dosages)?
        interval,
  }) {
    return specificDays?.call(weekDays, dosages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<Dosage> dosages)? everyDay,
    TResult Function(List<int> weekDays, List<Dosage> dosages)? specificDays,
    TResult Function(
            int intervalValue, IntervalUnit unit, List<Dosage> dosages)?
        interval,
    required TResult orElse(),
  }) {
    if (specificDays != null) {
      return specificDays(weekDays, dosages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EveryDayFrequency value) everyDay,
    required TResult Function(SpecificDaysFrequency value) specificDays,
    required TResult Function(IntervalFrequency value) interval,
  }) {
    return specificDays(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EveryDayFrequency value)? everyDay,
    TResult? Function(SpecificDaysFrequency value)? specificDays,
    TResult? Function(IntervalFrequency value)? interval,
  }) {
    return specificDays?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EveryDayFrequency value)? everyDay,
    TResult Function(SpecificDaysFrequency value)? specificDays,
    TResult Function(IntervalFrequency value)? interval,
    required TResult orElse(),
  }) {
    if (specificDays != null) {
      return specificDays(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$SpecificDaysFrequencyImplToJson(
      this,
    );
  }
}

abstract class SpecificDaysFrequency implements Frequency {
  const factory SpecificDaysFrequency(
      {required final List<int> weekDays,
      required final List<Dosage> dosages}) = _$SpecificDaysFrequencyImpl;

  factory SpecificDaysFrequency.fromJson(Map<String, dynamic> json) =
      _$SpecificDaysFrequencyImpl.fromJson;

  List<int> get weekDays; // 1=Monday, 7=Sunday (ISO 8601)
  @override
  List<Dosage> get dosages;

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpecificDaysFrequencyImplCopyWith<_$SpecificDaysFrequencyImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$IntervalFrequencyImplCopyWith<$Res>
    implements $FrequencyCopyWith<$Res> {
  factory _$$IntervalFrequencyImplCopyWith(_$IntervalFrequencyImpl value,
          $Res Function(_$IntervalFrequencyImpl) then) =
      __$$IntervalFrequencyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int intervalValue, IntervalUnit unit, List<Dosage> dosages});
}

/// @nodoc
class __$$IntervalFrequencyImplCopyWithImpl<$Res>
    extends _$FrequencyCopyWithImpl<$Res, _$IntervalFrequencyImpl>
    implements _$$IntervalFrequencyImplCopyWith<$Res> {
  __$$IntervalFrequencyImplCopyWithImpl(_$IntervalFrequencyImpl _value,
      $Res Function(_$IntervalFrequencyImpl) _then)
      : super(_value, _then);

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? intervalValue = null,
    Object? unit = null,
    Object? dosages = null,
  }) {
    return _then(_$IntervalFrequencyImpl(
      intervalValue: null == intervalValue
          ? _value.intervalValue
          : intervalValue // ignore: cast_nullable_to_non_nullable
              as int,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as IntervalUnit,
      dosages: null == dosages
          ? _value._dosages
          : dosages // ignore: cast_nullable_to_non_nullable
              as List<Dosage>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IntervalFrequencyImpl implements IntervalFrequency {
  const _$IntervalFrequencyImpl(
      {required this.intervalValue,
      required this.unit,
      required final List<Dosage> dosages,
      final String? $type})
      : _dosages = dosages,
        $type = $type ?? 'interval';

  factory _$IntervalFrequencyImpl.fromJson(Map<String, dynamic> json) =>
      _$$IntervalFrequencyImplFromJson(json);

  @override
  final int intervalValue;
  @override
  final IntervalUnit unit;
  final List<Dosage> _dosages;
  @override
  List<Dosage> get dosages {
    if (_dosages is EqualUnmodifiableListView) return _dosages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dosages);
  }

  @JsonKey(name: 'type')
  final String $type;

  @override
  String toString() {
    return 'Frequency.interval(intervalValue: $intervalValue, unit: $unit, dosages: $dosages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IntervalFrequencyImpl &&
            (identical(other.intervalValue, intervalValue) ||
                other.intervalValue == intervalValue) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            const DeepCollectionEquality().equals(other._dosages, _dosages));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, intervalValue, unit,
      const DeepCollectionEquality().hash(_dosages));

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IntervalFrequencyImplCopyWith<_$IntervalFrequencyImpl> get copyWith =>
      __$$IntervalFrequencyImplCopyWithImpl<_$IntervalFrequencyImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<Dosage> dosages) everyDay,
    required TResult Function(List<int> weekDays, List<Dosage> dosages)
        specificDays,
    required TResult Function(
            int intervalValue, IntervalUnit unit, List<Dosage> dosages)
        interval,
  }) {
    return interval(intervalValue, unit, dosages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<Dosage> dosages)? everyDay,
    TResult? Function(List<int> weekDays, List<Dosage> dosages)? specificDays,
    TResult? Function(
            int intervalValue, IntervalUnit unit, List<Dosage> dosages)?
        interval,
  }) {
    return interval?.call(intervalValue, unit, dosages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<Dosage> dosages)? everyDay,
    TResult Function(List<int> weekDays, List<Dosage> dosages)? specificDays,
    TResult Function(
            int intervalValue, IntervalUnit unit, List<Dosage> dosages)?
        interval,
    required TResult orElse(),
  }) {
    if (interval != null) {
      return interval(intervalValue, unit, dosages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EveryDayFrequency value) everyDay,
    required TResult Function(SpecificDaysFrequency value) specificDays,
    required TResult Function(IntervalFrequency value) interval,
  }) {
    return interval(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EveryDayFrequency value)? everyDay,
    TResult? Function(SpecificDaysFrequency value)? specificDays,
    TResult? Function(IntervalFrequency value)? interval,
  }) {
    return interval?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EveryDayFrequency value)? everyDay,
    TResult Function(SpecificDaysFrequency value)? specificDays,
    TResult Function(IntervalFrequency value)? interval,
    required TResult orElse(),
  }) {
    if (interval != null) {
      return interval(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$IntervalFrequencyImplToJson(
      this,
    );
  }
}

abstract class IntervalFrequency implements Frequency {
  const factory IntervalFrequency(
      {required final int intervalValue,
      required final IntervalUnit unit,
      required final List<Dosage> dosages}) = _$IntervalFrequencyImpl;

  factory IntervalFrequency.fromJson(Map<String, dynamic> json) =
      _$IntervalFrequencyImpl.fromJson;

  int get intervalValue;
  IntervalUnit get unit;
  @override
  List<Dosage> get dosages;

  /// Create a copy of Frequency
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IntervalFrequencyImplCopyWith<_$IntervalFrequencyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Medication _$MedicationFromJson(Map<String, dynamic> json) {
  return _Medication.fromJson(json);
}

/// @nodoc
mixin _$Medication {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get type =>
      throw _privateConstructorUsedError; // "Pill", "Liquid", "Injection", etc.
  String get groupId => throw _privateConstructorUsedError;
  Frequency get frequency => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp get createdAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp get startDate => throw _privateConstructorUsedError;
  String get timeZone =>
      throw _privateConstructorUsedError; // IANA timezone (e.g., "Europe/Lisbon")
  @TimestampConverter()
  Timestamp? get occurrencesGeneratedUntil =>
      throw _privateConstructorUsedError; // Optional fields
  @TimestampConverter()
  Timestamp? get endDate => throw _privateConstructorUsedError;
  int get reminderMinutesBefore => throw _privateConstructorUsedError;
  bool get useAlarm => throw _privateConstructorUsedError; // Food timing
  FoodTiming get foodTiming => throw _privateConstructorUsedError;
  String? get foodTimingNotes => throw _privateConstructorUsedError;

  /// Serializes this Medication to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Medication
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MedicationCopyWith<Medication> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MedicationCopyWith<$Res> {
  factory $MedicationCopyWith(
          Medication value, $Res Function(Medication) then) =
      _$MedicationCopyWithImpl<$Res, Medication>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String name,
      String type,
      String groupId,
      Frequency frequency,
      bool isActive,
      @TimestampConverter() Timestamp createdAt,
      @TimestampConverter() Timestamp startDate,
      String timeZone,
      @TimestampConverter() Timestamp? occurrencesGeneratedUntil,
      @TimestampConverter() Timestamp? endDate,
      int reminderMinutesBefore,
      bool useAlarm,
      FoodTiming foodTiming,
      String? foodTimingNotes});

  $FrequencyCopyWith<$Res> get frequency;
}

/// @nodoc
class _$MedicationCopyWithImpl<$Res, $Val extends Medication>
    implements $MedicationCopyWith<$Res> {
  _$MedicationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Medication
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = null,
    Object? type = null,
    Object? groupId = null,
    Object? frequency = null,
    Object? isActive = null,
    Object? createdAt = null,
    Object? startDate = null,
    Object? timeZone = null,
    Object? occurrencesGeneratedUntil = freezed,
    Object? endDate = freezed,
    Object? reminderMinutesBefore = null,
    Object? useAlarm = null,
    Object? foodTiming = null,
    Object? foodTimingNotes = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      frequency: null == frequency
          ? _value.frequency
          : frequency // ignore: cast_nullable_to_non_nullable
              as Frequency,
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
      reminderMinutesBefore: null == reminderMinutesBefore
          ? _value.reminderMinutesBefore
          : reminderMinutesBefore // ignore: cast_nullable_to_non_nullable
              as int,
      useAlarm: null == useAlarm
          ? _value.useAlarm
          : useAlarm // ignore: cast_nullable_to_non_nullable
              as bool,
      foodTiming: null == foodTiming
          ? _value.foodTiming
          : foodTiming // ignore: cast_nullable_to_non_nullable
              as FoodTiming,
      foodTimingNotes: freezed == foodTimingNotes
          ? _value.foodTimingNotes
          : foodTimingNotes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of Medication
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FrequencyCopyWith<$Res> get frequency {
    return $FrequencyCopyWith<$Res>(_value.frequency, (value) {
      return _then(_value.copyWith(frequency: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MedicationImplCopyWith<$Res>
    implements $MedicationCopyWith<$Res> {
  factory _$$MedicationImplCopyWith(
          _$MedicationImpl value, $Res Function(_$MedicationImpl) then) =
      __$$MedicationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String name,
      String type,
      String groupId,
      Frequency frequency,
      bool isActive,
      @TimestampConverter() Timestamp createdAt,
      @TimestampConverter() Timestamp startDate,
      String timeZone,
      @TimestampConverter() Timestamp? occurrencesGeneratedUntil,
      @TimestampConverter() Timestamp? endDate,
      int reminderMinutesBefore,
      bool useAlarm,
      FoodTiming foodTiming,
      String? foodTimingNotes});

  @override
  $FrequencyCopyWith<$Res> get frequency;
}

/// @nodoc
class __$$MedicationImplCopyWithImpl<$Res>
    extends _$MedicationCopyWithImpl<$Res, _$MedicationImpl>
    implements _$$MedicationImplCopyWith<$Res> {
  __$$MedicationImplCopyWithImpl(
      _$MedicationImpl _value, $Res Function(_$MedicationImpl) _then)
      : super(_value, _then);

  /// Create a copy of Medication
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = null,
    Object? type = null,
    Object? groupId = null,
    Object? frequency = null,
    Object? isActive = null,
    Object? createdAt = null,
    Object? startDate = null,
    Object? timeZone = null,
    Object? occurrencesGeneratedUntil = freezed,
    Object? endDate = freezed,
    Object? reminderMinutesBefore = null,
    Object? useAlarm = null,
    Object? foodTiming = null,
    Object? foodTimingNotes = freezed,
  }) {
    return _then(_$MedicationImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      frequency: null == frequency
          ? _value.frequency
          : frequency // ignore: cast_nullable_to_non_nullable
              as Frequency,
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
      reminderMinutesBefore: null == reminderMinutesBefore
          ? _value.reminderMinutesBefore
          : reminderMinutesBefore // ignore: cast_nullable_to_non_nullable
              as int,
      useAlarm: null == useAlarm
          ? _value.useAlarm
          : useAlarm // ignore: cast_nullable_to_non_nullable
              as bool,
      foodTiming: null == foodTiming
          ? _value.foodTiming
          : foodTiming // ignore: cast_nullable_to_non_nullable
              as FoodTiming,
      foodTimingNotes: freezed == foodTimingNotes
          ? _value.foodTimingNotes
          : foodTimingNotes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MedicationImpl implements _Medication {
  const _$MedicationImpl(
      {@JsonKey(name: 'id') this.id,
      required this.name,
      required this.type,
      required this.groupId,
      required this.frequency,
      this.isActive = true,
      @TimestampConverter() required this.createdAt,
      @TimestampConverter() required this.startDate,
      required this.timeZone,
      @TimestampConverter() this.occurrencesGeneratedUntil,
      @TimestampConverter() this.endDate,
      this.reminderMinutesBefore = 15,
      this.useAlarm = false,
      this.foodTiming = FoodTiming.anytime,
      this.foodTimingNotes});

  factory _$MedicationImpl.fromJson(Map<String, dynamic> json) =>
      _$$MedicationImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  final String name;
  @override
  final String type;
// "Pill", "Liquid", "Injection", etc.
  @override
  final String groupId;
  @override
  final Frequency frequency;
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
// Optional fields
  @override
  @TimestampConverter()
  final Timestamp? endDate;
  @override
  @JsonKey()
  final int reminderMinutesBefore;
  @override
  @JsonKey()
  final bool useAlarm;
// Food timing
  @override
  @JsonKey()
  final FoodTiming foodTiming;
  @override
  final String? foodTimingNotes;

  @override
  String toString() {
    return 'Medication(id: $id, name: $name, type: $type, groupId: $groupId, frequency: $frequency, isActive: $isActive, createdAt: $createdAt, startDate: $startDate, timeZone: $timeZone, occurrencesGeneratedUntil: $occurrencesGeneratedUntil, endDate: $endDate, reminderMinutesBefore: $reminderMinutesBefore, useAlarm: $useAlarm, foodTiming: $foodTiming, foodTimingNotes: $foodTimingNotes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MedicationImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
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
            (identical(other.reminderMinutesBefore, reminderMinutesBefore) ||
                other.reminderMinutesBefore == reminderMinutesBefore) &&
            (identical(other.useAlarm, useAlarm) ||
                other.useAlarm == useAlarm) &&
            (identical(other.foodTiming, foodTiming) ||
                other.foodTiming == foodTiming) &&
            (identical(other.foodTimingNotes, foodTimingNotes) ||
                other.foodTimingNotes == foodTimingNotes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      type,
      groupId,
      frequency,
      isActive,
      createdAt,
      startDate,
      timeZone,
      occurrencesGeneratedUntil,
      endDate,
      reminderMinutesBefore,
      useAlarm,
      foodTiming,
      foodTimingNotes);

  /// Create a copy of Medication
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MedicationImplCopyWith<_$MedicationImpl> get copyWith =>
      __$$MedicationImplCopyWithImpl<_$MedicationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MedicationImplToJson(
      this,
    );
  }
}

abstract class _Medication implements Medication {
  const factory _Medication(
      {@JsonKey(name: 'id') final String? id,
      required final String name,
      required final String type,
      required final String groupId,
      required final Frequency frequency,
      final bool isActive,
      @TimestampConverter() required final Timestamp createdAt,
      @TimestampConverter() required final Timestamp startDate,
      required final String timeZone,
      @TimestampConverter() final Timestamp? occurrencesGeneratedUntil,
      @TimestampConverter() final Timestamp? endDate,
      final int reminderMinutesBefore,
      final bool useAlarm,
      final FoodTiming foodTiming,
      final String? foodTimingNotes}) = _$MedicationImpl;

  factory _Medication.fromJson(Map<String, dynamic> json) =
      _$MedicationImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String? get id;
  @override
  String get name;
  @override
  String get type; // "Pill", "Liquid", "Injection", etc.
  @override
  String get groupId;
  @override
  Frequency get frequency;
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
  Timestamp? get occurrencesGeneratedUntil; // Optional fields
  @override
  @TimestampConverter()
  Timestamp? get endDate;
  @override
  int get reminderMinutesBefore;
  @override
  bool get useAlarm; // Food timing
  @override
  FoodTiming get foodTiming;
  @override
  String? get foodTimingNotes;

  /// Create a copy of Medication
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MedicationImplCopyWith<_$MedicationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
