// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'medication_occurrence_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OccurrenceConfirmation _$OccurrenceConfirmationFromJson(
    Map<String, dynamic> json) {
  return _OccurrenceConfirmation.fromJson(json);
}

/// @nodoc
mixin _$OccurrenceConfirmation {
  String get userId => throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp get confirmedAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp? get takenAt => throw _privateConstructorUsedError;

  /// Serializes this OccurrenceConfirmation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OccurrenceConfirmation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OccurrenceConfirmationCopyWith<OccurrenceConfirmation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OccurrenceConfirmationCopyWith<$Res> {
  factory $OccurrenceConfirmationCopyWith(OccurrenceConfirmation value,
          $Res Function(OccurrenceConfirmation) then) =
      _$OccurrenceConfirmationCopyWithImpl<$Res, OccurrenceConfirmation>;
  @useResult
  $Res call(
      {String userId,
      String userName,
      @TimestampConverter() Timestamp confirmedAt,
      @TimestampConverter() Timestamp? takenAt});
}

/// @nodoc
class _$OccurrenceConfirmationCopyWithImpl<$Res,
        $Val extends OccurrenceConfirmation>
    implements $OccurrenceConfirmationCopyWith<$Res> {
  _$OccurrenceConfirmationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OccurrenceConfirmation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? userName = null,
    Object? confirmedAt = null,
    Object? takenAt = freezed,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      confirmedAt: null == confirmedAt
          ? _value.confirmedAt
          : confirmedAt // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      takenAt: freezed == takenAt
          ? _value.takenAt
          : takenAt // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OccurrenceConfirmationImplCopyWith<$Res>
    implements $OccurrenceConfirmationCopyWith<$Res> {
  factory _$$OccurrenceConfirmationImplCopyWith(
          _$OccurrenceConfirmationImpl value,
          $Res Function(_$OccurrenceConfirmationImpl) then) =
      __$$OccurrenceConfirmationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String userId,
      String userName,
      @TimestampConverter() Timestamp confirmedAt,
      @TimestampConverter() Timestamp? takenAt});
}

/// @nodoc
class __$$OccurrenceConfirmationImplCopyWithImpl<$Res>
    extends _$OccurrenceConfirmationCopyWithImpl<$Res,
        _$OccurrenceConfirmationImpl>
    implements _$$OccurrenceConfirmationImplCopyWith<$Res> {
  __$$OccurrenceConfirmationImplCopyWithImpl(
      _$OccurrenceConfirmationImpl _value,
      $Res Function(_$OccurrenceConfirmationImpl) _then)
      : super(_value, _then);

  /// Create a copy of OccurrenceConfirmation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? userName = null,
    Object? confirmedAt = null,
    Object? takenAt = freezed,
  }) {
    return _then(_$OccurrenceConfirmationImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      confirmedAt: null == confirmedAt
          ? _value.confirmedAt
          : confirmedAt // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      takenAt: freezed == takenAt
          ? _value.takenAt
          : takenAt // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OccurrenceConfirmationImpl implements _OccurrenceConfirmation {
  const _$OccurrenceConfirmationImpl(
      {required this.userId,
      required this.userName,
      @TimestampConverter() required this.confirmedAt,
      @TimestampConverter() this.takenAt});

  factory _$OccurrenceConfirmationImpl.fromJson(Map<String, dynamic> json) =>
      _$$OccurrenceConfirmationImplFromJson(json);

  @override
  final String userId;
  @override
  final String userName;
  @override
  @TimestampConverter()
  final Timestamp confirmedAt;
  @override
  @TimestampConverter()
  final Timestamp? takenAt;

  @override
  String toString() {
    return 'OccurrenceConfirmation(userId: $userId, userName: $userName, confirmedAt: $confirmedAt, takenAt: $takenAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OccurrenceConfirmationImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.confirmedAt, confirmedAt) ||
                other.confirmedAt == confirmedAt) &&
            (identical(other.takenAt, takenAt) || other.takenAt == takenAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, userName, confirmedAt, takenAt);

  /// Create a copy of OccurrenceConfirmation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OccurrenceConfirmationImplCopyWith<_$OccurrenceConfirmationImpl>
      get copyWith => __$$OccurrenceConfirmationImplCopyWithImpl<
          _$OccurrenceConfirmationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OccurrenceConfirmationImplToJson(
      this,
    );
  }
}

