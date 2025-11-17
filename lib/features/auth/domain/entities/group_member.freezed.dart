// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'group_member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GroupMember _$GroupMemberFromJson(Map<String, dynamic> json) {
  return _GroupMember.fromJson(json);
}

/// @nodoc
mixin _$GroupMember {
  String get userId => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get userName =>
      throw _privateConstructorUsedError; // Denormalizado para performance
  String get userEmail =>
      throw _privateConstructorUsedError; // Denormalizado para UI
  UserRole get role =>
      throw _privateConstructorUsedError; // patient, caregiver, family (relação com o paciente)
  AccessLevel get accessLevel =>
      throw _privateConstructorUsedError; // superAdmin, admin, member (autoridade no grupo)
  List<Permission> get permissions =>
      throw _privateConstructorUsedError; // Permissões granulares
  DateTime get joinedAt => throw _privateConstructorUsedError;
  String? get invitedBy =>
      throw _privateConstructorUsedError; // userId de quem convidou
  DateTime? get lastActive =>
      throw _privateConstructorUsedError; // Última atividade (atualizado automaticamente)
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this GroupMember to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GroupMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GroupMemberCopyWith<GroupMember> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GroupMemberCopyWith<$Res> {
  factory $GroupMemberCopyWith(
          GroupMember value, $Res Function(GroupMember) then) =
      _$GroupMemberCopyWithImpl<$Res, GroupMember>;
  @useResult
  $Res call(
      {String userId,
      String groupId,
      String userName,
      String userEmail,
      UserRole role,
      AccessLevel accessLevel,
      List<Permission> permissions,
      DateTime joinedAt,
      String? invitedBy,
      DateTime? lastActive,
      bool isActive});
}

/// @nodoc
class _$GroupMemberCopyWithImpl<$Res, $Val extends GroupMember>
    implements $GroupMemberCopyWith<$Res> {
  _$GroupMemberCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GroupMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? groupId = null,
    Object? userName = null,
    Object? userEmail = null,
    Object? role = null,
    Object? accessLevel = null,
    Object? permissions = null,
    Object? joinedAt = null,
    Object? invitedBy = freezed,
    Object? lastActive = freezed,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      userEmail: null == userEmail
          ? _value.userEmail
          : userEmail // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as UserRole,
      accessLevel: null == accessLevel
          ? _value.accessLevel
          : accessLevel // ignore: cast_nullable_to_non_nullable
              as AccessLevel,
      permissions: null == permissions
          ? _value.permissions
          : permissions // ignore: cast_nullable_to_non_nullable
              as List<Permission>,
      joinedAt: null == joinedAt
          ? _value.joinedAt
          : joinedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      invitedBy: freezed == invitedBy
          ? _value.invitedBy
          : invitedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      lastActive: freezed == lastActive
          ? _value.lastActive
          : lastActive // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GroupMemberImplCopyWith<$Res>
    implements $GroupMemberCopyWith<$Res> {
  factory _$$GroupMemberImplCopyWith(
          _$GroupMemberImpl value, $Res Function(_$GroupMemberImpl) then) =
      __$$GroupMemberImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String userId,
      String groupId,
      String userName,
      String userEmail,
      UserRole role,
      AccessLevel accessLevel,
      List<Permission> permissions,
      DateTime joinedAt,
      String? invitedBy,
      DateTime? lastActive,
      bool isActive});
}

