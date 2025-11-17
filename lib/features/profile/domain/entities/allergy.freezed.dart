// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'allergy.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Allergy _$AllergyFromJson(Map<String, dynamic> json) {
  return _Allergy.fromJson(json);
}

/// @nodoc
mixin _$Allergy {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  String get patientId => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;

  /// Name of the allergen (e.g., "Penicillin", "Peanuts", "Pollen")
  String get allergen => throw _privateConstructorUsedError;

  /// Type of allergy
  AllergyType get allergyType => throw _privateConstructorUsedError;

  /// Severity level
  AllergySeverity get severity => throw _privateConstructorUsedError;

  /// Description of the reaction
  String? get reaction => throw _privateConstructorUsedError;

  /// Additional notes
  String? get notes => throw _privateConstructorUsedError;

  /// When this allergy was first identified
  @TimestampConverter()
  DateTime? get identifiedDate => throw _privateConstructorUsedError;

  /// Whether this allergy is currently active
  bool get isActive => throw _privateConstructorUsedError;

  /// Created timestamp
  @TimestampConverter()
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Last updated timestamp
  @TimestampConverter()
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this Allergy to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Allergy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AllergyCopyWith<Allergy> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AllergyCopyWith<$Res> {
  factory $AllergyCopyWith(Allergy value, $Res Function(Allergy) then) =
      _$AllergyCopyWithImpl<$Res, Allergy>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String patientId,
      String groupId,
      String allergen,
      AllergyType allergyType,
      AllergySeverity severity,
      String? reaction,
      String? notes,
      @TimestampConverter() DateTime? identifiedDate,
      bool isActive,
      @TimestampConverter() DateTime? createdAt,
      @TimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class _$AllergyCopyWithImpl<$Res, $Val extends Allergy>
    implements $AllergyCopyWith<$Res> {
  _$AllergyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Allergy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? patientId = null,
    Object? groupId = null,
    Object? allergen = null,
    Object? allergyType = null,
    Object? severity = null,
    Object? reaction = freezed,
    Object? notes = freezed,
    Object? identifiedDate = freezed,
    Object? isActive = null,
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
      allergen: null == allergen
          ? _value.allergen
          : allergen // ignore: cast_nullable_to_non_nullable
              as String,
      allergyType: null == allergyType
          ? _value.allergyType
          : allergyType // ignore: cast_nullable_to_non_nullable
              as AllergyType,
      severity: null == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as AllergySeverity,
      reaction: freezed == reaction
          ? _value.reaction
          : reaction // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      identifiedDate: freezed == identifiedDate
          ? _value.identifiedDate
          : identifiedDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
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
abstract class _$$AllergyImplCopyWith<$Res> implements $AllergyCopyWith<$Res> {
  factory _$$AllergyImplCopyWith(
          _$AllergyImpl value, $Res Function(_$AllergyImpl) then) =
      __$$AllergyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String patientId,
      String groupId,
      String allergen,
      AllergyType allergyType,
      AllergySeverity severity,
      String? reaction,
      String? notes,
      @TimestampConverter() DateTime? identifiedDate,
      bool isActive,
      @TimestampConverter() DateTime? createdAt,
      @TimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class __$$AllergyImplCopyWithImpl<$Res>
    extends _$AllergyCopyWithImpl<$Res, _$AllergyImpl>
    implements _$$AllergyImplCopyWith<$Res> {
  __$$AllergyImplCopyWithImpl(
      _$AllergyImpl _value, $Res Function(_$AllergyImpl) _then)
      : super(_value, _then);

  /// Create a copy of Allergy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? patientId = null,
    Object? groupId = null,
    Object? allergen = null,
    Object? allergyType = null,
    Object? severity = null,
    Object? reaction = freezed,
    Object? notes = freezed,
    Object? identifiedDate = freezed,
    Object? isActive = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$AllergyImpl(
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
      allergen: null == allergen
          ? _value.allergen
          : allergen // ignore: cast_nullable_to_non_nullable
              as String,
      allergyType: null == allergyType
          ? _value.allergyType
          : allergyType // ignore: cast_nullable_to_non_nullable
              as AllergyType,
      severity: null == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as AllergySeverity,
      reaction: freezed == reaction
          ? _value.reaction
          : reaction // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      identifiedDate: freezed == identifiedDate
          ? _value.identifiedDate
          : identifiedDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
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
class _$AllergyImpl implements _Allergy {
  const _$AllergyImpl(
      {@JsonKey(name: 'id') this.id,
      required this.patientId,
      required this.groupId,
      required this.allergen,
      this.allergyType = AllergyType.other,
      this.severity = AllergySeverity.moderate,
      this.reaction,
      this.notes,
      @TimestampConverter() this.identifiedDate,
      this.isActive = true,
      @TimestampConverter() this.createdAt,
      @TimestampConverter() this.updatedAt});

  factory _$AllergyImpl.fromJson(Map<String, dynamic> json) =>
      _$$AllergyImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  final String patientId;
  @override
  final String groupId;

  /// Name of the allergen (e.g., "Penicillin", "Peanuts", "Pollen")
  @override
  final String allergen;

  /// Type of allergy
  @override
  @JsonKey()
  final AllergyType allergyType;

  /// Severity level
  @override
  @JsonKey()
  final AllergySeverity severity;

  /// Description of the reaction
  @override
  final String? reaction;

  /// Additional notes
  @override
  final String? notes;

  /// When this allergy was first identified
  @override
  @TimestampConverter()
  final DateTime? identifiedDate;

  /// Whether this allergy is currently active
  @override
  @JsonKey()
  final bool isActive;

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
    return 'Allergy(id: $id, patientId: $patientId, groupId: $groupId, allergen: $allergen, allergyType: $allergyType, severity: $severity, reaction: $reaction, notes: $notes, identifiedDate: $identifiedDate, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AllergyImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.patientId, patientId) ||
                other.patientId == patientId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.allergen, allergen) ||
                other.allergen == allergen) &&
            (identical(other.allergyType, allergyType) ||
                other.allergyType == allergyType) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.reaction, reaction) ||
                other.reaction == reaction) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.identifiedDate, identifiedDate) ||
                other.identifiedDate == identifiedDate) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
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
      allergen,
      allergyType,
      severity,
      reaction,
      notes,
      identifiedDate,
      isActive,
      createdAt,
      updatedAt);

  /// Create a copy of Allergy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AllergyImplCopyWith<_$AllergyImpl> get copyWith =>
      __$$AllergyImplCopyWithImpl<_$AllergyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AllergyImplToJson(
      this,
    );
  }
}

