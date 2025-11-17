// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mini_cog_assessment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MiniCogAssessment _$MiniCogAssessmentFromJson(Map<String, dynamic> json) {
  return _MiniCogAssessment.fromJson(json);
}

/// @nodoc
mixin _$MiniCogAssessment {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;

  /// Date this assessment was performed
  @TimestampConverter()
  DateTime get assessmentDate => throw _privateConstructorUsedError;

  /// Recall score: Number of words recalled out of 3 (0-3)
  /// Patient is asked to remember 3 words, then recall them after clock drawing
  int get recallScore => throw _privateConstructorUsedError;

  /// Clock drawing score (0-2)
  /// 0: Abnormal (incorrect time or other errors)
  /// 2: Normal (all numbers present, hands showing correct time)
  /// In simplified version, we may just store if it was attempted
  int? get clockScore => throw _privateConstructorUsedError;

  /// URL to stored clock drawing image (optional)
  String? get clockDrawingUrl => throw _privateConstructorUsedError;

  /// Total score (0-5)
  /// If clock is normal (2): total = recall + 2
  /// If clock is abnormal (0): total = recall only
  /// Simplified: total = recall (if no clock scoring available)
  int get totalScore => throw _privateConstructorUsedError;

  /// When this assessment was completed
  @TimestampConverter()
  DateTime? get completedAt => throw _privateConstructorUsedError;

  /// Who recorded this assessment
  String? get recordedBy => throw _privateConstructorUsedError;

  /// Optional notes
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this MiniCogAssessment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MiniCogAssessment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MiniCogAssessmentCopyWith<MiniCogAssessment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MiniCogAssessmentCopyWith<$Res> {
  factory $MiniCogAssessmentCopyWith(
          MiniCogAssessment value, $Res Function(MiniCogAssessment) then) =
      _$MiniCogAssessmentCopyWithImpl<$Res, MiniCogAssessment>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String userId,
      String groupId,
      @TimestampConverter() DateTime assessmentDate,
      int recallScore,
      int? clockScore,
      String? clockDrawingUrl,
      int totalScore,
      @TimestampConverter() DateTime? completedAt,
      String? recordedBy,
      String? notes});
}

/// @nodoc
class _$MiniCogAssessmentCopyWithImpl<$Res, $Val extends MiniCogAssessment>
    implements $MiniCogAssessmentCopyWith<$Res> {
  _$MiniCogAssessmentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MiniCogAssessment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = null,
    Object? groupId = null,
    Object? assessmentDate = null,
    Object? recallScore = null,
    Object? clockScore = freezed,
    Object? clockDrawingUrl = freezed,
    Object? totalScore = null,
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
      recallScore: null == recallScore
          ? _value.recallScore
          : recallScore // ignore: cast_nullable_to_non_nullable
              as int,
      clockScore: freezed == clockScore
          ? _value.clockScore
          : clockScore // ignore: cast_nullable_to_non_nullable
              as int?,
      clockDrawingUrl: freezed == clockDrawingUrl
          ? _value.clockDrawingUrl
          : clockDrawingUrl // ignore: cast_nullable_to_non_nullable
              as String?,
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
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MiniCogAssessmentImplCopyWith<$Res>
    implements $MiniCogAssessmentCopyWith<$Res> {
  factory _$$MiniCogAssessmentImplCopyWith(_$MiniCogAssessmentImpl value,
          $Res Function(_$MiniCogAssessmentImpl) then) =
      __$$MiniCogAssessmentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String userId,
      String groupId,
      @TimestampConverter() DateTime assessmentDate,
      int recallScore,
      int? clockScore,
      String? clockDrawingUrl,
      int totalScore,
      @TimestampConverter() DateTime? completedAt,
      String? recordedBy,
      String? notes});
}

