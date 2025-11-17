// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gds5_assessment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Gds5Assessment _$Gds5AssessmentFromJson(Map<String, dynamic> json) {
  return _Gds5Assessment.fromJson(json);
}

/// @nodoc
mixin _$Gds5Assessment {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;

  /// Date this assessment was started (week start date)
  @TimestampConverter()
  DateTime get assessmentDate => throw _privateConstructorUsedError;

  /// Answers to the 5 questions (key: question index 0-4, value: true/false)
  /// Questions:
  /// 0. "Are you basically satisfied with your life?" (No = concerning)
  /// 1. "Do you feel that your life is empty?" (Yes = concerning)
  /// 2. "Are you afraid that something bad is going to happen to you?" (Yes = concerning)
  /// 3. "Do you feel happy most of the time?" (No = concerning)
  /// 4. "Do you often feel helpless?" (Yes = concerning)
  Map<String, bool> get answers => throw _privateConstructorUsedError;

  /// Total score (0-5): number of "concerning" answers
  int get totalScore => throw _privateConstructorUsedError;

  /// When this assessment was completed
  @TimestampConverter()
  DateTime? get completedAt => throw _privateConstructorUsedError;

  /// Who recorded this assessment
  String? get recordedBy => throw _privateConstructorUsedError;

  /// Serializes this Gds5Assessment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Gds5Assessment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $Gds5AssessmentCopyWith<Gds5Assessment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $Gds5AssessmentCopyWith<$Res> {
  factory $Gds5AssessmentCopyWith(
          Gds5Assessment value, $Res Function(Gds5Assessment) then) =
      _$Gds5AssessmentCopyWithImpl<$Res, Gds5Assessment>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String userId,
      String groupId,
      @TimestampConverter() DateTime assessmentDate,
      Map<String, bool> answers,
      int totalScore,
      @TimestampConverter() DateTime? completedAt,
      String? recordedBy});
}

/// @nodoc
class _$Gds5AssessmentCopyWithImpl<$Res, $Val extends Gds5Assessment>
    implements $Gds5AssessmentCopyWith<$Res> {
  _$Gds5AssessmentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Gds5Assessment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = null,
    Object? groupId = null,
    Object? assessmentDate = null,
    Object? answers = null,
    Object? totalScore = null,
    Object? completedAt = freezed,
    Object? recordedBy = freezed,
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
      answers: null == answers
          ? _value.answers
          : answers // ignore: cast_nullable_to_non_nullable
              as Map<String, bool>,
      totalScore: null == totalScore
          ? _value.totalScore
          : totalScore // ignore: cast_nullable_to_non_nullable
              as int,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      recordedBy: freezed == recordedBy
          ? _value.recordedBy
          : recordedBy // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$Gds5AssessmentImplCopyWith<$Res>
    implements $Gds5AssessmentCopyWith<$Res> {
  factory _$$Gds5AssessmentImplCopyWith(_$Gds5AssessmentImpl value,
          $Res Function(_$Gds5AssessmentImpl) then) =
      __$$Gds5AssessmentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String userId,
      String groupId,
      @TimestampConverter() DateTime assessmentDate,
      Map<String, bool> answers,
      int totalScore,
      @TimestampConverter() DateTime? completedAt,
      String? recordedBy});
}