abstract class _OccurrenceConfirmation implements OccurrenceConfirmation {
  const factory _OccurrenceConfirmation(
          {required final String userId,
          required final String userName,
          @TimestampConverter() required final Timestamp confirmedAt,
          @TimestampConverter() final Timestamp? takenAt}) =
      _$OccurrenceConfirmationImpl;

  factory _OccurrenceConfirmation.fromJson(Map<String, dynamic> json) =
      _$OccurrenceConfirmationImpl.fromJson;

  @override
  String get userId;
  @override
  String get userName;
  @override
  @TimestampConverter()
  Timestamp get confirmedAt;
  @override
  @TimestampConverter()
  Timestamp? get takenAt;

  /// Create a copy of OccurrenceConfirmation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OccurrenceConfirmationImplCopyWith<_$OccurrenceConfirmationImpl>
      get copyWith => throw _privateConstructorUsedError;
}

OccurrenceCancellation _$OccurrenceCancellationFromJson(
    Map<String, dynamic> json) {
  return _OccurrenceCancellation.fromJson(json);
}

/// @nodoc
mixin _$OccurrenceCancellation {
  String get userId => throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp get cancelledAt => throw _privateConstructorUsedError;

  /// Serializes this OccurrenceCancellation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OccurrenceCancellation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OccurrenceCancellationCopyWith<OccurrenceCancellation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OccurrenceCancellationCopyWith<$Res> {
  factory $OccurrenceCancellationCopyWith(OccurrenceCancellation value,
          $Res Function(OccurrenceCancellation) then) =
      _$OccurrenceCancellationCopyWithImpl<$Res, OccurrenceCancellation>;
  @useResult
  $Res call(
      {String userId,
      String userName,
      String reason,
      @TimestampConverter() Timestamp cancelledAt});
}

/// @nodoc
class _$OccurrenceCancellationCopyWithImpl<$Res,
        $Val extends OccurrenceCancellation>
    implements $OccurrenceCancellationCopyWith<$Res> {
  _$OccurrenceCancellationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OccurrenceCancellation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? userName = null,
    Object? reason = null,
    Object? cancelledAt = null,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      cancelledAt: null == cancelledAt
          ? _value.cancelledAt
          : cancelledAt // ignore: cast_nullable_to_non_nullable
              as Timestamp,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OccurrenceCancellationImplCopyWith<$Res>
    implements $OccurrenceCancellationCopyWith<$Res> {
  factory _$$OccurrenceCancellationImplCopyWith(
          _$OccurrenceCancellationImpl value,
          $Res Function(_$OccurrenceCancellationImpl) then) =
      __$$OccurrenceCancellationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String userId,
      String userName,
      String reason,
      @TimestampConverter() Timestamp cancelledAt});
}

