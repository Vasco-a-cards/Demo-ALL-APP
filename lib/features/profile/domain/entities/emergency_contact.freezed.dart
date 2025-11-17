// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'emergency_contact.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EmergencyContact _$EmergencyContactFromJson(Map<String, dynamic> json) {
  return _EmergencyContact.fromJson(json);
}

/// @nodoc
mixin _$EmergencyContact {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  String get patientId => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;

  /// Contact's full name
  String get name => throw _privateConstructorUsedError;

  /// Relationship to patient (e.g., "Spouse", "Daughter", "Friend")
  String get relationship => throw _privateConstructorUsedError;

  /// Primary phone number
  String get phoneNumber => throw _privateConstructorUsedError;

  /// Alternative phone number
  String? get alternativePhone => throw _privateConstructorUsedError;

  /// Email address
  String? get email => throw _privateConstructorUsedError;

  /// Physical address
  String? get address => throw _privateConstructorUsedError;

  /// Priority/order (1 = primary contact, 2 = secondary, etc.)
  int get priority => throw _privateConstructorUsedError;

  /// Whether this contact can make medical decisions
  bool get canMakeMedicalDecisions => throw _privateConstructorUsedError;

  /// Whether this contact lives with the patient
  bool get livesWithPatient => throw _privateConstructorUsedError;

  /// Additional notes
  String? get notes => throw _privateConstructorUsedError;

  /// Whether this contact is currently active
  bool get isActive => throw _privateConstructorUsedError;

  /// Created timestamp
  @TimestampConverter()
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Last updated timestamp
  @TimestampConverter()
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this EmergencyContact to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EmergencyContact
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EmergencyContactCopyWith<EmergencyContact> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmergencyContactCopyWith<$Res> {
  factory $EmergencyContactCopyWith(
          EmergencyContact value, $Res Function(EmergencyContact) then) =
      _$EmergencyContactCopyWithImpl<$Res, EmergencyContact>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String patientId,
      String groupId,
      String name,
      String relationship,
      String phoneNumber,
      String? alternativePhone,
      String? email,
      String? address,
      int priority,
      bool canMakeMedicalDecisions,
      bool livesWithPatient,
      String? notes,
      bool isActive,
      @TimestampConverter() DateTime? createdAt,
      @TimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class _$EmergencyContactCopyWithImpl<$Res, $Val extends EmergencyContact>
    implements $EmergencyContactCopyWith<$Res> {
  _$EmergencyContactCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmergencyContact
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? patientId = null,
    Object? groupId = null,
    Object? name = null,
    Object? relationship = null,
    Object? phoneNumber = null,
    Object? alternativePhone = freezed,
    Object? email = freezed,
    Object? address = freezed,
    Object? priority = null,
    Object? canMakeMedicalDecisions = null,
    Object? livesWithPatient = null,
    Object? notes = freezed,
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
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      relationship: null == relationship
          ? _value.relationship
          : relationship // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      alternativePhone: freezed == alternativePhone
          ? _value.alternativePhone
          : alternativePhone // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as int,
      canMakeMedicalDecisions: null == canMakeMedicalDecisions
          ? _value.canMakeMedicalDecisions
          : canMakeMedicalDecisions // ignore: cast_nullable_to_non_nullable
              as bool,
      livesWithPatient: null == livesWithPatient
          ? _value.livesWithPatient
          : livesWithPatient // ignore: cast_nullable_to_non_nullable
              as bool,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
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
abstract class _$$EmergencyContactImplCopyWith<$Res>
    implements $EmergencyContactCopyWith<$Res> {
  factory _$$EmergencyContactImplCopyWith(_$EmergencyContactImpl value,
          $Res Function(_$EmergencyContactImpl) then) =
      __$$EmergencyContactImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String patientId,
      String groupId,
      String name,
      String relationship,
      String phoneNumber,
      String? alternativePhone,
      String? email,
      String? address,
      int priority,
      bool canMakeMedicalDecisions,
      bool livesWithPatient,
      String? notes,
      bool isActive,
      @TimestampConverter() DateTime? createdAt,
      @TimestampConverter() DateTime? updatedAt});
}

/// @nodoc
class __$$EmergencyContactImplCopyWithImpl<$Res>
    extends _$EmergencyContactCopyWithImpl<$Res, _$EmergencyContactImpl>
    implements _$$EmergencyContactImplCopyWith<$Res> {
  __$$EmergencyContactImplCopyWithImpl(_$EmergencyContactImpl _value,
      $Res Function(_$EmergencyContactImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmergencyContact
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? patientId = null,
    Object? groupId = null,
    Object? name = null,
    Object? relationship = null,
    Object? phoneNumber = null,
    Object? alternativePhone = freezed,
    Object? email = freezed,
    Object? address = freezed,
    Object? priority = null,
    Object? canMakeMedicalDecisions = null,
    Object? livesWithPatient = null,
    Object? notes = freezed,
    Object? isActive = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$EmergencyContactImpl(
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
      relationship: null == relationship
          ? _value.relationship
          : relationship // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      alternativePhone: freezed == alternativePhone
          ? _value.alternativePhone
          : alternativePhone // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as int,
      canMakeMedicalDecisions: null == canMakeMedicalDecisions
          ? _value.canMakeMedicalDecisions
          : canMakeMedicalDecisions // ignore: cast_nullable_to_non_nullable
              as bool,
      livesWithPatient: null == livesWithPatient
          ? _value.livesWithPatient
          : livesWithPatient // ignore: cast_nullable_to_non_nullable
              as bool,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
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
class _$EmergencyContactImpl implements _EmergencyContact {
  const _$EmergencyContactImpl(
      {@JsonKey(name: 'id') this.id,
      required this.patientId,
      required this.groupId,
      required this.name,
      required this.relationship,
      required this.phoneNumber,
      this.alternativePhone,
      this.email,
      this.address,
      this.priority = 1,
      this.canMakeMedicalDecisions = false,
      this.livesWithPatient = false,
      this.notes,
      this.isActive = true,
      @TimestampConverter() this.createdAt,
      @TimestampConverter() this.updatedAt});

  factory _$EmergencyContactImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmergencyContactImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  final String patientId;
  @override
  final String groupId;

  /// Contact's full name
  @override
  final String name;

  /// Relationship to patient (e.g., "Spouse", "Daughter", "Friend")
  @override
  final String relationship;

  /// Primary phone number
  @override
  final String phoneNumber;

  /// Alternative phone number
  @override
  final String? alternativePhone;

  /// Email address
  @override
  final String? email;

  /// Physical address
  @override
  final String? address;

  /// Priority/order (1 = primary contact, 2 = secondary, etc.)
  @override
  @JsonKey()
  final int priority;

  /// Whether this contact can make medical decisions
  @override
  @JsonKey()
  final bool canMakeMedicalDecisions;

  /// Whether this contact lives with the patient
  @override
  @JsonKey()
  final bool livesWithPatient;

  /// Additional notes
  @override
  final String? notes;

  /// Whether this contact is currently active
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
    return 'EmergencyContact(id: $id, patientId: $patientId, groupId: $groupId, name: $name, relationship: $relationship, phoneNumber: $phoneNumber, alternativePhone: $alternativePhone, email: $email, address: $address, priority: $priority, canMakeMedicalDecisions: $canMakeMedicalDecisions, livesWithPatient: $livesWithPatient, notes: $notes, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmergencyContactImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.patientId, patientId) ||
                other.patientId == patientId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.relationship, relationship) ||
                other.relationship == relationship) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.alternativePhone, alternativePhone) ||
                other.alternativePhone == alternativePhone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(
                    other.canMakeMedicalDecisions, canMakeMedicalDecisions) ||
                other.canMakeMedicalDecisions == canMakeMedicalDecisions) &&
            (identical(other.livesWithPatient, livesWithPatient) ||
                other.livesWithPatient == livesWithPatient) &&
            (identical(other.notes, notes) || other.notes == notes) &&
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
      name,
      relationship,
      phoneNumber,
      alternativePhone,
      email,
      address,
      priority,
      canMakeMedicalDecisions,
      livesWithPatient,
      notes,
      isActive,
      createdAt,
      updatedAt);

  /// Create a copy of EmergencyContact
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmergencyContactImplCopyWith<_$EmergencyContactImpl> get copyWith =>
      __$$EmergencyContactImplCopyWithImpl<_$EmergencyContactImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmergencyContactImplToJson(
      this,
    );
  }
}

