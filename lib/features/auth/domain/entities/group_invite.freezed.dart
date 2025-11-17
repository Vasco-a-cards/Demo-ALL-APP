// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'group_invite.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GroupInvite _$GroupInviteFromJson(Map<String, dynamic> json) {
  return _GroupInvite.fromJson(json);
}

/// @nodoc
mixin _$GroupInvite {
  String get id => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get groupName =>
      throw _privateConstructorUsedError; // Denormalizado para mostrar ao convidado
  String get patientName =>
      throw _privateConstructorUsedError; // Denormalizado para contexto
  String get code =>
      throw _privateConstructorUsedError; // Código de 6 dígitos (ex: ABC123)
  String? get deepLink =>
      throw _privateConstructorUsedError; // Link profundo opcional
  String get createdBy =>
      throw _privateConstructorUsedError; // userId do Admin que criou
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get expiresAt =>
      throw _privateConstructorUsedError; // 72h de validade por padrão
  int get maxUses =>
      throw _privateConstructorUsedError; // Máximo de pessoas que podem usar
  int get currentUses =>
      throw _privateConstructorUsedError; // Quantas pessoas já usaram
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this GroupInvite to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GroupInvite
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GroupInviteCopyWith<GroupInvite> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GroupInviteCopyWith<$Res> {
  factory $GroupInviteCopyWith(
          GroupInvite value, $Res Function(GroupInvite) then) =
      _$GroupInviteCopyWithImpl<$Res, GroupInvite>;
  @useResult
  $Res call(
      {String id,
      String groupId,
      String groupName,
      String patientName,
      String code,
      String? deepLink,
      String createdBy,
      DateTime createdAt,
      DateTime expiresAt,
      int maxUses,
      int currentUses,
      bool isActive});
}

/// @nodoc
class _$GroupInviteCopyWithImpl<$Res, $Val extends GroupInvite>
    implements $GroupInviteCopyWith<$Res> {
  _$GroupInviteCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GroupInvite
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? groupName = null,
    Object? patientName = null,
    Object? code = null,
    Object? deepLink = freezed,
    Object? createdBy = null,
    Object? createdAt = null,
    Object? expiresAt = null,
    Object? maxUses = null,
    Object? currentUses = null,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      groupName: null == groupName
          ? _value.groupName
          : groupName // ignore: cast_nullable_to_non_nullable
              as String,
      patientName: null == patientName
          ? _value.patientName
          : patientName // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      deepLink: freezed == deepLink
          ? _value.deepLink
          : deepLink // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      expiresAt: null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      maxUses: null == maxUses
          ? _value.maxUses
          : maxUses // ignore: cast_nullable_to_non_nullable
              as int,
      currentUses: null == currentUses
          ? _value.currentUses
          : currentUses // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GroupInviteImplCopyWith<$Res>
    implements $GroupInviteCopyWith<$Res> {
  factory _$$GroupInviteImplCopyWith(
          _$GroupInviteImpl value, $Res Function(_$GroupInviteImpl) then) =
      __$$GroupInviteImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String groupId,
      String groupName,
      String patientName,
      String code,
      String? deepLink,
      String createdBy,
      DateTime createdAt,
      DateTime expiresAt,
      int maxUses,
      int currentUses,
      bool isActive});
}

