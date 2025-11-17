// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'npiq_assessment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NpiqDomain _$NpiqDomainFromJson(Map<String, dynamic> json) {
  return _NpiqDomain.fromJson(json);
}

/// @nodoc
mixin _$NpiqDomain {
  /// Domain name (e.g., "delusions", "hallucinations")
  String get name => throw _privateConstructorUsedError;

  /// Whether this symptom is present
  bool get isPresent => throw _privateConstructorUsedError;

  /// Severity rating (1-3) if present
  /// 1: Mild, 2: Moderate, 3: Severe
  int get severity => throw _privateConstructorUsedError;

  /// Caregiver distress rating (0-5)
  /// 0: Not distressing at all
  /// 1: Minimal, 2: Mild, 3: Moderate, 4: Severe, 5: Very severe/extreme
  int get distress => throw _privateConstructorUsedError;

  /// Serializes this NpiqDomain to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NpiqDomain
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NpiqDomainCopyWith<NpiqDomain> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NpiqDomainCopyWith<$Res> {
  factory $NpiqDomainCopyWith(
          NpiqDomain value, $Res Function(NpiqDomain) then) =
      _$NpiqDomainCopyWithImpl<$Res, NpiqDomain>;
  @useResult
  $Res call({String name, bool isPresent, int severity, int distress});
}

/// @nodoc
class _$NpiqDomainCopyWithImpl<$Res, $Val extends NpiqDomain>
    implements $NpiqDomainCopyWith<$Res> {
  _$NpiqDomainCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NpiqDomain
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? isPresent = null,
    Object? severity = null,
    Object? distress = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      isPresent: null == isPresent
          ? _value.isPresent
          : isPresent // ignore: cast_nullable_to_non_nullable
              as bool,
      severity: null == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as int,
      distress: null == distress
          ? _value.distress
          : distress // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NpiqDomainImplCopyWith<$Res>
    implements $NpiqDomainCopyWith<$Res> {
  factory _$$NpiqDomainImplCopyWith(
          _$NpiqDomainImpl value, $Res Function(_$NpiqDomainImpl) then) =
      __$$NpiqDomainImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, bool isPresent, int severity, int distress});
}

/// @nodoc
class __$$NpiqDomainImplCopyWithImpl<$Res>
    extends _$NpiqDomainCopyWithImpl<$Res, _$NpiqDomainImpl>
    implements _$$NpiqDomainImplCopyWith<$Res> {
  __$$NpiqDomainImplCopyWithImpl(
      _$NpiqDomainImpl _value, $Res Function(_$NpiqDomainImpl) _then)
      : super(_value, _then);

  /// Create a copy of NpiqDomain
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? isPresent = null,
    Object? severity = null,
    Object? distress = null,
  }) {
    return _then(_$NpiqDomainImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      isPresent: null == isPresent
          ? _value.isPresent
          : isPresent // ignore: cast_nullable_to_non_nullable
              as bool,
      severity: null == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as int,
      distress: null == distress
          ? _value.distress
          : distress // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NpiqDomainImpl implements _NpiqDomain {
  const _$NpiqDomainImpl(
      {required this.name,
      required this.isPresent,
      this.severity = 0,
      this.distress = 0});

  factory _$NpiqDomainImpl.fromJson(Map<String, dynamic> json) =>
      _$$NpiqDomainImplFromJson(json);

  /// Domain name (e.g., "delusions", "hallucinations")
  @override
  final String name;

  /// Whether this symptom is present
  @override
  final bool isPresent;

  /// Severity rating (1-3) if present
  /// 1: Mild, 2: Moderate, 3: Severe
  @override
  @JsonKey()
  final int severity;

  /// Caregiver distress rating (0-5)
  /// 0: Not distressing at all
  /// 1: Minimal, 2: Mild, 3: Moderate, 4: Severe, 5: Very severe/extreme
  @override
  @JsonKey()
  final int distress;

  @override
  String toString() {
    return 'NpiqDomain(name: $name, isPresent: $isPresent, severity: $severity, distress: $distress)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NpiqDomainImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isPresent, isPresent) ||
                other.isPresent == isPresent) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.distress, distress) ||
                other.distress == distress));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, isPresent, severity, distress);

  /// Create a copy of NpiqDomain
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NpiqDomainImplCopyWith<_$NpiqDomainImpl> get copyWith =>
      __$$NpiqDomainImplCopyWithImpl<_$NpiqDomainImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NpiqDomainImplToJson(
      this,
    );
  }
}

