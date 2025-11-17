// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserProfile _$UserProfileFromJson(Map<String, dynamic> json) {
  return _UserProfile.fromJson(json);
}

/// @nodoc
mixin _$UserProfile {
  String? get id => throw _privateConstructorUsedError;
  String get uid => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @GenderConverter()
  Gender? get gender => throw _privateConstructorUsedError;
  @FlexibleDateTimeConverter()
  DateTime? get dateOfBirth => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get phoneNumber => throw _privateConstructorUsedError;
  String? get photoUrl => throw _privateConstructorUsedError;
  String? get groupId => throw _privateConstructorUsedError;
  UserRole get role => throw _privateConstructorUsedError;
  bool get isProfileComplete => throw _privateConstructorUsedError;
  bool get canConfirmMedication => throw _privateConstructorUsedError;
  bool get notificationsEnabled => throw _privateConstructorUsedError;
  @FlexibleDateTimeConverter()
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @FlexibleDateTimeConverter()
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this UserProfile to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserProfileCopyWith<UserProfile> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserProfileCopyWith<$Res> {
  factory $UserProfileCopyWith(
          UserProfile value, $Res Function(UserProfile) then) =
      _$UserProfileCopyWithImpl<$Res, UserProfile>;
  @useResult
  $Res call(
      {String? id,
      String uid,
      String email,
      String name,
      @GenderConverter() Gender? gender,
      @FlexibleDateTimeConverter() DateTime? dateOfBirth,
      String address,
      String phoneNumber,
      String? photoUrl,
      String? groupId,
      UserRole role,
      bool isProfileComplete,
      bool canConfirmMedication,
      bool notificationsEnabled,
      @FlexibleDateTimeConverter() DateTime? createdAt,
      @FlexibleDateTimeConverter() DateTime? updatedAt});
}

/// @nodoc
class _$UserProfileCopyWithImpl<$Res, $Val extends UserProfile>
    implements $UserProfileCopyWith<$Res> {
  _$UserProfileCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? uid = null,
    Object? email = null,
    Object? name = null,
    Object? gender = freezed,
    Object? dateOfBirth = freezed,
    Object? address = null,
    Object? phoneNumber = null,
    Object? photoUrl = freezed,
    Object? groupId = freezed,
    Object? role = null,
    Object? isProfileComplete = null,
    Object? canConfirmMedication = null,
    Object? notificationsEnabled = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: null == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as Gender?,
      dateOfBirth: freezed == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      photoUrl: freezed == photoUrl
          ? _value.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      groupId: freezed == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String?,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as UserRole,
      isProfileComplete: null == isProfileComplete
          ? _value.isProfileComplete
          : isProfileComplete // ignore: cast_nullable_to_non_nullable
              as bool,
      canConfirmMedication: null == canConfirmMedication
          ? _value.canConfirmMedication
          : canConfirmMedication // ignore: cast_nullable_to_non_nullable
              as bool,
      notificationsEnabled: null == notificationsEnabled
          ? _value.notificationsEnabled
          : notificationsEnabled // ignore: cast_nullable_to_non_nullable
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
abstract class _$$UserProfileImplCopyWith<$Res>
    implements $UserProfileCopyWith<$Res> {
  factory _$$UserProfileImplCopyWith(
          _$UserProfileImpl value, $Res Function(_$UserProfileImpl) then) =
      __$$UserProfileImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String uid,
      String email,
      String name,
      @GenderConverter() Gender? gender,
      @FlexibleDateTimeConverter() DateTime? dateOfBirth,
      String address,
      String phoneNumber,
      String? photoUrl,
      String? groupId,
      UserRole role,
      bool isProfileComplete,
      bool canConfirmMedication,
      bool notificationsEnabled,
      @FlexibleDateTimeConverter() DateTime? createdAt,
      @FlexibleDateTimeConverter() DateTime? updatedAt});
}