/// @nodoc
class __$$OccurrenceCancellationImplCopyWithImpl<$Res>
    extends _$OccurrenceCancellationCopyWithImpl<$Res,
        _$OccurrenceCancellationImpl>
    implements _$$OccurrenceCancellationImplCopyWith<$Res> {
  __$$OccurrenceCancellationImplCopyWithImpl(
      _$OccurrenceCancellationImpl _value,
      $Res Function(_$OccurrenceCancellationImpl) _then)
      : super(_value, _then);

  /// Create a copy of OccurrenceCancellation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? userName = null,
    Object? reason = null,
    Object? cancelledAt = null,
  }) {
    return _then(_$OccurrenceCancellationImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      cancelledAt: null == cancelledAt
          ? _value.cancelledAt
          : cancelledAt // ignore: cast_nullable_to_non_nullable
              as Timestamp,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OccurrenceCancellationImpl implements _OccurrenceCancellation {
  const _$OccurrenceCancellationImpl(
      {required this.userId,
      required this.userName,
      required this.reason,
      @TimestampConverter() required this.cancelledAt});

  factory _$OccurrenceCancellationImpl.fromJson(Map<String, dynamic> json) =>
      _$$OccurrenceCancellationImplFromJson(json);

  @override
  final String userId;
  @override
  final String userName;
  @override
  final String reason;
  @override
  @TimestampConverter()
  final Timestamp cancelledAt;

  @override
  String toString() {
    return 'OccurrenceCancellation(userId: $userId, userName: $userName, reason: $reason, cancelledAt: $cancelledAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OccurrenceCancellationImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.cancelledAt, cancelledAt) ||
                other.cancelledAt == cancelledAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, userName, reason, cancelledAt);

  /// Create a copy of OccurrenceCancellation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OccurrenceCancellationImplCopyWith<_$OccurrenceCancellationImpl>
      get copyWith => __$$OccurrenceCancellationImplCopyWithImpl<
          _$OccurrenceCancellationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OccurrenceCancellationImplToJson(
      this,
    );
  }
}

abstract class _OccurrenceCancellation implements OccurrenceCancellation {
  const factory _OccurrenceCancellation(
          {required final String userId,
          required final String userName,
          required final String reason,
          @TimestampConverter() required final Timestamp cancelledAt}) =
      _$OccurrenceCancellationImpl;

  factory _OccurrenceCancellation.fromJson(Map<String, dynamic> json) =
      _$OccurrenceCancellationImpl.fromJson;

  @override
  String get userId;
  @override
  String get userName;
  @override
  String get reason;
  @override
  @TimestampConverter()
  Timestamp get cancelledAt;

  /// Create a copy of OccurrenceCancellation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OccurrenceCancellationImplCopyWith<_$OccurrenceCancellationImpl>
      get copyWith => throw _privateConstructorUsedError;
}

OccurrenceReschedule _$OccurrenceRescheduleFromJson(Map<String, dynamic> json) {
  return _OccurrenceReschedule.fromJson(json);
}

/// @nodoc
mixin _$OccurrenceReschedule {
  String get userId => throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp get newScheduledTime => throw _privateConstructorUsedError;
  double get newQuantity => throw _privateConstructorUsedError;
  FoodTiming get newFoodTiming => throw _privateConstructorUsedError;
  String? get newFoodTimingNotes => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp get rescheduledAt => throw _privateConstructorUsedError;

  /// Serializes this OccurrenceReschedule to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OccurrenceReschedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OccurrenceRescheduleCopyWith<OccurrenceReschedule> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OccurrenceRescheduleCopyWith<$Res> {
  factory $OccurrenceRescheduleCopyWith(OccurrenceReschedule value,
          $Res Function(OccurrenceReschedule) then) =
      _$OccurrenceRescheduleCopyWithImpl<$Res, OccurrenceReschedule>;
  @useResult
  $Res call(
      {String userId,
      String userName,
      @TimestampConverter() Timestamp newScheduledTime,
      double newQuantity,
      FoodTiming newFoodTiming,
      String? newFoodTimingNotes,
      String reason,
      @TimestampConverter() Timestamp rescheduledAt});
}

/// @nodoc
class _$OccurrenceRescheduleCopyWithImpl<$Res,
        $Val extends OccurrenceReschedule>
    implements $OccurrenceRescheduleCopyWith<$Res> {
  _$OccurrenceRescheduleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OccurrenceReschedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? userName = null,
    Object? newScheduledTime = null,
    Object? newQuantity = null,
    Object? newFoodTiming = null,
    Object? newFoodTimingNotes = freezed,
    Object? reason = null,
    Object? rescheduledAt = null,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      newScheduledTime: null == newScheduledTime
          ? _value.newScheduledTime
          : newScheduledTime // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      newQuantity: null == newQuantity
          ? _value.newQuantity
          : newQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      newFoodTiming: null == newFoodTiming
          ? _value.newFoodTiming
          : newFoodTiming // ignore: cast_nullable_to_non_nullable
              as FoodTiming,
      newFoodTimingNotes: freezed == newFoodTimingNotes
          ? _value.newFoodTimingNotes
          : newFoodTimingNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      rescheduledAt: null == rescheduledAt
          ? _value.rescheduledAt
          : rescheduledAt // ignore: cast_nullable_to_non_nullable
              as Timestamp,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OccurrenceRescheduleImplCopyWith<$Res>
    implements $OccurrenceRescheduleCopyWith<$Res> {
  factory _$$OccurrenceRescheduleImplCopyWith(_$OccurrenceRescheduleImpl value,
          $Res Function(_$OccurrenceRescheduleImpl) then) =
      __$$OccurrenceRescheduleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String userId,
      String userName,
      @TimestampConverter() Timestamp newScheduledTime,
      double newQuantity,
      FoodTiming newFoodTiming,
      String? newFoodTimingNotes,
      String reason,
      @TimestampConverter() Timestamp rescheduledAt});
}