abstract class _NpiqDomain implements NpiqDomain {
  const factory _NpiqDomain(
      {required final String name,
      required final bool isPresent,
      final int severity,
      final int distress}) = _$NpiqDomainImpl;

  factory _NpiqDomain.fromJson(Map<String, dynamic> json) =
      _$NpiqDomainImpl.fromJson;

  /// Domain name (e.g., "delusions", "hallucinations")
  @override
  String get name;

  /// Whether this symptom is present
  @override
  bool get isPresent;

  /// Severity rating (1-3) if present
  /// 1: Mild, 2: Moderate, 3: Severe
  @override
  int get severity;

  /// Caregiver distress rating (0-5)
  /// 0: Not distressing at all
  /// 1: Minimal, 2: Mild, 3: Moderate, 4: Severe, 5: Very severe/extreme
  @override
  int get distress;

  /// Create a copy of NpiqDomain
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NpiqDomainImplCopyWith<_$NpiqDomainImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NpiqAssessment _$NpiqAssessmentFromJson(Map<String, dynamic> json) {
  return _NpiqAssessment.fromJson(json);
}

/// @nodoc
mixin _$NpiqAssessment {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;

  /// Date this assessment was performed (usually monthly)
  @TimestampConverter()
  DateTime get assessmentDate => throw _privateConstructorUsedError;

  /// List of all 12 domains with their ratings
  List<NpiqDomain> get domains => throw _privateConstructorUsedError;

  /// Total severity score (sum of all severity ratings, max 36)
  int get severityTotal => throw _privateConstructorUsedError;

  /// Total distress score (sum of all distress ratings, max 60)
  int get distressTotal => throw _privateConstructorUsedError;

  /// When this assessment was completed
  @TimestampConverter()
  DateTime? get completedAt => throw _privateConstructorUsedError;

  /// Who recorded this assessment
  String? get recordedBy => throw _privateConstructorUsedError;

  /// Optional notes
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this NpiqAssessment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NpiqAssessment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NpiqAssessmentCopyWith<NpiqAssessment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NpiqAssessmentCopyWith<$Res> {
  factory $NpiqAssessmentCopyWith(
          NpiqAssessment value, $Res Function(NpiqAssessment) then) =
      _$NpiqAssessmentCopyWithImpl<$Res, NpiqAssessment>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String userId,
      String groupId,
      @TimestampConverter() DateTime assessmentDate,
      List<NpiqDomain> domains,
      int severityTotal,
      int distressTotal,
      @TimestampConverter() DateTime? completedAt,
      String? recordedBy,
      String? notes});
}

/// @nodoc
class _$NpiqAssessmentCopyWithImpl<$Res, $Val extends NpiqAssessment>
    implements $NpiqAssessmentCopyWith<$Res> {
  _$NpiqAssessmentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NpiqAssessment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = null,
    Object? groupId = null,
    Object? assessmentDate = null,
    Object? domains = null,
    Object? severityTotal = null,
    Object? distressTotal = null,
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
      domains: null == domains
          ? _value.domains
          : domains // ignore: cast_nullable_to_non_nullable
              as List<NpiqDomain>,
      severityTotal: null == severityTotal
          ? _value.severityTotal
          : severityTotal // ignore: cast_nullable_to_non_nullable
              as int,
      distressTotal: null == distressTotal
          ? _value.distressTotal
          : distressTotal // ignore: cast_nullable_to_non_nullable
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
abstract class _$$NpiqAssessmentImplCopyWith<$Res>
    implements $NpiqAssessmentCopyWith<$Res> {
  factory _$$NpiqAssessmentImplCopyWith(_$NpiqAssessmentImpl value,
          $Res Function(_$NpiqAssessmentImpl) then) =
      __$$NpiqAssessmentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String userId,
      String groupId,
      @TimestampConverter() DateTime assessmentDate,
      List<NpiqDomain> domains,
      int severityTotal,
      int distressTotal,
      @TimestampConverter() DateTime? completedAt,
      String? recordedBy,
      String? notes});
}

