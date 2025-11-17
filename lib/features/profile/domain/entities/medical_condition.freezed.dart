// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'medical_condition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MedicalCondition _$MedicalConditionFromJson(Map<String, dynamic> json) {
  return _MedicalCondition.fromJson(json);
}

/// @nodoc
mixin _$MedicalCondition {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  String get patientId => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;

  /// Condition name (e.g., "Hypertension", "Type 2 Diabetes")
  String get name => throw _privateConstructorUsedError;

  /// When this condition was first diagnosed
  @TimestampConverter()
  DateTime? get diagnosisDate => throw _privateConstructorUsedError;

  /// Severity level
  ConditionSeverity get severity => throw _privateConstructorUsedError;

  /// Additional notes about the condition
  String? get notes => throw _privateConstructorUsedError;

  /// Whether this condition is currently active
  bool get isActive => throw _privateConstructorUsedError;

  /// Treatment/medication for this condition
  String? get treatment => throw _privateConstructorUsedError;

  /// Created timestamp
  @TimestampConverter()
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Last updated timestamp
  @TimestampConverter()
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this MedicalCondition to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MedicalCondition
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MedicalConditionCopyWith<MedicalCondition> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MedicalConditionCopyWith<$Res> {
  factory $MedicalConditionCopyWith(
          MedicalCondition value, $Res Function(MedicalCondition) then) =
      _$MedicalConditionCopyWithImpl<$Res, MedicalCondition>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String patientId,
      String groupId,
      String name,
      @TimestampConverter() DateTime? diagnosisDate,
      ConditionSeverity severity,
      String? notes,
      bool isActive,
      String? treatment,
      @TimestampConverter() DateTime? createdAt,
      @TimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class _$MedicalConditionCopyWithImpl<$Res, $Val extends MedicalCondition>
    implements $MedicalConditionCopyWith<$Res> {
  _$MedicalConditionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MedicalCondition
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? patientId = null,
    Object? groupId = null,
    Object? name = null,
    Object? diagnosisDate = freezed,
    Object? severity = null,
    Object? notes = freezed,
    Object? isActive = null,
    Object? treatment = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      patientId: null == patientId
          ? _value.patientId
          : patientId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      diagnosisDate: freezed == diagnosisDate
          ? _value.diagnosisDate
          : diagnosisDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      severity: null == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as ConditionSeverity,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      treatment: freezed == treatment
          ? _value.treatment
          : treatment // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MedicalConditionImplCopyWith<$Res>
    implements $MedicalConditionCopyWith<$Res> {
  factory _$$MedicalConditionImplCopyWith(_$MedicalConditionImpl value,
          $Res Function(_$MedicalConditionImpl) then) =
      __$$MedicalConditionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String patientId,
      String groupId,
      String name,
      @TimestampConverter() DateTime? diagnosisDate,
      ConditionSeverity severity,
      String? notes,
      bool isActive,
      String? treatment,
      @TimestampConverter() DateTime? createdAt,
      @TimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class __$$MedicalConditionImplCopyWithImpl<$Res>
    extends _$MedicalConditionCopyWithImpl<$Res, _$MedicalConditionImpl>
    implements _$$MedicalConditionImplCopyWith<$Res> {
  __$$MedicalConditionImplCopyWithImpl(_$MedicalConditionImpl _value,
      $Res Function(_$MedicalConditionImpl) _then)
      : super(_value, _then);

  /// Create a copy of MedicalCondition
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? patientId = null,
    Object? groupId = null,
    Object? name = null,
    Object? diagnosisDate = freezed,
    Object? severity = null,
    Object? notes = freezed,
    Object? isActive = null,
    Object? treatment = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$MedicalConditionImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      patientId: null == patientId
          ? _value.patientId
          : patientId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      diagnosisDate: freezed == diagnosisDate
          ? _value.diagnosisDate
          : diagnosisDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      severity: null == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as ConditionSeverity,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      treatment: freezed == treatment
          ? _value.treatment
          : treatment // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MedicalConditionImpl implements _MedicalCondition {
  const _$MedicalConditionImpl(
      {@JsonKey(name: 'id') this.id,
      required this.patientId,
      required this.groupId,
      required this.name,
      @TimestampConverter() this.diagnosisDate,
      this.severity = ConditionSeverity.moderate,
      this.notes,
      this.isActive = true,
      this.treatment,
      @TimestampConverter() this.createdAt,
      @TimestampConverter() this.updatedAt});

  factory _$MedicalConditionImpl.fromJson(Map<String, dynamic> json) =>
      _$$MedicalConditionImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  final String patientId;
  @override
  final String groupId;

  /// Condition name (e.g., "Hypertension", "Type 2 Diabetes")
  @override
  final String name;

  /// When this condition was first diagnosed
  @override
  @TimestampConverter()
  final DateTime? diagnosisDate;

  /// Severity level
  @override
  @JsonKey()
  final ConditionSeverity severity;

  /// Additional notes about the condition
  @override
  final String? notes;

  /// Whether this condition is currently active
  @override
  @JsonKey()
  final bool isActive;

  /// Treatment/medication for this condition
  @override
  final String? treatment;

  /// Created timestamp
  @override
  @TimestampConverter()
  final DateTime? createdAt;

  /// Last updated timestamp
  @override
  @TimestampConverter()
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'MedicalCondition(id: $id, patientId: $patientId, groupId: $groupId, name: $name, diagnosisDate: $diagnosisDate, severity: $severity, notes: $notes, isActive: $isActive, treatment: $treatment, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MedicalConditionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.patientId, patientId) ||
                other.patientId == patientId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.diagnosisDate, diagnosisDate) ||
                other.diagnosisDate == diagnosisDate) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.treatment, treatment) ||
                other.treatment == treatment) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      patientId,
      groupId,
      name,
      diagnosisDate,
      severity,
      notes,
      isActive,
      treatment,
      createdAt,
      updatedAt);

  /// Create a copy of MedicalCondition
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MedicalConditionImplCopyWith<_$MedicalConditionImpl> get copyWith =>
      __$$MedicalConditionImplCopyWithImpl<_$MedicalConditionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MedicalConditionImplToJson(
      this,
    );
  }
}

abstract class _MedicalCondition implements MedicalCondition {
  const factory _MedicalCondition(
          {@JsonKey(name: 'id') final String? id,
          required final String patientId,
          required final String groupId,
          required final String name,
          @TimestampConverter() final DateTime? diagnosisDate,
          final ConditionSeverity severity,
          final String? notes,
          final bool isActive,
          final String? treatment,
          @TimestampConverter() final DateTime? createdAt,
          @TimestampConverter() final DateTime? updatedAt}) =
      _$MedicalConditionImpl;

  factory _MedicalCondition.fromJson(Map<String, dynamic> json) =
      _$MedicalConditionImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String? get id;
  @override
  String get patientId;
  @override
  String get groupId;

  /// Condition name (e.g., "Hypertension", "Type 2 Diabetes")
  @override
  String get name;

  /// When this condition was first diagnosed
  @override
  @TimestampConverter()
  DateTime? get diagnosisDate;

  /// Severity level
  @override
  ConditionSeverity get severity;

  /// Additional notes about the condition
  @override
  String? get notes;

  /// Whether this condition is currently active
  @override
  bool get isActive;

  /// Treatment/medication for this condition
  @override
  String? get treatment;

  /// Created timestamp
  @override
  @TimestampConverter()
  DateTime? get createdAt;

  /// Last updated timestamp
  @override
  @TimestampConverter()
  DateTime? get updatedAt;

  /// Create a copy of MedicalCondition
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MedicalConditionImplCopyWith<_$MedicalConditionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