abstract class _Allergy implements Allergy {
  const factory _Allergy(
      {@JsonKey(name: 'id') final String? id,
      required final String patientId,
      required final String groupId,
      required final String allergen,
      final AllergyType allergyType,
      final AllergySeverity severity,
      final String? reaction,
      final String? notes,
      @TimestampConverter() final DateTime? identifiedDate,
      final bool isActive,
      @TimestampConverter() final DateTime? createdAt,
      @TimestampConverter() final DateTime? updatedAt}) = _$AllergyImpl;

  factory _Allergy.fromJson(Map<String, dynamic> json) = _$AllergyImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String? get id;
  @override
  String get patientId;
  @override
  String get groupId;

  /// Name of the allergen (e.g., "Penicillin", "Peanuts", "Pollen")
  @override
  String get allergen;

  /// Type of allergy
  @override
  AllergyType get allergyType;

  /// Severity level
  @override
  AllergySeverity get severity;

  /// Description of the reaction
  @override
  String? get reaction;

  /// Additional notes
  @override
  String? get notes;

  /// When this allergy was first identified
  @override
  @TimestampConverter()
  DateTime? get identifiedDate;

  /// Whether this allergy is currently active
  @override
  bool get isActive;

  /// Created timestamp
  @override
  @TimestampConverter()
  DateTime? get createdAt;

  /// Last updated timestamp
  @override
  @TimestampConverter()
  DateTime? get updatedAt;

  /// Create a copy of Allergy
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AllergyImplCopyWith<_$AllergyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