/// @nodoc
class __$$OccurrenceRescheduleImplCopyWithImpl<$Res>
    extends _$OccurrenceRescheduleCopyWithImpl<$Res, _$OccurrenceRescheduleImpl>
    implements _$$OccurrenceRescheduleImplCopyWith<$Res> {
  __$$OccurrenceRescheduleImplCopyWithImpl(_$OccurrenceRescheduleImpl _value,
      $Res Function(_$OccurrenceRescheduleImpl) _then)
      : super(_value, _then);

  /// Create a copy of OccurrenceReschedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? userName = null,
    Object? newScheduledTime = null,
    Object? newQuantity = null,
    Object? newFoodTiming = null,
    Object? newFoodTimingNotes = freezed,
    Object? reason = null,
    Object? rescheduledAt = null,
  }) {
    return _then(_$OccurrenceRescheduleImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      newScheduledTime: null == newScheduledTime
          ? _value.newScheduledTime
          : newScheduledTime // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      newQuantity: null == newQuantity
          ? _value.newQuantity
          : newQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      newFoodTiming: null == newFoodTiming
          ? _value.newFoodTiming
          : newFoodTiming // ignore: cast_nullable_to_non_nullable
              as FoodTiming,
      newFoodTimingNotes: freezed == newFoodTimingNotes
          ? _value.newFoodTimingNotes
          : newFoodTimingNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      rescheduledAt: null == rescheduledAt
          ? _value.rescheduledAt
          : rescheduledAt // ignore: cast_nullable_to_non_nullable
              as Timestamp,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OccurrenceRescheduleImpl implements _OccurrenceReschedule {
  const _$OccurrenceRescheduleImpl(
      {required this.userId,
      required this.userName,
      @TimestampConverter() required this.newScheduledTime,
      required this.newQuantity,
      required this.newFoodTiming,
      this.newFoodTimingNotes,
      required this.reason,
      @TimestampConverter() required this.rescheduledAt});

  factory _$OccurrenceRescheduleImpl.fromJson(Map<String, dynamic> json) =>
      _$$OccurrenceRescheduleImplFromJson(json);

  @override
  final String userId;
  @override
  final String userName;
  @override
  @TimestampConverter()
  final Timestamp newScheduledTime;
  @override
  final double newQuantity;
  @override
  final FoodTiming newFoodTiming;
  @override
  final String? newFoodTimingNotes;
  @override
  final String reason;
  @override
  @TimestampConverter()
  final Timestamp rescheduledAt;

  @override
  String toString() {
    return 'OccurrenceReschedule(userId: $userId, userName: $userName, newScheduledTime: $newScheduledTime, newQuantity: $newQuantity, newFoodTiming: $newFoodTiming, newFoodTimingNotes: $newFoodTimingNotes, reason: $reason, rescheduledAt: $rescheduledAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OccurrenceRescheduleImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.newScheduledTime, newScheduledTime) ||
                other.newScheduledTime == newScheduledTime) &&
            (identical(other.newQuantity, newQuantity) ||
                other.newQuantity == newQuantity) &&
            (identical(other.newFoodTiming, newFoodTiming) ||
                other.newFoodTiming == newFoodTiming) &&
            (identical(other.newFoodTimingNotes, newFoodTimingNotes) ||
                other.newFoodTimingNotes == newFoodTimingNotes) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.rescheduledAt, rescheduledAt) ||
                other.rescheduledAt == rescheduledAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      userId,
      userName,
      newScheduledTime,
      newQuantity,
      newFoodTiming,
      newFoodTimingNotes,
      reason,
      rescheduledAt);

  /// Create a copy of OccurrenceReschedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OccurrenceRescheduleImplCopyWith<_$OccurrenceRescheduleImpl>
      get copyWith =>
          __$$OccurrenceRescheduleImplCopyWithImpl<_$OccurrenceRescheduleImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OccurrenceRescheduleImplToJson(
      this,
    );
  }
}

abstract class _OccurrenceReschedule implements OccurrenceReschedule {
  const factory _OccurrenceReschedule(
          {required final String userId,
          required final String userName,
          @TimestampConverter() required final Timestamp newScheduledTime,
          required final double newQuantity,
          required final FoodTiming newFoodTiming,
          final String? newFoodTimingNotes,
          required final String reason,
          @TimestampConverter() required final Timestamp rescheduledAt}) =
      _$OccurrenceRescheduleImpl;