abstract class _EmergencyContact implements EmergencyContact {
  const factory _EmergencyContact(
          {@JsonKey(name: 'id') final String? id,
          required final String patientId,
          required final String groupId,
          required final String name,
          required final String relationship,
          required final String phoneNumber,
          final String? alternativePhone,
          final String? email,
          final String? address,
          final int priority,
          final bool canMakeMedicalDecisions,
          final bool livesWithPatient,
          final String? notes,
          final bool isActive,
          @TimestampConverter() final DateTime? createdAt,
          @TimestampConverter() final DateTime? updatedAt}) =
      _$EmergencyContactImpl;

  factory _EmergencyContact.fromJson(Map<String, dynamic> json) =
      _$EmergencyContactImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String? get id;
  @override
  String get patientId;
  @override
  String get groupId;

  /// Contact's full name
  @override
  String get name;

  /// Relationship to patient (e.g., "Spouse", "Daughter", "Friend")
  @override
  String get relationship;

  /// Primary phone number
  @override
  String get phoneNumber;

  /// Alternative phone number
  @override
  String? get alternativePhone;

  /// Email address
  @override
  String? get email;

  /// Physical address
  @override
  String? get address;

  /// Priority/order (1 = primary contact, 2 = secondary, etc.)
  @override
  int get priority;

  /// Whether this contact can make medical decisions
  @override
  bool get canMakeMedicalDecisions;

  /// Whether this contact lives with the patient
  @override
  bool get livesWithPatient;

  /// Additional notes
  @override
  String? get notes;

  /// Whether this contact is currently active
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

  /// Create a copy of EmergencyContact
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmergencyContactImplCopyWith<_$EmergencyContactImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
