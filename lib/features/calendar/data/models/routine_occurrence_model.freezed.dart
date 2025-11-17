// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'routine_occurrence_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RoutineOccurrenceReschedule _$RoutineOccurrenceRescheduleFromJson(
    Map<String, dynamic> json) {
  return _RoutineOccurrenceReschedule.fromJson(json);
}

/// @nodoc
mixin _$RoutineOccurrenceReschedule {
  String get userId => throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp get newScheduledTime => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp get rescheduledAt => throw _privateConstructorUsedError;

  /// Serializes this RoutineOccurrenceReschedule to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RoutineOccurrenceReschedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RoutineOccurrenceRescheduleCopyWith<RoutineOccurrenceReschedule>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoutineOccurrenceRescheduleCopyWith<$Res> {
  factory $RoutineOccurrenceRescheduleCopyWith(
          RoutineOccurrenceReschedule value,
          $Res Function(RoutineOccurrenceReschedule) then) =
      _$RoutineOccurrenceRescheduleCopyWithImpl<$Res,
          RoutineOccurrenceReschedule>;
  @useResult
  $Res call(
      {String userId,
      String userName,
      @TimestampConverter() Timestamp newScheduledTime,
      String reason,
      @TimestampConverter() Timestamp rescheduledAt});
}

/// @nodoc
class _$RoutineOccurrenceRescheduleCopyWithImpl<$Res,
        $Val extends RoutineOccurrenceReschedule>
    implements $RoutineOccurrenceRescheduleCopyWith<$Res> {
  _$RoutineOccurrenceRescheduleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RoutineOccurrenceReschedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? userName = null,
    Object? newScheduledTime = null,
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
abstract class _$$RoutineOccurrenceRescheduleImplCopyWith<$Res>
    implements $RoutineOccurrenceRescheduleCopyWith<$Res> {
  factory _$$RoutineOccurrenceRescheduleImplCopyWith(
          _$RoutineOccurrenceRescheduleImpl value,
          $Res Function(_$RoutineOccurrenceRescheduleImpl) then) =
      __$$RoutineOccurrenceRescheduleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String userId,
      String userName,
      @TimestampConverter() Timestamp newScheduledTime,
      String reason,
      @TimestampConverter() Timestamp rescheduledAt});
}

/// @nodoc
class __$$RoutineOccurrenceRescheduleImplCopyWithImpl<$Res>
    extends _$RoutineOccurrenceRescheduleCopyWithImpl<$Res,
        _$RoutineOccurrenceRescheduleImpl>
    implements _$$RoutineOccurrenceRescheduleImplCopyWith<$Res> {
  __$$RoutineOccurrenceRescheduleImplCopyWithImpl(
      _$RoutineOccurrenceRescheduleImpl _value,
      $Res Function(_$RoutineOccurrenceRescheduleImpl) _then)
      : super(_value, _then);

  /// Create a copy of RoutineOccurrenceReschedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? userName = null,
    Object? newScheduledTime = null,
    Object? reason = null,
    Object? rescheduledAt = null,
  }) {
    return _then(_$RoutineOccurrenceRescheduleImpl(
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
class _$RoutineOccurrenceRescheduleImpl
    implements _RoutineOccurrenceReschedule {
  const _$RoutineOccurrenceRescheduleImpl(
      {required this.userId,
      required this.userName,
      @TimestampConverter() required this.newScheduledTime,
      required this.reason,
      @TimestampConverter() required this.rescheduledAt});

  factory _$RoutineOccurrenceRescheduleImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$RoutineOccurrenceRescheduleImplFromJson(json);

  @override
  final String userId;
  @override
  final String userName;
  @override
  @TimestampConverter()
  final Timestamp newScheduledTime;
  @override
  final String reason;
  @override
  @TimestampConverter()
  final Timestamp rescheduledAt;

  @override
  String toString() {
    return 'RoutineOccurrenceReschedule(userId: $userId, userName: $userName, newScheduledTime: $newScheduledTime, reason: $reason, rescheduledAt: $rescheduledAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoutineOccurrenceRescheduleImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.newScheduledTime, newScheduledTime) ||
                other.newScheduledTime == newScheduledTime) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.rescheduledAt, rescheduledAt) ||
                other.rescheduledAt == rescheduledAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, userId, userName, newScheduledTime, reason, rescheduledAt);

  /// Create a copy of RoutineOccurrenceReschedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RoutineOccurrenceRescheduleImplCopyWith<_$RoutineOccurrenceRescheduleImpl>
      get copyWith => __$$RoutineOccurrenceRescheduleImplCopyWithImpl<
          _$RoutineOccurrenceRescheduleImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoutineOccurrenceRescheduleImplToJson(
      this,
    );
  }
}