  factory _OccurrenceReschedule.fromJson(Map<String, dynamic> json) =
      _$OccurrenceRescheduleImpl.fromJson;

  @override
  String get userId;
  @override
  String get userName;
  @override
  @TimestampConverter()
  Timestamp get newScheduledTime;
  @override
  double get newQuantity;
  @override
  FoodTiming get newFoodTiming;
  @override
  String? get newFoodTimingNotes;
  @override
  String get reason;
  @override
  @TimestampConverter()
  Timestamp get rescheduledAt;

  /// Create a copy of OccurrenceReschedule
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OccurrenceRescheduleImplCopyWith<_$OccurrenceRescheduleImpl>
      get copyWith => throw _privateConstructorUsedError;
}

MedicationOccurrence _$MedicationOccurrenceFromJson(Map<String, dynamic> json) {
  return _MedicationOccurrence.fromJson(json);
}

/// @nodoc
mixin _$MedicationOccurrence {
  @JsonKey(name: 'id')
  String get occurrenceId => throw _privateConstructorUsedError;
  String get medicationId => throw _privateConstructorUsedError;
  String get groupId =>
      throw _privateConstructorUsedError; // Denormalized fields to avoid extra queries in UI
  String get medicationName => throw _privateConstructorUsedError;
  String get medicationType =>
      throw _privateConstructorUsedError; // The exact time when the medication should be taken
  @TimestampConverter()
  Timestamp get scheduledTime => throw _privateConstructorUsedError;
  double get quantity =>
      throw _privateConstructorUsedError; // Current status of the occurrence
  OccurrenceStatus get status =>
      throw _privateConstructorUsedError; // Food timing instructions (denormalized)
  FoodTiming get foodTiming => throw _privateConstructorUsedError;
  String? get foodTimingNotes =>
      throw _privateConstructorUsedError; // Multi-user confirmations
  List<OccurrenceConfirmation> get confirmations =>
      throw _privateConstructorUsedError; // Cancellation (if cancelled)
  OccurrenceCancellation? get cancellation =>
      throw _privateConstructorUsedError; // Reschedule (if rescheduled - overrides scheduledTime, quantity, foodTiming)
  OccurrenceReschedule? get reschedule =>
      throw _privateConstructorUsedError; // Legacy fields (kept for backward compatibility)
  @TimestampConverter()
  Timestamp? get confirmedAt =>
      throw _privateConstructorUsedError; // Deprecated: use confirmations list
  @TimestampConverter()
  Timestamp? get takenAt => throw _privateConstructorUsedError;

  /// Serializes this MedicationOccurrence to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MedicationOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MedicationOccurrenceCopyWith<MedicationOccurrence> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MedicationOccurrenceCopyWith<$Res> {
  factory $MedicationOccurrenceCopyWith(MedicationOccurrence value,
          $Res Function(MedicationOccurrence) then) =
      _$MedicationOccurrenceCopyWithImpl<$Res, MedicationOccurrence>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String occurrenceId,
      String medicationId,
      String groupId,
      String medicationName,
      String medicationType,
      @TimestampConverter() Timestamp scheduledTime,
      double quantity,
      OccurrenceStatus status,
      FoodTiming foodTiming,
      String? foodTimingNotes,
      List<OccurrenceConfirmation> confirmations,
      OccurrenceCancellation? cancellation,
      OccurrenceReschedule? reschedule,
      @TimestampConverter() Timestamp? confirmedAt,
      @TimestampConverter() Timestamp? takenAt});

  $OccurrenceCancellationCopyWith<$Res>? get cancellation;
  $OccurrenceRescheduleCopyWith<$Res>? get reschedule;
}