/// @nodoc
class __$$NpiqAssessmentImplCopyWithImpl<$Res>
    extends _$NpiqAssessmentCopyWithImpl<$Res, _$NpiqAssessmentImpl>
    implements _$$NpiqAssessmentImplCopyWith<$Res> {
  __$$NpiqAssessmentImplCopyWithImpl(
      _$NpiqAssessmentImpl _value, $Res Function(_$NpiqAssessmentImpl) _then)
      : super(_value, _then);

  /// Create a copy of NpiqAssessment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = null,
    Object? groupId = null,
    Object? assessmentDate = null,
    Object? domains = null,
    Object? severityTotal = null,
    Object? distressTotal = null,
    Object? completedAt = freezed,
    Object? recordedBy = freezed,
    Object? notes = freezed,
  }) {
    return _then(_$NpiqAssessmentImpl(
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
      domains: null == domains
          ? _value._domains
          : domains // ignore: cast_nullable_to_non_nullable
              as List<NpiqDomain>,
      severityTotal: null == severityTotal
          ? _value.severityTotal
          : severityTotal // ignore: cast_nullable_to_non_nullable
              as int,
      distressTotal: null == distressTotal
          ? _value.distressTotal
          : distressTotal // ignore: cast_nullable_to_non_nullable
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
class _$NpiqAssessmentImpl implements _NpiqAssessment {
  const _$NpiqAssessmentImpl(
      {@JsonKey(name: 'id') this.id,
      required this.userId,
      required this.groupId,
      @TimestampConverter() required this.assessmentDate,
      required final List<NpiqDomain> domains,
      required this.severityTotal,
      required this.distressTotal,
      @TimestampConverter() this.completedAt,
      this.recordedBy,
      this.notes})
      : _domains = domains;

  factory _$NpiqAssessmentImpl.fromJson(Map<String, dynamic> json) =>
      _$$NpiqAssessmentImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  final String userId;
  @override
  final String groupId;

  /// Date this assessment was performed (usually monthly)
  @override
  @TimestampConverter()
  final DateTime assessmentDate;

  /// List of all 12 domains with their ratings
  final List<NpiqDomain> _domains;

  /// List of all 12 domains with their ratings
  @override
  List<NpiqDomain> get domains {
    if (_domains is EqualUnmodifiableListView) return _domains;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_domains);
  }

  /// Total severity score (sum of all severity ratings, max 36)
  @override
  final int severityTotal;

  /// Total distress score (sum of all distress ratings, max 60)
  @override
  final int distressTotal;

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
    return 'NpiqAssessment(id: $id, userId: $userId, groupId: $groupId, assessmentDate: $assessmentDate, domains: $domains, severityTotal: $severityTotal, distressTotal: $distressTotal, completedAt: $completedAt, recordedBy: $recordedBy, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NpiqAssessmentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.assessmentDate, assessmentDate) ||
                other.assessmentDate == assessmentDate) &&
            const DeepCollectionEquality().equals(other._domains, _domains) &&
            (identical(other.severityTotal, severityTotal) ||
                other.severityTotal == severityTotal) &&
            (identical(other.distressTotal, distressTotal) ||
                other.distressTotal == distressTotal) &&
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
      const DeepCollectionEquality().hash(_domains),
      severityTotal,
      distressTotal,
      completedAt,
      recordedBy,
      notes);

  /// Create a copy of NpiqAssessment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NpiqAssessmentImplCopyWith<_$NpiqAssessmentImpl> get copyWith =>
      __$$NpiqAssessmentImplCopyWithImpl<_$NpiqAssessmentImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NpiqAssessmentImplToJson(
      this,
    );
  }
}

abstract class _NpiqAssessment implements NpiqAssessment {
  const factory _NpiqAssessment(
      {@JsonKey(name: 'id') final String? id,
      required final String userId,
      required final String groupId,
      @TimestampConverter() required final DateTime assessmentDate,
      required final List<NpiqDomain> domains,
      required final int severityTotal,
      required final int distressTotal,
      @TimestampConverter() final DateTime? completedAt,
      final String? recordedBy,
      final String? notes}) = _$NpiqAssessmentImpl;

  factory _NpiqAssessment.fromJson(Map<String, dynamic> json) =
      _$NpiqAssessmentImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String? get id;
  @override
  String get userId;
  @override
  String get groupId;

  /// Date this assessment was performed (usually monthly)
  @override
  @TimestampConverter()
  DateTime get assessmentDate;

  /// List of all 12 domains with their ratings
  @override
  List<NpiqDomain> get domains;

  /// Total severity score (sum of all severity ratings, max 36)
  @override
  int get severityTotal;

  /// Total distress score (sum of all distress ratings, max 60)
  @override
  int get distressTotal;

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

  /// Create a copy of NpiqAssessment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NpiqAssessmentImplCopyWith<_$NpiqAssessmentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