/// @nodoc
class __$$Gds5AssessmentImplCopyWithImpl<$Res>
    extends _$Gds5AssessmentCopyWithImpl<$Res, _$Gds5AssessmentImpl>
    implements _$$Gds5AssessmentImplCopyWith<$Res> {
  __$$Gds5AssessmentImplCopyWithImpl(
      _$Gds5AssessmentImpl _value, $Res Function(_$Gds5AssessmentImpl) _then)
      : super(_value, _then);

  /// Create a copy of Gds5Assessment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = null,
    Object? groupId = null,
    Object? assessmentDate = null,
    Object? answers = null,
    Object? totalScore = null,
    Object? completedAt = freezed,
    Object? recordedBy = freezed,
  }) {
    return _then(_$Gds5AssessmentImpl(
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
      answers: null == answers
          ? _value._answers
          : answers // ignore: cast_nullable_to_non_nullable
              as Map<String, bool>,
      totalScore: null == totalScore
          ? _value.totalScore
          : totalScore // ignore: cast_nullable_to_non_nullable
              as int,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      recordedBy: freezed == recordedBy
          ? _value.recordedBy
          : recordedBy // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$Gds5AssessmentImpl implements _Gds5Assessment {
  const _$Gds5AssessmentImpl(
      {@JsonKey(name: 'id') this.id,
      required this.userId,
      required this.groupId,
      @TimestampConverter() required this.assessmentDate,
      required final Map<String, bool> answers,
      required this.totalScore,
      @TimestampConverter() this.completedAt,
      this.recordedBy})
      : _answers = answers;

  factory _$Gds5AssessmentImpl.fromJson(Map<String, dynamic> json) =>
      _$$Gds5AssessmentImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  final String userId;
  @override
  final String groupId;

  /// Date this assessment was started (week start date)
  @override
  @TimestampConverter()
  final DateTime assessmentDate;

  /// Answers to the 5 questions (key: question index 0-4, value: true/false)
  /// Questions:
  /// 0. "Are you basically satisfied with your life?" (No = concerning)
  /// 1. "Do you feel that your life is empty?" (Yes = concerning)
  /// 2. "Are you afraid that something bad is going to happen to you?" (Yes = concerning)
  /// 3. "Do you feel happy most of the time?" (No = concerning)
  /// 4. "Do you often feel helpless?" (Yes = concerning)
  final Map<String, bool> _answers;

  /// Answers to the 5 questions (key: question index 0-4, value: true/false)
  /// Questions:
  /// 0. "Are you basically satisfied with your life?" (No = concerning)
  /// 1. "Do you feel that your life is empty?" (Yes = concerning)
  /// 2. "Are you afraid that something bad is going to happen to you?" (Yes = concerning)
  /// 3. "Do you feel happy most of the time?" (No = concerning)
  /// 4. "Do you often feel helpless?" (Yes = concerning)
  @override
  Map<String, bool> get answers {
    if (_answers is EqualUnmodifiableMapView) return _answers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_answers);
  }

  /// Total score (0-5): number of "concerning" answers
  @override
  final int totalScore;

  /// When this assessment was completed
  @override
  @TimestampConverter()
  final DateTime? completedAt;

  /// Who recorded this assessment
  @override
  final String? recordedBy;

  @override
  String toString() {
    return 'Gds5Assessment(id: $id, userId: $userId, groupId: $groupId, assessmentDate: $assessmentDate, answers: $answers, totalScore: $totalScore, completedAt: $completedAt, recordedBy: $recordedBy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$Gds5AssessmentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.assessmentDate, assessmentDate) ||
                other.assessmentDate == assessmentDate) &&
            const DeepCollectionEquality().equals(other._answers, _answers) &&
            (identical(other.totalScore, totalScore) ||
                other.totalScore == totalScore) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.recordedBy, recordedBy) ||
                other.recordedBy == recordedBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      groupId,
      assessmentDate,
      const DeepCollectionEquality().hash(_answers),
      totalScore,
      completedAt,
      recordedBy);

  /// Create a copy of Gds5Assessment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$Gds5AssessmentImplCopyWith<_$Gds5AssessmentImpl> get copyWith =>
      __$$Gds5AssessmentImplCopyWithImpl<_$Gds5AssessmentImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$Gds5AssessmentImplToJson(
      this,
    );
  }
}

abstract class _Gds5Assessment implements Gds5Assessment {
  const factory _Gds5Assessment(
      {@JsonKey(name: 'id') final String? id,
      required final String userId,
      required final String groupId,
      @TimestampConverter() required final DateTime assessmentDate,
      required final Map<String, bool> answers,
      required final int totalScore,
      @TimestampConverter() final DateTime? completedAt,
      final String? recordedBy}) = _$Gds5AssessmentImpl;

  factory _Gds5Assessment.fromJson(Map<String, dynamic> json) =
      _$Gds5AssessmentImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String? get id;
  @override
  String get userId;
  @override
  String get groupId;

  /// Date this assessment was started (week start date)
  @override
  @TimestampConverter()
  DateTime get assessmentDate;

  /// Answers to the 5 questions (key: question index 0-4, value: true/false)
  /// Questions:
  /// 0. "Are you basically satisfied with your life?" (No = concerning)
  /// 1. "Do you feel that your life is empty?" (Yes = concerning)
  /// 2. "Are you afraid that something bad is going to happen to you?" (Yes = concerning)
  /// 3. "Do you feel happy most of the time?" (No = concerning)
  /// 4. "Do you often feel helpless?" (Yes = concerning)
  @override
  Map<String, bool> get answers;

  /// Total score (0-5): number of "concerning" answers
  @override
  int get totalScore;

  /// When this assessment was completed
  @override
  @TimestampConverter()
  DateTime? get completedAt;

  /// Who recorded this assessment
  @override
  String? get recordedBy;

  /// Create a copy of Gds5Assessment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$Gds5AssessmentImplCopyWith<_$Gds5AssessmentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