/// @nodoc
class __$$UserProfileImplCopyWithImpl<$Res>
    extends _$UserProfileCopyWithImpl<$Res, _$UserProfileImpl>
    implements _$$UserProfileImplCopyWith<$Res> {
  __$$UserProfileImplCopyWithImpl(
      _$UserProfileImpl _value, $Res Function(_$UserProfileImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? uid = null,
    Object? email = null,
    Object? name = null,
    Object? gender = freezed,
    Object? dateOfBirth = freezed,
    Object? address = null,
    Object? phoneNumber = null,
    Object? photoUrl = freezed,
    Object? groupId = freezed,
    Object? role = null,
    Object? isProfileComplete = null,
    Object? canConfirmMedication = null,
    Object? notificationsEnabled = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$UserProfileImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: null == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as Gender?,
      dateOfBirth: freezed == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      photoUrl: freezed == photoUrl
          ? _value.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      groupId: freezed == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String?,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as UserRole,
      isProfileComplete: null == isProfileComplete
          ? _value.isProfileComplete
          : isProfileComplete // ignore: cast_nullable_to_non_nullable
              as bool,
      canConfirmMedication: null == canConfirmMedication
          ? _value.canConfirmMedication
          : canConfirmMedication // ignore: cast_nullable_to_non_nullable
              as bool,
      notificationsEnabled: null == notificationsEnabled
          ? _value.notificationsEnabled
          : notificationsEnabled // ignore: cast_nullable_to_non_nullable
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
class _$UserProfileImpl extends _UserProfile {
  const _$UserProfileImpl(
      {this.id,
      this.uid = '',
      this.email = '',
      this.name = '',
      @GenderConverter() this.gender,
      @FlexibleDateTimeConverter() this.dateOfBirth,
      this.address = '',
      this.phoneNumber = '',
      this.photoUrl,
      this.groupId,
      this.role = UserRole.patient,
      this.isProfileComplete = false,
      this.canConfirmMedication = false,
      this.notificationsEnabled = true,
      @FlexibleDateTimeConverter() this.createdAt,
      @FlexibleDateTimeConverter() this.updatedAt})
      : super._();

  factory _$UserProfileImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserProfileImplFromJson(json);

  @override
  final String? id;
  @override
  @JsonKey()
  final String uid;
  @override
  @JsonKey()
  final String email;
  @override
  @JsonKey()
  final String name;
  @override
  @GenderConverter()
  final Gender? gender;
  @override
  @FlexibleDateTimeConverter()
  final DateTime? dateOfBirth;
  @override
  @JsonKey()
  final String address;
  @override
  @JsonKey()
  final String phoneNumber;
  @override
  final String? photoUrl;
  @override
  final String? groupId;
  @override
  @JsonKey()
  final UserRole role;
  @override
  @JsonKey()
  final bool isProfileComplete;
  @override
  @JsonKey()
  final bool canConfirmMedication;
  @override
  @JsonKey()
  final bool notificationsEnabled;
  @override
  @FlexibleDateTimeConverter()
  final DateTime? createdAt;
  @override
  @FlexibleDateTimeConverter()
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'UserProfile(id: $id, uid: $uid, email: $email, name: $name, gender: $gender, dateOfBirth: $dateOfBirth, address: $address, phoneNumber: $phoneNumber, photoUrl: $photoUrl, groupId: $groupId, role: $role, isProfileComplete: $isProfileComplete, canConfirmMedication: $canConfirmMedication, notificationsEnabled: $notificationsEnabled, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserProfileImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.isProfileComplete, isProfileComplete) ||
                other.isProfileComplete == isProfileComplete) &&
            (identical(other.canConfirmMedication, canConfirmMedication) ||
                other.canConfirmMedication == canConfirmMedication) &&
            (identical(other.notificationsEnabled, notificationsEnabled) ||
                other.notificationsEnabled == notificationsEnabled) &&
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
      uid,
      email,
      name,
      gender,
      dateOfBirth,
      address,
      phoneNumber,
      photoUrl,
      groupId,
      role,
      isProfileComplete,
      canConfirmMedication,
      notificationsEnabled,
      createdAt,
      updatedAt);

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserProfileImplCopyWith<_$UserProfileImpl> get copyWith =>
      __$$UserProfileImplCopyWithImpl<_$UserProfileImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserProfileImplToJson(
      this,
    );
  }
}

abstract class _UserProfile extends UserProfile {
  const factory _UserProfile(
          {final String? id,
          final String uid,
          final String email,
          final String name,
          @GenderConverter() final Gender? gender,
          @FlexibleDateTimeConverter() final DateTime? dateOfBirth,
          final String address,
          final String phoneNumber,
          final String? photoUrl,
          final String? groupId,
          final UserRole role,
          final bool isProfileComplete,
          final bool canConfirmMedication,
          final bool notificationsEnabled,
          @FlexibleDateTimeConverter() final DateTime? createdAt,
          @FlexibleDateTimeConverter() final DateTime? updatedAt}) =
      _$UserProfileImpl;
  const _UserProfile._() : super._();

  factory _UserProfile.fromJson(Map<String, dynamic> json) =
      _$UserProfileImpl.fromJson;

  @override
  String? get id;
  @override
  String get uid;
  @override
  String get email;
  @override
  String get name;
  @override
  @GenderConverter()
  Gender? get gender;
  @override
  @FlexibleDateTimeConverter()
  DateTime? get dateOfBirth;
  @override
  String get address;
  @override
  String get phoneNumber;
  @override
  String? get photoUrl;
  @override
  String? get groupId;
  @override
  UserRole get role;
  @override
  bool get isProfileComplete;
  @override
  bool get canConfirmMedication;
  @override
  bool get notificationsEnabled;
  @override
  @FlexibleDateTimeConverter()
  DateTime? get createdAt;
  @override
  @FlexibleDateTimeConverter()
  DateTime? get updatedAt;

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserProfileImplCopyWith<_$UserProfileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