/// @nodoc
class _$MedicationOccurrenceCopyWithImpl<$Res,
        $Val extends MedicationOccurrence>
    implements $MedicationOccurrenceCopyWith<$Res> {
  _$MedicationOccurrenceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MedicationOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? occurrenceId = null,
    Object? medicationId = null,
    Object? groupId = null,
    Object? medicationName = null,
    Object? medicationType = null,
    Object? scheduledTime = null,
    Object? quantity = null,
    Object? status = null,
    Object? foodTiming = null,
    Object? foodTimingNotes = freezed,
    Object? confirmations = null,
    Object? cancellation = freezed,
    Object? reschedule = freezed,
    Object? confirmedAt = freezed,
    Object? takenAt = freezed,
  }) {
    return _then(_value.copyWith(
      occurrenceId: null == occurrenceId
          ? _value.occurrenceId
          : occurrenceId // ignore: cast_nullable_to_non_nullable
              as String,
      medicationId: null == medicationId
          ? _value.medicationId
          : medicationId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      medicationName: null == medicationName
          ? _value.medicationName
          : medicationName // ignore: cast_nullable_to_non_nullable
              as String,
      medicationType: null == medicationType
          ? _value.medicationType
          : medicationType // ignore: cast_nullable_to_non_nullable
              as String,
      scheduledTime: null == scheduledTime
          ? _value.scheduledTime
          : scheduledTime // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OccurrenceStatus,
      foodTiming: null == foodTiming
          ? _value.foodTiming
          : foodTiming // ignore: cast_nullable_to_non_nullable
              as FoodTiming,
      foodTimingNotes: freezed == foodTimingNotes
          ? _value.foodTimingNotes
          : foodTimingNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      confirmations: null == confirmations
          ? _value.confirmations
          : confirmations // ignore: cast_nullable_to_non_nullable
              as List<OccurrenceConfirmation>,
      cancellation: freezed == cancellation
          ? _value.cancellation
          : cancellation // ignore: cast_nullable_to_non_nullable
              as OccurrenceCancellation?,
      reschedule: freezed == reschedule
          ? _value.reschedule
          : reschedule // ignore: cast_nullable_to_non_nullable
              as OccurrenceReschedule?,
      confirmedAt: freezed == confirmedAt
          ? _value.confirmedAt
          : confirmedAt // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
      takenAt: freezed == takenAt
          ? _value.takenAt
          : takenAt // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
    ) as $Val);
  }

  /// Create a copy of MedicationOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OccurrenceCancellationCopyWith<$Res>? get cancellation {
    if (_value.cancellation == null) {
      return null;
    }

    return $OccurrenceCancellationCopyWith<$Res>(_value.cancellation!, (value) {
      return _then(_value.copyWith(cancellation: value) as $Val);
    });
  }

  /// Create a copy of MedicationOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OccurrenceRescheduleCopyWith<$Res>? get reschedule {
    if (_value.reschedule == null) {
      return null;
    }

    return $OccurrenceRescheduleCopyWith<$Res>(_value.reschedule!, (value) {
      return _then(_value.copyWith(reschedule: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MedicationOccurrenceImplCopyWith<$Res>
    implements $MedicationOccurrenceCopyWith<$Res> {
  factory _$$MedicationOccurrenceImplCopyWith(_$MedicationOccurrenceImpl value,
          $Res Function(_$MedicationOccurrenceImpl) then) =
      __$$MedicationOccurrenceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String occurrenceId,
      String medicationId,
      String groupId,
      String medicationName,
      String medicationType,
      @TimestampConverter() Timestamp scheduledTime,
      double quantity,
      OccurrenceStatus status,
      FoodTiming foodTiming,
      String? foodTimingNotes,
      List<OccurrenceConfirmation> confirmations,
      OccurrenceCancellation? cancellation,
      OccurrenceReschedule? reschedule,
      @TimestampConverter() Timestamp? confirmedAt,
      @TimestampConverter() Timestamp? takenAt});

  @override
  $OccurrenceCancellationCopyWith<$Res>? get cancellation;
  @override
  $OccurrenceRescheduleCopyWith<$Res>? get reschedule;
}

/// @nodoc
class __$$MedicationOccurrenceImplCopyWithImpl<$Res>
    extends _$MedicationOccurrenceCopyWithImpl<$Res, _$MedicationOccurrenceImpl>
    implements _$$MedicationOccurrenceImplCopyWith<$Res> {
  __$$MedicationOccurrenceImplCopyWithImpl(_$MedicationOccurrenceImpl _value,
      $Res Function(_$MedicationOccurrenceImpl) _then)
      : super(_value, _then);

  /// Create a copy of MedicationOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? occurrenceId = null,
    Object? medicationId = null,
    Object? groupId = null,
    Object? medicationName = null,
    Object? medicationType = null,
    Object? scheduledTime = null,
    Object? quantity = null,
    Object? status = null,
    Object? foodTiming = null,
    Object? foodTimingNotes = freezed,
    Object? confirmations = null,
    Object? cancellation = freezed,
    Object? reschedule = freezed,
    Object? confirmedAt = freezed,
    Object? takenAt = freezed,
  }) {
    return _then(_$MedicationOccurrenceImpl(
      occurrenceId: null == occurrenceId
          ? _value.occurrenceId
          : occurrenceId // ignore: cast_nullable_to_non_nullable
              as String,
      medicationId: null == medicationId
          ? _value.medicationId
          : medicationId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      medicationName: null == medicationName
          ? _value.medicationName
          : medicationName // ignore: cast_nullable_to_non_nullable
              as String,
      medicationType: null == medicationType
          ? _value.medicationType
          : medicationType // ignore: cast_nullable_to_non_nullable
              as String,
      scheduledTime: null == scheduledTime
          ? _value.scheduledTime
          : scheduledTime // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OccurrenceStatus,
      foodTiming: null == foodTiming
          ? _value.foodTiming
          : foodTiming // ignore: cast_nullable_to_non_nullable
              as FoodTiming,
      foodTimingNotes: freezed == foodTimingNotes
          ? _value.foodTimingNotes
          : foodTimingNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      confirmations: null == confirmations
          ? _value._confirmations
          : confirmations // ignore: cast_nullable_to_non_nullable
              as List<OccurrenceConfirmation>,
      cancellation: freezed == cancellation
          ? _value.cancellation
          : cancellation // ignore: cast_nullable_to_non_nullable
              as OccurrenceCancellation?,
      reschedule: freezed == reschedule
          ? _value.reschedule
          : reschedule // ignore: cast_nullable_to_non_nullable
              as OccurrenceReschedule?,
      confirmedAt: freezed == confirmedAt
          ? _value.confirmedAt
          : confirmedAt // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
      takenAt: freezed == takenAt
          ? _value.takenAt
          : takenAt // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MedicationOccurrenceImpl implements _MedicationOccurrence {
  const _$MedicationOccurrenceImpl(
      {@JsonKey(name: 'id') required this.occurrenceId,
      required this.medicationId,
      required this.groupId,
      required this.medicationName,
      required this.medicationType,
      @TimestampConverter() required this.scheduledTime,
      required this.quantity,
      this.status = OccurrenceStatus.scheduled,
      this.foodTiming = FoodTiming.anytime,
      this.foodTimingNotes,
      final List<OccurrenceConfirmation> confirmations = const [],
      this.cancellation,
      this.reschedule,
      @TimestampConverter() this.confirmedAt,
      @TimestampConverter() this.takenAt})
      : _confirmations = confirmations;

  factory _$MedicationOccurrenceImpl.fromJson(Map<String, dynamic> json) =>
      _$$MedicationOccurrenceImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String occurrenceId;
  @override
  final String medicationId;
  @override
  final String groupId;
// Denormalized fields to avoid extra queries in UI
  @override
  final String medicationName;
  @override
  final String medicationType;
// The exact time when the medication should be taken
  @override
  @TimestampConverter()
  final Timestamp scheduledTime;
  @override
  final double quantity;
// Current status of the occurrence
  @override
  @JsonKey()
  final OccurrenceStatus status;
// Food timing instructions (denormalized)
  @override
  @JsonKey()
  final FoodTiming foodTiming;
  @override
  final String? foodTimingNotes;
// Multi-user confirmations
  final List<OccurrenceConfirmation> _confirmations;
// Multi-user confirmations
  @override
  @JsonKey()
  List<OccurrenceConfirmation> get confirmations {
    if (_confirmations is EqualUnmodifiableListView) return _confirmations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_confirmations);
  }

// Cancellation (if cancelled)
  @override
  final OccurrenceCancellation? cancellation;
// Reschedule (if rescheduled - overrides scheduledTime, quantity, foodTiming)
  @override
  final OccurrenceReschedule? reschedule;
// Legacy fields (kept for backward compatibility)
  @override
  @TimestampConverter()
  final Timestamp? confirmedAt;
// Deprecated: use confirmations list
  @override
  @TimestampConverter()
  final Timestamp? takenAt;

  @override
  String toString() {
    return 'MedicationOccurrence(occurrenceId: $occurrenceId, medicationId: $medicationId, groupId: $groupId, medicationName: $medicationName, medicationType: $medicationType, scheduledTime: $scheduledTime, quantity: $quantity, status: $status, foodTiming: $foodTiming, foodTimingNotes: $foodTimingNotes, confirmations: $confirmations, cancellation: $cancellation, reschedule: $reschedule, confirmedAt: $confirmedAt, takenAt: $takenAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MedicationOccurrenceImpl &&
            (identical(other.occurrenceId, occurrenceId) ||
                other.occurrenceId == occurrenceId) &&
            (identical(other.medicationId, medicationId) ||
                other.medicationId == medicationId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.medicationName, medicationName) ||
                other.medicationName == medicationName) &&
            (identical(other.medicationType, medicationType) ||
                other.medicationType == medicationType) &&
            (identical(other.scheduledTime, scheduledTime) ||
                other.scheduledTime == scheduledTime) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.foodTiming, foodTiming) ||
                other.foodTiming == foodTiming) &&
            (identical(other.foodTimingNotes, foodTimingNotes) ||
                other.foodTimingNotes == foodTimingNotes) &&
            const DeepCollectionEquality()
                .equals(other._confirmations, _confirmations) &&
            (identical(other.cancellation, cancellation) ||
                other.cancellation == cancellation) &&
            (identical(other.reschedule, reschedule) ||
                other.reschedule == reschedule) &&
            (identical(other.confirmedAt, confirmedAt) ||
                other.confirmedAt == confirmedAt) &&
            (identical(other.takenAt, takenAt) || other.takenAt == takenAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      occurrenceId,
      medicationId,
      groupId,
      medicationName,
      medicationType,
      scheduledTime,
      quantity,
      status,
      foodTiming,
      foodTimingNotes,
      const DeepCollectionEquality().hash(_confirmations),
      cancellation,
      reschedule,
      confirmedAt,
      takenAt);

  /// Create a copy of MedicationOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MedicationOccurrenceImplCopyWith<_$MedicationOccurrenceImpl>
      get copyWith =>
          __$$MedicationOccurrenceImplCopyWithImpl<_$MedicationOccurrenceImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MedicationOccurrenceImplToJson(
      this,
    );
  }
}