abstract class _RoutineOccurrenceReschedule
    implements RoutineOccurrenceReschedule {
  const factory _RoutineOccurrenceReschedule(
          {required final String userId,
          required final String userName,
          @TimestampConverter() required final Timestamp newScheduledTime,
          required final String reason,
          @TimestampConverter() required final Timestamp rescheduledAt}) =
      _$RoutineOccurrenceRescheduleImpl;

  factory _RoutineOccurrenceReschedule.fromJson(Map<String, dynamic> json) =
      _$RoutineOccurrenceRescheduleImpl.fromJson;

  @override
  String get userId;
  @override
  String get userName;
  @override
  @TimestampConverter()
  Timestamp get newScheduledTime;
  @override
  String get reason;
  @override
  @TimestampConverter()
  Timestamp get rescheduledAt;

  /// Create a copy of RoutineOccurrenceReschedule
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RoutineOccurrenceRescheduleImplCopyWith<_$RoutineOccurrenceRescheduleImpl>
      get copyWith => throw _privateConstructorUsedError;
}

RoutineOccurrence _$RoutineOccurrenceFromJson(Map<String, dynamic> json) {
  return _RoutineOccurrence.fromJson(json);
}

/// @nodoc
mixin _$RoutineOccurrence {
  @JsonKey(name: 'id')
  String get occurrenceId => throw _privateConstructorUsedError;
  String get routineId => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get patientId =>
      throw _privateConstructorUsedError; // Denormalized fields to avoid extra queries in UI
  String get routineTitle => throw _privateConstructorUsedError;
  RoutineCategory get routineCategory =>
      throw _privateConstructorUsedError; // The exact time when the routine should occur
  @TimestampConverter()
  Timestamp get scheduledTime =>
      throw _privateConstructorUsedError; // Current status of the occurrence
  OccurrenceStatus get status =>
      throw _privateConstructorUsedError; // Optional fields (denormalized)
  String? get goal => throw _privateConstructorUsedError;
  List<String> get participants => throw _privateConstructorUsedError;
  String? get positiveReinforcement =>
      throw _privateConstructorUsedError; // Multi-user confirmations (for adherence tracking)
  List<OccurrenceConfirmation> get confirmations =>
      throw _privateConstructorUsedError; // Cancellation (if cancelled)
  OccurrenceCancellation? get cancellation =>
      throw _privateConstructorUsedError; // Reschedule (if rescheduled - overrides scheduledTime)
  RoutineOccurrenceReschedule? get reschedule =>
      throw _privateConstructorUsedError; // Legacy fields (kept for backward compatibility)
  @TimestampConverter()
  Timestamp? get confirmedAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp? get completedAt => throw _privateConstructorUsedError;

  /// Serializes this RoutineOccurrence to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RoutineOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RoutineOccurrenceCopyWith<RoutineOccurrence> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoutineOccurrenceCopyWith<$Res> {
  factory $RoutineOccurrenceCopyWith(
          RoutineOccurrence value, $Res Function(RoutineOccurrence) then) =
      _$RoutineOccurrenceCopyWithImpl<$Res, RoutineOccurrence>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String occurrenceId,
      String routineId,
      String groupId,
      String patientId,
      String routineTitle,
      RoutineCategory routineCategory,
      @TimestampConverter() Timestamp scheduledTime,
      OccurrenceStatus status,
      String? goal,
      List<String> participants,
      String? positiveReinforcement,
      List<OccurrenceConfirmation> confirmations,
      OccurrenceCancellation? cancellation,
      RoutineOccurrenceReschedule? reschedule,
      @TimestampConverter() Timestamp? confirmedAt,
      @TimestampConverter() Timestamp? completedAt});

  $OccurrenceCancellationCopyWith<$Res>? get cancellation;
  $RoutineOccurrenceRescheduleCopyWith<$Res>? get reschedule;
}

