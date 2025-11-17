// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'adl_assessment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AdlAssessment _$AdlAssessmentFromJson(Map<String, dynamic> json) {
  return _AdlAssessment.fromJson(json);
}

/// @nodoc
mixin _$AdlAssessment {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;

  /// Date this assessment was performed
  @TimestampConverter()
  DateTime get assessmentDate => throw _privateConstructorUsedError;

  /// Type of assessment (ADL or IADL)
  AdlType get type => throw _privateConstructorUsedError;

  /// Responses to individual activities (key: activity ID, value: score)
  /// For ADL: bathing, dressing, toileting, transferring, continence, feeding
  /// For IADL: phone, shopping, food_prep, housekeeping, laundry, transport, meds, finances
  Map<String, FunctionalScore> get responses =>
      throw _privateConstructorUsedError;

  /// Total numeric score (sum of all numeric values)
  int get totalScore => throw _privateConstructorUsedError;

  /// Maximum possible score for this assessment
  int get maxScore => throw _privateConstructorUsedError;

  /// When this assessment was completed
  @TimestampConverter()
  DateTime? get completedAt => throw _privateConstructorUsedError;

  /// Who recorded this assessment
  String? get recordedBy => throw _privateConstructorUsedError;

  /// Optional notes
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this AdlAssessment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdlAssessment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdlAssessmentCopyWith<AdlAssessment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdlAssessmentCopyWith<$Res> {
  factory $AdlAssessmentCopyWith(
          AdlAssessment value, $Res Function(AdlAssessment) then) =
      _$AdlAssessmentCopyWithImpl<$Res, AdlAssessment>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String userId,
      String groupId,
      @TimestampConverter() DateTime assessmentDate,
      AdlType type,
      Map<String, FunctionalScore> responses,
      int totalScore,
      int maxScore,
      @TimestampConverter() DateTime? completedAt,
      String? recordedBy,
      String? notes});
}

/// @nodoc
class _$AdlAssessmentCopyWithImpl<$Res, $Val extends AdlAssessment>
    implements $AdlAssessmentCopyWith<$Res> {
  _$AdlAssessmentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdlAssessment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = null,
    Object? groupId = null,
    Object? assessmentDate = null,
    Object? type = null,
    Object? responses = null,
    Object? totalScore = null,
    Object? maxScore = null,
    Object? completedAt = freezed,
    Object? recordedBy = freezed,
    Object? notes = freezed,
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
      assessmentDate: null == assessmentDate
          ? _value.assessmentDate
          : assessmentDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as AdlType,
      responses: null == responses
          ? _value.responses
          : responses // ignore: cast_nullable_to_non_nullable
              as Map<String, FunctionalScore>,
      totalScore: null == totalScore
          ? _value.totalScore
          : totalScore // ignore: cast_nullable_to_non_nullable
              as int,
      maxScore: null == maxScore
          ? _value.maxScore
          : maxScore // ignore: cast_nullable_to_non_nullable
              as int,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      recordedBy: freezed == recordedBy
          ? _value.recordedBy
          : recordedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AdlAssessmentImplCopyWith<$Res>
    implements $AdlAssessmentCopyWith<$Res> {
  factory _$$AdlAssessmentImplCopyWith(
          _$AdlAssessmentImpl value, $Res Function(_$AdlAssessmentImpl) then) =
      __$$AdlAssessmentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String userId,
      String groupId,
      @TimestampConverter() DateTime assessmentDate,
      AdlType type,
      Map<String, FunctionalScore> responses,
      int totalScore,
      int maxScore,
      @TimestampConverter() DateTime? completedAt,
      String? recordedBy,
      String? notes});
}