/// @nodoc
class __$$GroupMemberImplCopyWithImpl<$Res>
    extends _$GroupMemberCopyWithImpl<$Res, _$GroupMemberImpl>
    implements _$$GroupMemberImplCopyWith<$Res> {
  __$$GroupMemberImplCopyWithImpl(
      _$GroupMemberImpl _value, $Res Function(_$GroupMemberImpl) _then)
      : super(_value, _then);

  /// Create a copy of GroupMember
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? groupId = null,
    Object? userName = null,
    Object? userEmail = null,
    Object? role = null,
    Object? accessLevel = null,
    Object? permissions = null,
    Object? joinedAt = null,
    Object? invitedBy = freezed,
    Object? lastActive = freezed,
    Object? isActive = null,
  }) {
    return _then(_$GroupMemberImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      userEmail: null == userEmail
          ? _value.userEmail
          : userEmail // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as UserRole,
      accessLevel: null == accessLevel
          ? _value.accessLevel
          : accessLevel // ignore: cast_nullable_to_non_nullable
              as AccessLevel,
      permissions: null == permissions
          ? _value._permissions
          : permissions // ignore: cast_nullable_to_non_nullable
              as List<Permission>,
      joinedAt: null == joinedAt
          ? _value.joinedAt
          : joinedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      invitedBy: freezed == invitedBy
          ? _value.invitedBy
          : invitedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      lastActive: freezed == lastActive
          ? _value.lastActive
          : lastActive // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GroupMemberImpl extends _GroupMember {
  const _$GroupMemberImpl(
      {required this.userId,
      required this.groupId,
      required this.userName,
      required this.userEmail,
      required this.role,
      required this.accessLevel,
      required final List<Permission> permissions,
      required this.joinedAt,
      this.invitedBy,
      this.lastActive,
      this.isActive = true})
      : _permissions = permissions,
        super._();

  factory _$GroupMemberImpl.fromJson(Map<String, dynamic> json) =>
      _$$GroupMemberImplFromJson(json);

  @override
  final String userId;
  @override
  final String groupId;
  @override
  final String userName;
// Denormalizado para performance
  @override
  final String userEmail;
// Denormalizado para UI
  @override
  final UserRole role;
// patient, caregiver, family (relação com o paciente)
  @override
  final AccessLevel accessLevel;
// superAdmin, admin, member (autoridade no grupo)
  final List<Permission> _permissions;
// superAdmin, admin, member (autoridade no grupo)
  @override
  List<Permission> get permissions {
    if (_permissions is EqualUnmodifiableListView) return _permissions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_permissions);
  }

// Permissões granulares
  @override
  final DateTime joinedAt;
  @override
  final String? invitedBy;
// userId de quem convidou
  @override
  final DateTime? lastActive;
// Última atividade (atualizado automaticamente)
  @override
  @JsonKey()
  final bool isActive;

  @override
  String toString() {
    return 'GroupMember(userId: $userId, groupId: $groupId, userName: $userName, userEmail: $userEmail, role: $role, accessLevel: $accessLevel, permissions: $permissions, joinedAt: $joinedAt, invitedBy: $invitedBy, lastActive: $lastActive, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GroupMemberImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.userEmail, userEmail) ||
                other.userEmail == userEmail) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.accessLevel, accessLevel) ||
                other.accessLevel == accessLevel) &&
            const DeepCollectionEquality()
                .equals(other._permissions, _permissions) &&
            (identical(other.joinedAt, joinedAt) ||
                other.joinedAt == joinedAt) &&
            (identical(other.invitedBy, invitedBy) ||
                other.invitedBy == invitedBy) &&
            (identical(other.lastActive, lastActive) ||
                other.lastActive == lastActive) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      userId,
      groupId,
      userName,
      userEmail,
      role,
      accessLevel,
      const DeepCollectionEquality().hash(_permissions),
      joinedAt,
      invitedBy,
      lastActive,
      isActive);

  /// Create a copy of GroupMember
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GroupMemberImplCopyWith<_$GroupMemberImpl> get copyWith =>
      __$$GroupMemberImplCopyWithImpl<_$GroupMemberImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GroupMemberImplToJson(
      this,
    );
  }
}

abstract class _GroupMember extends GroupMember {
  const factory _GroupMember(
      {required final String userId,
      required final String groupId,
      required final String userName,
      required final String userEmail,
      required final UserRole role,
      required final AccessLevel accessLevel,
      required final List<Permission> permissions,
      required final DateTime joinedAt,
      final String? invitedBy,
      final DateTime? lastActive,
      final bool isActive}) = _$GroupMemberImpl;
  const _GroupMember._() : super._();

  factory _GroupMember.fromJson(Map<String, dynamic> json) =
      _$GroupMemberImpl.fromJson;

  @override
  String get userId;
  @override
  String get groupId;
  @override
  String get userName; // Denormalizado para performance
  @override
  String get userEmail; // Denormalizado para UI
  @override
  UserRole get role; // patient, caregiver, family (relação com o paciente)
  @override
  AccessLevel
      get accessLevel; // superAdmin, admin, member (autoridade no grupo)
  @override
  List<Permission> get permissions; // Permissões granulares
  @override
  DateTime get joinedAt;
  @override
  String? get invitedBy; // userId de quem convidou
  @override
  DateTime? get lastActive; // Última atividade (atualizado automaticamente)
  @override
  bool get isActive;

  /// Create a copy of GroupMember
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GroupMemberImplCopyWith<_$GroupMemberImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