/// @nodoc
class _$RoutineOccurrenceCopyWithImpl<$Res, $Val extends RoutineOccurrence>
    implements $RoutineOccurrenceCopyWith<$Res> {
  _$RoutineOccurrenceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RoutineOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? occurrenceId = null,
    Object? routineId = null,
    Object? groupId = null,
    Object? patientId = null,
    Object? routineTitle = null,
    Object? routineCategory = null,
    Object? scheduledTime = null,
    Object? status = null,
    Object? goal = freezed,
    Object? participants = null,
    Object? positiveReinforcement = freezed,
    Object? confirmations = null,
    Object? cancellation = freezed,
    Object? reschedule = freezed,
    Object? confirmedAt = freezed,
    Object? completedAt = freezed,
  }) {
    return _then(_value.copyWith(
      occurrenceId: null == occurrenceId
          ? _value.occurrenceId
          : occurrenceId // ignore: cast_nullable_to_non_nullable
              as String,
      routineId: null == routineId
          ? _value.routineId
          : routineId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      patientId: null == patientId
          ? _value.patientId
          : patientId // ignore: cast_nullable_to_non_nullable
              as String,
      routineTitle: null == routineTitle
          ? _value.routineTitle
          : routineTitle // ignore: cast_nullable_to_non_nullable
              as String,
      routineCategory: null == routineCategory
          ? _value.routineCategory
          : routineCategory // ignore: cast_nullable_to_non_nullable
              as RoutineCategory,
      scheduledTime: null == scheduledTime
          ? _value.scheduledTime
          : scheduledTime // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OccurrenceStatus,
      goal: freezed == goal
          ? _value.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as String?,
      participants: null == participants
          ? _value.participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<String>,
      positiveReinforcement: freezed == positiveReinforcement
          ? _value.positiveReinforcement
          : positiveReinforcement // ignore: cast_nullable_to_non_nullable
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
              as RoutineOccurrenceReschedule?,
      confirmedAt: freezed == confirmedAt
          ? _value.confirmedAt
          : confirmedAt // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
    ) as $Val);
  }

  /// Create a copy of RoutineOccurrence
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

  /// Create a copy of RoutineOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RoutineOccurrenceRescheduleCopyWith<$Res>? get reschedule {
    if (_value.reschedule == null) {
      return null;
    }

    return $RoutineOccurrenceRescheduleCopyWith<$Res>(_value.reschedule!,
        (value) {
      return _then(_value.copyWith(reschedule: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RoutineOccurrenceImplCopyWith<$Res>
    implements $RoutineOccurrenceCopyWith<$Res> {
  factory _$$RoutineOccurrenceImplCopyWith(_$RoutineOccurrenceImpl value,
          $Res Function(_$RoutineOccurrenceImpl) then) =
      __$$RoutineOccurrenceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String occurrenceId,
      String routineId,
      String groupId,
      String patientId,
      String routineTitle,
      RoutineCategory routineCategory,
      @TimestampConverter() Timestamp scheduledTime,
      OccurrenceStatus status,
      String? goal,
      List<String> participants,
      String? positiveReinforcement,
      List<OccurrenceConfirmation> confirmations,
      OccurrenceCancellation? cancellation,
      RoutineOccurrenceReschedule? reschedule,
      @TimestampConverter() Timestamp? confirmedAt,
      @TimestampConverter() Timestamp? completedAt});

  @override
  $OccurrenceCancellationCopyWith<$Res>? get cancellation;
  @override
  $RoutineOccurrenceRescheduleCopyWith<$Res>? get reschedule;
}

/// @nodoc
class __$$RoutineOccurrenceImplCopyWithImpl<$Res>
    extends _$RoutineOccurrenceCopyWithImpl<$Res, _$RoutineOccurrenceImpl>
    implements _$$RoutineOccurrenceImplCopyWith<$Res> {
  __$$RoutineOccurrenceImplCopyWithImpl(_$RoutineOccurrenceImpl _value,
      $Res Function(_$RoutineOccurrenceImpl) _then)
      : super(_value, _then);

  /// Create a copy of RoutineOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? occurrenceId = null,
    Object? routineId = null,
    Object? groupId = null,
    Object? patientId = null,
    Object? routineTitle = null,
    Object? routineCategory = null,
    Object? scheduledTime = null,
    Object? status = null,
    Object? goal = freezed,
    Object? participants = null,
    Object? positiveReinforcement = freezed,
    Object? confirmations = null,
    Object? cancellation = freezed,
    Object? reschedule = freezed,
    Object? confirmedAt = freezed,
    Object? completedAt = freezed,
  }) {
    return _then(_$RoutineOccurrenceImpl(
      occurrenceId: null == occurrenceId
          ? _value.occurrenceId
          : occurrenceId // ignore: cast_nullable_to_non_nullable
              as String,
      routineId: null == routineId
          ? _value.routineId
          : routineId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      patientId: null == patientId
          ? _value.patientId
          : patientId // ignore: cast_nullable_to_non_nullable
              as String,
      routineTitle: null == routineTitle
          ? _value.routineTitle
          : routineTitle // ignore: cast_nullable_to_non_nullable
              as String,
      routineCategory: null == routineCategory
          ? _value.routineCategory
          : routineCategory // ignore: cast_nullable_to_non_nullable
              as RoutineCategory,
      scheduledTime: null == scheduledTime
          ? _value.scheduledTime
          : scheduledTime // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OccurrenceStatus,
      goal: freezed == goal
          ? _value.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as String?,
      participants: null == participants
          ? _value._participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<String>,
      positiveReinforcement: freezed == positiveReinforcement
          ? _value.positiveReinforcement
          : positiveReinforcement // ignore: cast_nullable_to_non_nullable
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
              as RoutineOccurrenceReschedule?,
      confirmedAt: freezed == confirmedAt
          ? _value.confirmedAt
          : confirmedAt // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoutineOccurrenceImpl implements _RoutineOccurrence {
  const _$RoutineOccurrenceImpl(
      {@JsonKey(name: 'id') required this.occurrenceId,
      required this.routineId,
      required this.groupId,
      required this.patientId,
      required this.routineTitle,
      required this.routineCategory,
      @TimestampConverter() required this.scheduledTime,
      this.status = OccurrenceStatus.scheduled,
      this.goal,
      final List<String> participants = const [],
      this.positiveReinforcement,
      final List<OccurrenceConfirmation> confirmations = const [],
      this.cancellation,
      this.reschedule,
      @TimestampConverter() this.confirmedAt,
      @TimestampConverter() this.completedAt})
      : _participants = participants,
        _confirmations = confirmations;

  factory _$RoutineOccurrenceImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoutineOccurrenceImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String occurrenceId;
  @override
  final String routineId;
  @override
  final String groupId;
  @override
  final String patientId;
// Denormalized fields to avoid extra queries in UI
  @override
  final String routineTitle;
  @override
  final RoutineCategory routineCategory;
// The exact time when the routine should occur
  @override
  @TimestampConverter()
  final Timestamp scheduledTime;
// Current status of the occurrence
  @override
  @JsonKey()
  final OccurrenceStatus status;
// Optional fields (denormalized)
  @override
  final String? goal;
  final List<String> _participants;
  @override
  @JsonKey()
  List<String> get participants {
    if (_participants is EqualUnmodifiableListView) return _participants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_participants);
  }

  @override
  final String? positiveReinforcement;
// Multi-user confirmations (for adherence tracking)
  final List<OccurrenceConfirmation> _confirmations;
// Multi-user confirmations (for adherence tracking)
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
// Reschedule (if rescheduled - overrides scheduledTime)
  @override
  final RoutineOccurrenceReschedule? reschedule;
// Legacy fields (kept for backward compatibility)
  @override
  @TimestampConverter()
  final Timestamp? confirmedAt;
  @override
  @TimestampConverter()
  final Timestamp? completedAt;

  @override
  String toString() {
    return 'RoutineOccurrence(occurrenceId: $occurrenceId, routineId: $routineId, groupId: $groupId, patientId: $patientId, routineTitle: $routineTitle, routineCategory: $routineCategory, scheduledTime: $scheduledTime, status: $status, goal: $goal, participants: $participants, positiveReinforcement: $positiveReinforcement, confirmations: $confirmations, cancellation: $cancellation, reschedule: $reschedule, confirmedAt: $confirmedAt, completedAt: $completedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoutineOccurrenceImpl &&
            (identical(other.occurrenceId, occurrenceId) ||
                other.occurrenceId == occurrenceId) &&
            (identical(other.routineId, routineId) ||
                other.routineId == routineId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.patientId, patientId) ||
                other.patientId == patientId) &&
            (identical(other.routineTitle, routineTitle) ||
                other.routineTitle == routineTitle) &&
            (identical(other.routineCategory, routineCategory) ||
                other.routineCategory == routineCategory) &&
            (identical(other.scheduledTime, scheduledTime) ||
                other.scheduledTime == scheduledTime) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            const DeepCollectionEquality()
                .equals(other._participants, _participants) &&
            (identical(other.positiveReinforcement, positiveReinforcement) ||
                other.positiveReinforcement == positiveReinforcement) &&
            const DeepCollectionEquality()
                .equals(other._confirmations, _confirmations) &&
            (identical(other.cancellation, cancellation) ||
                other.cancellation == cancellation) &&
            (identical(other.reschedule, reschedule) ||
                other.reschedule == reschedule) &&
            (identical(other.confirmedAt, confirmedAt) ||
                other.confirmedAt == confirmedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      occurrenceId,
      routineId,
      groupId,
      patientId,
      routineTitle,
      routineCategory,
      scheduledTime,
      status,
      goal,
      const DeepCollectionEquality().hash(_participants),
      positiveReinforcement,
      const DeepCollectionEquality().hash(_confirmations),
      cancellation,
      reschedule,
      confirmedAt,
      completedAt);

  /// Create a copy of RoutineOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RoutineOccurrenceImplCopyWith<_$RoutineOccurrenceImpl> get copyWith =>
      __$$RoutineOccurrenceImplCopyWithImpl<_$RoutineOccurrenceImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoutineOccurrenceImplToJson(
      this,
    );
  }
}

abstract class _RoutineOccurrence implements RoutineOccurrence {
  const factory _RoutineOccurrence(
          {@JsonKey(name: 'id') required final String occurrenceId,
          required final String routineId,
          required final String groupId,
          required final String patientId,
          required final String routineTitle,
          required final RoutineCategory routineCategory,
          @TimestampConverter() required final Timestamp scheduledTime,
          final OccurrenceStatus status,
          final String? goal,
          final List<String> participants,
          final String? positiveReinforcement,
          final List<OccurrenceConfirmation> confirmations,
          final OccurrenceCancellation? cancellation,
          final RoutineOccurrenceReschedule? reschedule,
          @TimestampConverter() final Timestamp? confirmedAt,
          @TimestampConverter() final Timestamp? completedAt}) =
      _$RoutineOccurrenceImpl;

  factory _RoutineOccurrence.fromJson(Map<String, dynamic> json) =
      _$RoutineOccurrenceImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String get occurrenceId;
  @override
  String get routineId;
  @override
  String get groupId;
  @override
  String get patientId; // Denormalized fields to avoid extra queries in UI
  @override
  String get routineTitle;
  @override
  RoutineCategory
      get routineCategory; // The exact time when the routine should occur
  @override
  @TimestampConverter()
  Timestamp get scheduledTime; // Current status of the occurrence
  @override
  OccurrenceStatus get status; // Optional fields (denormalized)
  @override
  String? get goal;
  @override
  List<String> get participants;
  @override
  String?
      get positiveReinforcement; // Multi-user confirmations (for adherence tracking)
  @override
  List<OccurrenceConfirmation> get confirmations; // Cancellation (if cancelled)
  @override
  OccurrenceCancellation?
      get cancellation; // Reschedule (if rescheduled - overrides scheduledTime)
  @override
  RoutineOccurrenceReschedule?
      get reschedule; // Legacy fields (kept for backward compatibility)
  @override
  @TimestampConverter()
  Timestamp? get confirmedAt;
  @override
  @TimestampConverter()
  Timestamp? get completedAt;

  /// Create a copy of RoutineOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RoutineOccurrenceImplCopyWith<_$RoutineOccurrenceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