/// @nodoc
class __$$GroupInviteImplCopyWithImpl<$Res>
    extends _$GroupInviteCopyWithImpl<$Res, _$GroupInviteImpl>
    implements _$$GroupInviteImplCopyWith<$Res> {
  __$$GroupInviteImplCopyWithImpl(
      _$GroupInviteImpl _value, $Res Function(_$GroupInviteImpl) _then)
      : super(_value, _then);

  /// Create a copy of GroupInvite
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? groupName = null,
    Object? patientName = null,
    Object? code = null,
    Object? deepLink = freezed,
    Object? createdBy = null,
    Object? createdAt = null,
    Object? expiresAt = null,
    Object? maxUses = null,
    Object? currentUses = null,
    Object? isActive = null,
  }) {
    return _then(_$GroupInviteImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      groupName: null == groupName
          ? _value.groupName
          : groupName // ignore: cast_nullable_to_non_nullable
              as String,
      patientName: null == patientName
          ? _value.patientName
          : patientName // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      deepLink: freezed == deepLink
          ? _value.deepLink
          : deepLink // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      expiresAt: null == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      maxUses: null == maxUses
          ? _value.maxUses
          : maxUses // ignore: cast_nullable_to_non_nullable
              as int,
      currentUses: null == currentUses
          ? _value.currentUses
          : currentUses // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GroupInviteImpl extends _GroupInvite {
  const _$GroupInviteImpl(
      {required this.id,
      required this.groupId,
      required this.groupName,
      required this.patientName,
      required this.code,
      this.deepLink,
      required this.createdBy,
      required this.createdAt,
      required this.expiresAt,
      this.maxUses = 10,
      this.currentUses = 0,
      this.isActive = true})
      : super._();

  factory _$GroupInviteImpl.fromJson(Map<String, dynamic> json) =>
      _$$GroupInviteImplFromJson(json);

  @override
  final String id;
  @override
  final String groupId;
  @override
  final String groupName;
// Denormalizado para mostrar ao convidado
  @override
  final String patientName;
// Denormalizado para contexto
  @override
  final String code;
// Código de 6 dígitos (ex: ABC123)
  @override
  final String? deepLink;
// Link profundo opcional
  @override
  final String createdBy;
// userId do Admin que criou
  @override
  final DateTime createdAt;
  @override
  final DateTime expiresAt;
// 72h de validade por padrão
  @override
  @JsonKey()
  final int maxUses;
// Máximo de pessoas que podem usar
  @override
  @JsonKey()
  final int currentUses;
// Quantas pessoas já usaram
  @override
  @JsonKey()
  final bool isActive;

  @override
  String toString() {
    return 'GroupInvite(id: $id, groupId: $groupId, groupName: $groupName, patientName: $patientName, code: $code, deepLink: $deepLink, createdBy: $createdBy, createdAt: $createdAt, expiresAt: $expiresAt, maxUses: $maxUses, currentUses: $currentUses, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GroupInviteImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.groupName, groupName) ||
                other.groupName == groupName) &&
            (identical(other.patientName, patientName) ||
                other.patientName == patientName) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.deepLink, deepLink) ||
                other.deepLink == deepLink) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.maxUses, maxUses) || other.maxUses == maxUses) &&
            (identical(other.currentUses, currentUses) ||
                other.currentUses == currentUses) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      groupId,
      groupName,
      patientName,
      code,
      deepLink,
      createdBy,
      createdAt,
      expiresAt,
      maxUses,
      currentUses,
      isActive);

  /// Create a copy of GroupInvite
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GroupInviteImplCopyWith<_$GroupInviteImpl> get copyWith =>
      __$$GroupInviteImplCopyWithImpl<_$GroupInviteImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GroupInviteImplToJson(
      this,
    );
  }
}

abstract class _GroupInvite extends GroupInvite {
  const factory _GroupInvite(
      {required final String id,
      required final String groupId,
      required final String groupName,
      required final String patientName,
      required final String code,
      final String? deepLink,
      required final String createdBy,
      required final DateTime createdAt,
      required final DateTime expiresAt,
      final int maxUses,
      final int currentUses,
      final bool isActive}) = _$GroupInviteImpl;
  const _GroupInvite._() : super._();

  factory _GroupInvite.fromJson(Map<String, dynamic> json) =
      _$GroupInviteImpl.fromJson;

  @override
  String get id;
  @override
  String get groupId;
  @override
  String get groupName; // Denormalizado para mostrar ao convidado
  @override
  String get patientName; // Denormalizado para contexto
  @override
  String get code; // Código de 6 dígitos (ex: ABC123)
  @override
  String? get deepLink; // Link profundo opcional
  @override
  String get createdBy; // userId do Admin que criou
  @override
  DateTime get createdAt;
  @override
  DateTime get expiresAt; // 72h de validade por padrão
  @override
  int get maxUses; // Máximo de pessoas que podem usar
  @override
  int get currentUses; // Quantas pessoas já usaram
  @override
  bool get isActive;

  /// Create a copy of GroupInvite
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GroupInviteImplCopyWith<_$GroupInviteImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