/// @nodoc
class __$$MiniCogAssessmentImplCopyWithImpl<$Res>
    extends _$MiniCogAssessmentCopyWithImpl<$Res, _$MiniCogAssessmentImpl>
    implements _$$MiniCogAssessmentImplCopyWith<$Res> {
  __$$MiniCogAssessmentImplCopyWithImpl(_$MiniCogAssessmentImpl _value,
      $Res Function(_$MiniCogAssessmentImpl) _then)
      : super(_value, _then);

  /// Create a copy of MiniCogAssessment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = null,
    Object? groupId = null,
    Object? assessmentDate = null,
    Object? recallScore = null,
    Object? clockScore = freezed,
    Object? clockDrawingUrl = freezed,
    Object? totalScore = null,
    Object? completedAt = freezed,
    Object? recordedBy = freezed,
    Object? notes = freezed,
  }) {
    return _then(_$MiniCogAssessmentImpl(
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
      recallScore: null == recallScore
          ? _value.recallScore
          : recallScore // ignore: cast_nullable_to_non_nullable
              as int,
      clockScore: freezed == clockScore
          ? _value.clockScore
          : clockScore // ignore: cast_nullable_to_non_nullable
              as int?,
      clockDrawingUrl: freezed == clockDrawingUrl
          ? _value.clockDrawingUrl
          : clockDrawingUrl // ignore: cast_nullable_to_non_nullable
              as String?,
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
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MiniCogAssessmentImpl implements _MiniCogAssessment {
  const _$MiniCogAssessmentImpl(
      {@JsonKey(name: 'id') this.id,
      required this.userId,
      required this.groupId,
      @TimestampConverter() required this.assessmentDate,
      required this.recallScore,
      this.clockScore,
      this.clockDrawingUrl,
      required this.totalScore,
      @TimestampConverter() this.completedAt,
      this.recordedBy,
      this.notes});

  factory _$MiniCogAssessmentImpl.fromJson(Map<String, dynamic> json) =>
      _$$MiniCogAssessmentImplFromJson(json);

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

  /// Recall score: Number of words recalled out of 3 (0-3)
  /// Patient is asked to remember 3 words, then recall them after clock drawing
  @override
  final int recallScore;

  /// Clock drawing score (0-2)
  /// 0: Abnormal (incorrect time or other errors)
  /// 2: Normal (all numbers present, hands showing correct time)
  /// In simplified version, we may just store if it was attempted
  @override
  final int? clockScore;

  /// URL to stored clock drawing image (optional)
  @override
  final String? clockDrawingUrl;

  /// Total score (0-5)
  /// If clock is normal (2): total = recall + 2
  /// If clock is abnormal (0): total = recall only
  /// Simplified: total = recall (if no clock scoring available)
  @override
  final int totalScore;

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
    return 'MiniCogAssessment(id: $id, userId: $userId, groupId: $groupId, assessmentDate: $assessmentDate, recallScore: $recallScore, clockScore: $clockScore, clockDrawingUrl: $clockDrawingUrl, totalScore: $totalScore, completedAt: $completedAt, recordedBy: $recordedBy, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MiniCogAssessmentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.assessmentDate, assessmentDate) ||
                other.assessmentDate == assessmentDate) &&
            (identical(other.recallScore, recallScore) ||
                other.recallScore == recallScore) &&
            (identical(other.clockScore, clockScore) ||
                other.clockScore == clockScore) &&
            (identical(other.clockDrawingUrl, clockDrawingUrl) ||
                other.clockDrawingUrl == clockDrawingUrl) &&
            (identical(other.totalScore, totalScore) ||
                other.totalScore == totalScore) &&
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
      recallScore,
      clockScore,
      clockDrawingUrl,
      totalScore,
      completedAt,
      recordedBy,
      notes);

  /// Create a copy of MiniCogAssessment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MiniCogAssessmentImplCopyWith<_$MiniCogAssessmentImpl> get copyWith =>
      __$$MiniCogAssessmentImplCopyWithImpl<_$MiniCogAssessmentImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MiniCogAssessmentImplToJson(
      this,
    );
  }
}

abstract class _MiniCogAssessment implements MiniCogAssessment {
  const factory _MiniCogAssessment(
      {@JsonKey(name: 'id') final String? id,
      required final String userId,
      required final String groupId,
      @TimestampConverter() required final DateTime assessmentDate,
      required final int recallScore,
      final int? clockScore,
      final String? clockDrawingUrl,
      required final int totalScore,
      @TimestampConverter() final DateTime? completedAt,
      final String? recordedBy,
      final String? notes}) = _$MiniCogAssessmentImpl;

  factory _MiniCogAssessment.fromJson(Map<String, dynamic> json) =
      _$MiniCogAssessmentImpl.fromJson;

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

  /// Recall score: Number of words recalled out of 3 (0-3)
  /// Patient is asked to remember 3 words, then recall them after clock drawing
  @override
  int get recallScore;

  /// Clock drawing score (0-2)
  /// 0: Abnormal (incorrect time or other errors)
  /// 2: Normal (all numbers present, hands showing correct time)
  /// In simplified version, we may just store if it was attempted
  @override
  int? get clockScore;

  /// URL to stored clock drawing image (optional)
  @override
  String? get clockDrawingUrl;

  /// Total score (0-5)
  /// If clock is normal (2): total = recall + 2
  /// If clock is abnormal (0): total = recall only
  /// Simplified: total = recall (if no clock scoring available)
  @override
  int get totalScore;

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

  /// Create a copy of MiniCogAssessment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MiniCogAssessmentImplCopyWith<_$MiniCogAssessmentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