abstract class _MedicationOccurrence implements MedicationOccurrence {
  const factory _MedicationOccurrence(
          {@JsonKey(name: 'id') required final String occurrenceId,
          required final String medicationId,
          required final String groupId,
          required final String medicationName,
          required final String medicationType,
          @TimestampConverter() required final Timestamp scheduledTime,
          required final double quantity,
          final OccurrenceStatus status,
          final FoodTiming foodTiming,
          final String? foodTimingNotes,
          final List<OccurrenceConfirmation> confirmations,
          final OccurrenceCancellation? cancellation,
          final OccurrenceReschedule? reschedule,
          @TimestampConverter() final Timestamp? confirmedAt,
          @TimestampConverter() final Timestamp? takenAt}) =
      _$MedicationOccurrenceImpl;

  factory _MedicationOccurrence.fromJson(Map<String, dynamic> json) =
      _$MedicationOccurrenceImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String get occurrenceId;
  @override
  String get medicationId;
  @override
  String get groupId; // Denormalized fields to avoid extra queries in UI
  @override
  String get medicationName;
  @override
  String
      get medicationType; // The exact time when the medication should be taken
  @override
  @TimestampConverter()
  Timestamp get scheduledTime;
  @override
  double get quantity; // Current status of the occurrence
  @override
  OccurrenceStatus get status; // Food timing instructions (denormalized)
  @override
  FoodTiming get foodTiming;
  @override
  String? get foodTimingNotes; // Multi-user confirmations
  @override
  List<OccurrenceConfirmation> get confirmations; // Cancellation (if cancelled)
  @override
  OccurrenceCancellation?
      get cancellation; // Reschedule (if rescheduled - overrides scheduledTime, quantity, foodTiming)
  @override
  OccurrenceReschedule?
      get reschedule; // Legacy fields (kept for backward compatibility)
  @override
  @TimestampConverter()
  Timestamp? get confirmedAt; // Deprecated: use confirmations list
  @override
  @TimestampConverter()
  Timestamp? get takenAt;

  /// Create a copy of MedicationOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MedicationOccurrenceImplCopyWith<_$MedicationOccurrenceImpl>
      get copyWith => throw _privateConstructorUsedError;
}