/// @nodoc
class __$$AdlAssessmentImplCopyWithImpl<$Res>
    extends _$AdlAssessmentCopyWithImpl<$Res, _$AdlAssessmentImpl>
    implements _$$AdlAssessmentImplCopyWith<$Res> {
  __$$AdlAssessmentImplCopyWithImpl(
      _$AdlAssessmentImpl _value, $Res Function(_$AdlAssessmentImpl) _then)
      : super(_value, _then);

  /// Create a copy of AdlAssessment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = null,
    Object? groupId = null,
    Object? assessmentDate = null,
    Object? type = null,
    Object? responses = null,
    Object? totalScore = null,
    Object? maxScore = null,
    Object? completedAt = freezed,
    Object? recordedBy = freezed,
    Object? notes = freezed,
  }) {
    return _then(_$AdlAssessmentImpl(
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
      assessmentDate: null == assessmentDate
          ? _value.assessmentDate
          : assessmentDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as AdlType,
      responses: null == responses
          ? _value._responses
          : responses // ignore: cast_nullable_to_non_nullable
              as Map<String, FunctionalScore>,
      totalScore: null == totalScore
          ? _value.totalScore
          : totalScore // ignore: cast_nullable_to_non_nullable
              as int,
      maxScore: null == maxScore
          ? _value.maxScore
          : maxScore // ignore: cast_nullable_to_non_nullable
              as int,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      recordedBy: freezed == recordedBy
          ? _value.recordedBy
          : recordedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AdlAssessmentImpl implements _AdlAssessment {
  const _$AdlAssessmentImpl(
      {@JsonKey(name: 'id') this.id,
      required this.userId,
      required this.groupId,
      @TimestampConverter() required this.assessmentDate,
      required this.type,
      required final Map<String, FunctionalScore> responses,
      required this.totalScore,
      required this.maxScore,
      @TimestampConverter() this.completedAt,
      this.recordedBy,
      this.notes})
      : _responses = responses;

  factory _$AdlAssessmentImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdlAssessmentImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  final String userId;
  @override
  final String groupId;

  /// Date this assessment was performed
  @override
  @TimestampConverter()
  final DateTime assessmentDate;

  /// Type of assessment (ADL or IADL)
  @override
  final AdlType type;

  /// Responses to individual activities (key: activity ID, value: score)
  /// For ADL: bathing, dressing, toileting, transferring, continence, feeding
  /// For IADL: phone, shopping, food_prep, housekeeping, laundry, transport, meds, finances
  final Map<String, FunctionalScore> _responses;

  /// Responses to individual activities (key: activity ID, value: score)
  /// For ADL: bathing, dressing, toileting, transferring, continence, feeding
  /// For IADL: phone, shopping, food_prep, housekeeping, laundry, transport, meds, finances
  @override
  Map<String, FunctionalScore> get responses {
    if (_responses is EqualUnmodifiableMapView) return _responses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_responses);
  }

  /// Total numeric score (sum of all numeric values)
  @override
  final int totalScore;

  /// Maximum possible score for this assessment
  @override
  final int maxScore;

  /// When this assessment was completed
  @override
  @TimestampConverter()
  final DateTime? completedAt;

  /// Who recorded this assessment
  @override
  final String? recordedBy;

  /// Optional notes
  @override
  final String? notes;

  @override
  String toString() {
    return 'AdlAssessment(id: $id, userId: $userId, groupId: $groupId, assessmentDate: $assessmentDate, type: $type, responses: $responses, totalScore: $totalScore, maxScore: $maxScore, completedAt: $completedAt, recordedBy: $recordedBy, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdlAssessmentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.assessmentDate, assessmentDate) ||
                other.assessmentDate == assessmentDate) &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality()
                .equals(other._responses, _responses) &&
            (identical(other.totalScore, totalScore) ||
                other.totalScore == totalScore) &&
            (identical(other.maxScore, maxScore) ||
                other.maxScore == maxScore) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.recordedBy, recordedBy) ||
                other.recordedBy == recordedBy) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      groupId,
      assessmentDate,
      type,
      const DeepCollectionEquality().hash(_responses),
      totalScore,
      maxScore,
      completedAt,
      recordedBy,
      notes);

  /// Create a copy of AdlAssessment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdlAssessmentImplCopyWith<_$AdlAssessmentImpl> get copyWith =>
      __$$AdlAssessmentImplCopyWithImpl<_$AdlAssessmentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdlAssessmentImplToJson(
      this,
    );
  }
}

abstract class _AdlAssessment implements AdlAssessment {
  const factory _AdlAssessment(
      {@JsonKey(name: 'id') final String? id,
      required final String userId,
      required final String groupId,
      @TimestampConverter() required final DateTime assessmentDate,
      required final AdlType type,
      required final Map<String, FunctionalScore> responses,
      required final int totalScore,
      required final int maxScore,
      @TimestampConverter() final DateTime? completedAt,
      final String? recordedBy,
      final String? notes}) = _$AdlAssessmentImpl;

  factory _AdlAssessment.fromJson(Map<String, dynamic> json) =
      _$AdlAssessmentImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String? get id;
  @override
  String get userId;
  @override
  String get groupId;

  /// Date this assessment was performed
  @override
  @TimestampConverter()
  DateTime get assessmentDate;

  /// Type of assessment (ADL or IADL)
  @override
  AdlType get type;

  /// Responses to individual activities (key: activity ID, value: score)
  /// For ADL: bathing, dressing, toileting, transferring, continence, feeding
  /// For IADL: phone, shopping, food_prep, housekeeping, laundry, transport, meds, finances
  @override
  Map<String, FunctionalScore> get responses;

  /// Total numeric score (sum of all numeric values)
  @override
  int get totalScore;

  /// Maximum possible score for this assessment
  @override
  int get maxScore;

  /// When this assessment was completed
  @override
  @TimestampConverter()
  DateTime? get completedAt;

  /// Who recorded this assessment
  @override
  String? get recordedBy;

  /// Optional notes
  @override
  String? get notes;

  /// Create a copy of AdlAssessment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdlAssessmentImplCopyWith<_$AdlAssessmentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
