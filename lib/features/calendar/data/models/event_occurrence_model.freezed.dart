// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_occurrence_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EventOccurrenceReschedule _$EventOccurrenceRescheduleFromJson(
    Map<String, dynamic> json) {
  return _EventOccurrenceReschedule.fromJson(json);
}

/// @nodoc
mixin _$EventOccurrenceReschedule {
  String get userId => throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp get newScheduledTime => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp get rescheduledAt => throw _privateConstructorUsedError;

  /// Serializes this EventOccurrenceReschedule to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EventOccurrenceReschedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EventOccurrenceRescheduleCopyWith<EventOccurrenceReschedule> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventOccurrenceRescheduleCopyWith<$Res> {
  factory $EventOccurrenceRescheduleCopyWith(EventOccurrenceReschedule value,
          $Res Function(EventOccurrenceReschedule) then) =
      _$EventOccurrenceRescheduleCopyWithImpl<$Res, EventOccurrenceReschedule>;
  @useResult
  $Res call(
      {String userId,
      String userName,
      @TimestampConverter() Timestamp newScheduledTime,
      String reason,
      @TimestampConverter() Timestamp rescheduledAt});
}

/// @nodoc
class _$EventOccurrenceRescheduleCopyWithImpl<$Res,
        $Val extends EventOccurrenceReschedule>
    implements $EventOccurrenceRescheduleCopyWith<$Res> {
  _$EventOccurrenceRescheduleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EventOccurrenceReschedule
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
abstract class _$$EventOccurrenceRescheduleImplCopyWith<$Res>
    implements $EventOccurrenceRescheduleCopyWith<$Res> {
  factory _$$EventOccurrenceRescheduleImplCopyWith(
          _$EventOccurrenceRescheduleImpl value,
          $Res Function(_$EventOccurrenceRescheduleImpl) then) =
      __$$EventOccurrenceRescheduleImplCopyWithImpl<$Res>;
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
class __$$EventOccurrenceRescheduleImplCopyWithImpl<$Res>
    extends _$EventOccurrenceRescheduleCopyWithImpl<$Res,
        _$EventOccurrenceRescheduleImpl>
    implements _$$EventOccurrenceRescheduleImplCopyWith<$Res> {
  __$$EventOccurrenceRescheduleImplCopyWithImpl(
      _$EventOccurrenceRescheduleImpl _value,
      $Res Function(_$EventOccurrenceRescheduleImpl) _then)
      : super(_value, _then);

  /// Create a copy of EventOccurrenceReschedule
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
    return _then(_$EventOccurrenceRescheduleImpl(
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
class _$EventOccurrenceRescheduleImpl implements _EventOccurrenceReschedule {
  const _$EventOccurrenceRescheduleImpl(
      {required this.userId,
      required this.userName,
      @TimestampConverter() required this.newScheduledTime,
      required this.reason,
      @TimestampConverter() required this.rescheduledAt});

  factory _$EventOccurrenceRescheduleImpl.fromJson(Map<String, dynamic> json) =>
      _$$EventOccurrenceRescheduleImplFromJson(json);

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
    return 'EventOccurrenceReschedule(userId: $userId, userName: $userName, newScheduledTime: $newScheduledTime, reason: $reason, rescheduledAt: $rescheduledAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventOccurrenceRescheduleImpl &&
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

  /// Create a copy of EventOccurrenceReschedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EventOccurrenceRescheduleImplCopyWith<_$EventOccurrenceRescheduleImpl>
      get copyWith => __$$EventOccurrenceRescheduleImplCopyWithImpl<
          _$EventOccurrenceRescheduleImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EventOccurrenceRescheduleImplToJson(
      this,
    );
  }
}

abstract class _EventOccurrenceReschedule implements EventOccurrenceReschedule {
  const factory _EventOccurrenceReschedule(
          {required final String userId,
          required final String userName,
          @TimestampConverter() required final Timestamp newScheduledTime,
          required final String reason,
          @TimestampConverter() required final Timestamp rescheduledAt}) =
      _$EventOccurrenceRescheduleImpl;

  factory _EventOccurrenceReschedule.fromJson(Map<String, dynamic> json) =
      _$EventOccurrenceRescheduleImpl.fromJson;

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

  /// Create a copy of EventOccurrenceReschedule
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventOccurrenceRescheduleImplCopyWith<_$EventOccurrenceRescheduleImpl>
      get copyWith => throw _privateConstructorUsedError;
}

EventOccurrence _$EventOccurrenceFromJson(Map<String, dynamic> json) {
  return _EventOccurrence.fromJson(json);
}

/// @nodoc
mixin _$EventOccurrence {
  @JsonKey(name: 'id')
  String get occurrenceId => throw _privateConstructorUsedError;
  String get eventId => throw _privateConstructorUsedError;
  String get groupId =>
      throw _privateConstructorUsedError; // Denormalized fields to avoid extra queries in UI
  String get eventTitle => throw _privateConstructorUsedError;
  EventCategory get eventCategory =>
      throw _privateConstructorUsedError; // The exact time when the event should occur
  @TimestampConverter()
  Timestamp get scheduledTime =>
      throw _privateConstructorUsedError; // For all-day events
  bool get isAllDay =>
      throw _privateConstructorUsedError; // Current status of the occurrence
  OccurrenceStatus get status =>
      throw _privateConstructorUsedError; // Optional fields (denormalized)
  String? get description => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  List<String> get participants =>
      throw _privateConstructorUsedError; // Multi-user confirmations
  List<OccurrenceConfirmation> get confirmations =>
      throw _privateConstructorUsedError; // Cancellation (if cancelled)
  OccurrenceCancellation? get cancellation =>
      throw _privateConstructorUsedError; // Reschedule (if rescheduled - overrides scheduledTime)
  EventOccurrenceReschedule? get reschedule =>
      throw _privateConstructorUsedError; // Legacy fields (kept for backward compatibility)
  @TimestampConverter()
  Timestamp? get confirmedAt => throw _privateConstructorUsedError;
  @TimestampConverter()
  Timestamp? get completedAt => throw _privateConstructorUsedError;

  /// Serializes this EventOccurrence to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EventOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EventOccurrenceCopyWith<EventOccurrence> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventOccurrenceCopyWith<$Res> {
  factory $EventOccurrenceCopyWith(
          EventOccurrence value, $Res Function(EventOccurrence) then) =
      _$EventOccurrenceCopyWithImpl<$Res, EventOccurrence>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String occurrenceId,
      String eventId,
      String groupId,
      String eventTitle,
      EventCategory eventCategory,
      @TimestampConverter() Timestamp scheduledTime,
      bool isAllDay,
      OccurrenceStatus status,
      String? description,
      String? location,
      List<String> participants,
      List<OccurrenceConfirmation> confirmations,
      OccurrenceCancellation? cancellation,
      EventOccurrenceReschedule? reschedule,
      @TimestampConverter() Timestamp? confirmedAt,
      @TimestampConverter() Timestamp? completedAt});

  $OccurrenceCancellationCopyWith<$Res>? get cancellation;
  $EventOccurrenceRescheduleCopyWith<$Res>? get reschedule;
}

/// @nodoc
class _$EventOccurrenceCopyWithImpl<$Res, $Val extends EventOccurrence>
    implements $EventOccurrenceCopyWith<$Res> {
  _$EventOccurrenceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EventOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? occurrenceId = null,
    Object? eventId = null,
    Object? groupId = null,
    Object? eventTitle = null,
    Object? eventCategory = null,
    Object? scheduledTime = null,
    Object? isAllDay = null,
    Object? status = null,
    Object? description = freezed,
    Object? location = freezed,
    Object? participants = null,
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
      eventId: null == eventId
          ? _value.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      eventTitle: null == eventTitle
          ? _value.eventTitle
          : eventTitle // ignore: cast_nullable_to_non_nullable
              as String,
      eventCategory: null == eventCategory
          ? _value.eventCategory
          : eventCategory // ignore: cast_nullable_to_non_nullable
              as EventCategory,
      scheduledTime: null == scheduledTime
          ? _value.scheduledTime
          : scheduledTime // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      isAllDay: null == isAllDay
          ? _value.isAllDay
          : isAllDay // ignore: cast_nullable_to_non_nullable
              as bool,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OccurrenceStatus,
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
              as EventOccurrenceReschedule?,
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

  /// Create a copy of EventOccurrence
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

  /// Create a copy of EventOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EventOccurrenceRescheduleCopyWith<$Res>? get reschedule {
    if (_value.reschedule == null) {
      return null;
    }

    return $EventOccurrenceRescheduleCopyWith<$Res>(_value.reschedule!,
        (value) {
      return _then(_value.copyWith(reschedule: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EventOccurrenceImplCopyWith<$Res>
    implements $EventOccurrenceCopyWith<$Res> {
  factory _$$EventOccurrenceImplCopyWith(_$EventOccurrenceImpl value,
          $Res Function(_$EventOccurrenceImpl) then) =
      __$$EventOccurrenceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String occurrenceId,
      String eventId,
      String groupId,
      String eventTitle,
      EventCategory eventCategory,
      @TimestampConverter() Timestamp scheduledTime,
      bool isAllDay,
      OccurrenceStatus status,
      String? description,
      String? location,
      List<String> participants,
      List<OccurrenceConfirmation> confirmations,
      OccurrenceCancellation? cancellation,
      EventOccurrenceReschedule? reschedule,
      @TimestampConverter() Timestamp? confirmedAt,
      @TimestampConverter() Timestamp? completedAt});

  @override
  $OccurrenceCancellationCopyWith<$Res>? get cancellation;
  @override
  $EventOccurrenceRescheduleCopyWith<$Res>? get reschedule;
}

/// @nodoc
class __$$EventOccurrenceImplCopyWithImpl<$Res>
    extends _$EventOccurrenceCopyWithImpl<$Res, _$EventOccurrenceImpl>
    implements _$$EventOccurrenceImplCopyWith<$Res> {
  __$$EventOccurrenceImplCopyWithImpl(
      _$EventOccurrenceImpl _value, $Res Function(_$EventOccurrenceImpl) _then)
      : super(_value, _then);

  /// Create a copy of EventOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? occurrenceId = null,
    Object? eventId = null,
    Object? groupId = null,
    Object? eventTitle = null,
    Object? eventCategory = null,
    Object? scheduledTime = null,
    Object? isAllDay = null,
    Object? status = null,
    Object? description = freezed,
    Object? location = freezed,
    Object? participants = null,
    Object? confirmations = null,
    Object? cancellation = freezed,
    Object? reschedule = freezed,
    Object? confirmedAt = freezed,
    Object? completedAt = freezed,
  }) {
    return _then(_$EventOccurrenceImpl(
      occurrenceId: null == occurrenceId
          ? _value.occurrenceId
          : occurrenceId // ignore: cast_nullable_to_non_nullable
              as String,
      eventId: null == eventId
          ? _value.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      eventTitle: null == eventTitle
          ? _value.eventTitle
          : eventTitle // ignore: cast_nullable_to_non_nullable
              as String,
      eventCategory: null == eventCategory
          ? _value.eventCategory
          : eventCategory // ignore: cast_nullable_to_non_nullable
              as EventCategory,
      scheduledTime: null == scheduledTime
          ? _value.scheduledTime
          : scheduledTime // ignore: cast_nullable_to_non_nullable
              as Timestamp,
      isAllDay: null == isAllDay
          ? _value.isAllDay
          : isAllDay // ignore: cast_nullable_to_non_nullable
              as bool,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OccurrenceStatus,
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
              as EventOccurrenceReschedule?,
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
class _$EventOccurrenceImpl implements _EventOccurrence {
  const _$EventOccurrenceImpl(
      {@JsonKey(name: 'id') required this.occurrenceId,
      required this.eventId,
      required this.groupId,
      required this.eventTitle,
      required this.eventCategory,
      @TimestampConverter() required this.scheduledTime,
      this.isAllDay = false,
      this.status = OccurrenceStatus.scheduled,
      this.description,
      this.location,
      final List<String> participants = const [],
      final List<OccurrenceConfirmation> confirmations = const [],
      this.cancellation,
      this.reschedule,
      @TimestampConverter() this.confirmedAt,
      @TimestampConverter() this.completedAt})
      : _participants = participants,
        _confirmations = confirmations;

  factory _$EventOccurrenceImpl.fromJson(Map<String, dynamic> json) =>
      _$$EventOccurrenceImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String occurrenceId;
  @override
  final String eventId;
  @override
  final String groupId;
// Denormalized fields to avoid extra queries in UI
  @override
  final String eventTitle;
  @override
  final EventCategory eventCategory;
// The exact time when the event should occur
  @override
  @TimestampConverter()
  final Timestamp scheduledTime;
// For all-day events
  @override
  @JsonKey()
  final bool isAllDay;
// Current status of the occurrence
  @override
  @JsonKey()
  final OccurrenceStatus status;
// Optional fields (denormalized)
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
// Reschedule (if rescheduled - overrides scheduledTime)
  @override
  final EventOccurrenceReschedule? reschedule;
// Legacy fields (kept for backward compatibility)
  @override
  @TimestampConverter()
  final Timestamp? confirmedAt;
  @override
  @TimestampConverter()
  final Timestamp? completedAt;

  @override
  String toString() {
    return 'EventOccurrence(occurrenceId: $occurrenceId, eventId: $eventId, groupId: $groupId, eventTitle: $eventTitle, eventCategory: $eventCategory, scheduledTime: $scheduledTime, isAllDay: $isAllDay, status: $status, description: $description, location: $location, participants: $participants, confirmations: $confirmations, cancellation: $cancellation, reschedule: $reschedule, confirmedAt: $confirmedAt, completedAt: $completedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventOccurrenceImpl &&
            (identical(other.occurrenceId, occurrenceId) ||
                other.occurrenceId == occurrenceId) &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.eventTitle, eventTitle) ||
                other.eventTitle == eventTitle) &&
            (identical(other.eventCategory, eventCategory) ||
                other.eventCategory == eventCategory) &&
            (identical(other.scheduledTime, scheduledTime) ||
                other.scheduledTime == scheduledTime) &&
            (identical(other.isAllDay, isAllDay) ||
                other.isAllDay == isAllDay) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.location, location) ||
                other.location == location) &&
            const DeepCollectionEquality()
                .equals(other._participants, _participants) &&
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
      eventId,
      groupId,
      eventTitle,
      eventCategory,
      scheduledTime,
      isAllDay,
      status,
      description,
      location,
      const DeepCollectionEquality().hash(_participants),
      const DeepCollectionEquality().hash(_confirmations),
      cancellation,
      reschedule,
      confirmedAt,
      completedAt);

  /// Create a copy of EventOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EventOccurrenceImplCopyWith<_$EventOccurrenceImpl> get copyWith =>
      __$$EventOccurrenceImplCopyWithImpl<_$EventOccurrenceImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EventOccurrenceImplToJson(
      this,
    );
  }
}

abstract class _EventOccurrence implements EventOccurrence {
  const factory _EventOccurrence(
          {@JsonKey(name: 'id') required final String occurrenceId,
          required final String eventId,
          required final String groupId,
          required final String eventTitle,
          required final EventCategory eventCategory,
          @TimestampConverter() required final Timestamp scheduledTime,
          final bool isAllDay,
          final OccurrenceStatus status,
          final String? description,
          final String? location,
          final List<String> participants,
          final List<OccurrenceConfirmation> confirmations,
          final OccurrenceCancellation? cancellation,
          final EventOccurrenceReschedule? reschedule,
          @TimestampConverter() final Timestamp? confirmedAt,
          @TimestampConverter() final Timestamp? completedAt}) =
      _$EventOccurrenceImpl;

  factory _EventOccurrence.fromJson(Map<String, dynamic> json) =
      _$EventOccurrenceImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String get occurrenceId;
  @override
  String get eventId;
  @override
  String get groupId; // Denormalized fields to avoid extra queries in UI
  @override
  String get eventTitle;
  @override
  EventCategory get eventCategory; // The exact time when the event should occur
  @override
  @TimestampConverter()
  Timestamp get scheduledTime; // For all-day events
  @override
  bool get isAllDay; // Current status of the occurrence
  @override
  OccurrenceStatus get status; // Optional fields (denormalized)
  @override
  String? get description;
  @override
  String? get location;
  @override
  List<String> get participants; // Multi-user confirmations
  @override
  List<OccurrenceConfirmation> get confirmations; // Cancellation (if cancelled)
  @override
  OccurrenceCancellation?
      get cancellation; // Reschedule (if rescheduled - overrides scheduledTime)
  @override
  EventOccurrenceReschedule?
      get reschedule; // Legacy fields (kept for backward compatibility)
  @override
  @TimestampConverter()
  Timestamp? get confirmedAt;
  @override
  @TimestampConverter()
  Timestamp? get completedAt;

  /// Create a copy of EventOccurrence
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventOccurrenceImplCopyWith<_$EventOccurrenceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
