// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_list_item_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ChatListItemData {
  String get chatId => throw _privateConstructorUsedError;
  UserProfile get partner =>
      throw _privateConstructorUsedError; // The other user in the chat
  String get lastMessage => throw _privateConstructorUsedError;
  Timestamp? get lastMessageTimestamp => throw _privateConstructorUsedError;
  int get unreadCount => throw _privateConstructorUsedError;

  /// Create a copy of ChatListItemData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ChatListItemDataCopyWith<ChatListItemData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatListItemDataCopyWith<$Res> {
  factory $ChatListItemDataCopyWith(
          ChatListItemData value, $Res Function(ChatListItemData) then) =
      _$ChatListItemDataCopyWithImpl<$Res, ChatListItemData>;
  @useResult
  $Res call(
      {String chatId,
      UserProfile partner,
      String lastMessage,
      Timestamp? lastMessageTimestamp,
      int unreadCount});

  $UserProfileCopyWith<$Res> get partner;
}

/// @nodoc
class _$ChatListItemDataCopyWithImpl<$Res, $Val extends ChatListItemData>
    implements $ChatListItemDataCopyWith<$Res> {
  _$ChatListItemDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ChatListItemData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? chatId = null,
    Object? partner = null,
    Object? lastMessage = null,
    Object? lastMessageTimestamp = freezed,
    Object? unreadCount = null,
  }) {
    return _then(_value.copyWith(
      chatId: null == chatId
          ? _value.chatId
          : chatId // ignore: cast_nullable_to_non_nullable
              as String,
      partner: null == partner
          ? _value.partner
          : partner // ignore: cast_nullable_to_non_nullable
              as UserProfile,
      lastMessage: null == lastMessage
          ? _value.lastMessage
          : lastMessage // ignore: cast_nullable_to_non_nullable
              as String,
      lastMessageTimestamp: freezed == lastMessageTimestamp
          ? _value.lastMessageTimestamp
          : lastMessageTimestamp // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
      unreadCount: null == unreadCount
          ? _value.unreadCount
          : unreadCount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }

  /// Create a copy of ChatListItemData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserProfileCopyWith<$Res> get partner {
    return $UserProfileCopyWith<$Res>(_value.partner, (value) {
      return _then(_value.copyWith(partner: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ChatListItemDataImplCopyWith<$Res>
    implements $ChatListItemDataCopyWith<$Res> {
  factory _$$ChatListItemDataImplCopyWith(_$ChatListItemDataImpl value,
          $Res Function(_$ChatListItemDataImpl) then) =
      __$$ChatListItemDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String chatId,
      UserProfile partner,
      String lastMessage,
      Timestamp? lastMessageTimestamp,
      int unreadCount});

  @override
  $UserProfileCopyWith<$Res> get partner;
}

/// @nodoc
class __$$ChatListItemDataImplCopyWithImpl<$Res>
    extends _$ChatListItemDataCopyWithImpl<$Res, _$ChatListItemDataImpl>
    implements _$$ChatListItemDataImplCopyWith<$Res> {
  __$$ChatListItemDataImplCopyWithImpl(_$ChatListItemDataImpl _value,
      $Res Function(_$ChatListItemDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of ChatListItemData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? chatId = null,
    Object? partner = null,
    Object? lastMessage = null,
    Object? lastMessageTimestamp = freezed,
    Object? unreadCount = null,
  }) {
    return _then(_$ChatListItemDataImpl(
      chatId: null == chatId
          ? _value.chatId
          : chatId // ignore: cast_nullable_to_non_nullable
              as String,
      partner: null == partner
          ? _value.partner
          : partner // ignore: cast_nullable_to_non_nullable
              as UserProfile,
      lastMessage: null == lastMessage
          ? _value.lastMessage
          : lastMessage // ignore: cast_nullable_to_non_nullable
              as String,
      lastMessageTimestamp: freezed == lastMessageTimestamp
          ? _value.lastMessageTimestamp
          : lastMessageTimestamp // ignore: cast_nullable_to_non_nullable
              as Timestamp?,
      unreadCount: null == unreadCount
          ? _value.unreadCount
          : unreadCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$ChatListItemDataImpl implements _ChatListItemData {
  const _$ChatListItemDataImpl(
      {required this.chatId,
      required this.partner,
      required this.lastMessage,
      this.lastMessageTimestamp,
      this.unreadCount = 0});

  @override
  final String chatId;
  @override
  final UserProfile partner;
// The other user in the chat
  @override
  final String lastMessage;
  @override
  final Timestamp? lastMessageTimestamp;
  @override
  @JsonKey()
  final int unreadCount;

  @override
  String toString() {
    return 'ChatListItemData(chatId: $chatId, partner: $partner, lastMessage: $lastMessage, lastMessageTimestamp: $lastMessageTimestamp, unreadCount: $unreadCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatListItemDataImpl &&
            (identical(other.chatId, chatId) || other.chatId == chatId) &&
            (identical(other.partner, partner) || other.partner == partner) &&
            (identical(other.lastMessage, lastMessage) ||
                other.lastMessage == lastMessage) &&
            (identical(other.lastMessageTimestamp, lastMessageTimestamp) ||
                other.lastMessageTimestamp == lastMessageTimestamp) &&
            (identical(other.unreadCount, unreadCount) ||
                other.unreadCount == unreadCount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, chatId, partner, lastMessage,
      lastMessageTimestamp, unreadCount);

  /// Create a copy of ChatListItemData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatListItemDataImplCopyWith<_$ChatListItemDataImpl> get copyWith =>
      __$$ChatListItemDataImplCopyWithImpl<_$ChatListItemDataImpl>(
          this, _$identity);
}

abstract class _ChatListItemData implements ChatListItemData {
  const factory _ChatListItemData(
      {required final String chatId,
      required final UserProfile partner,
      required final String lastMessage,
      final Timestamp? lastMessageTimestamp,
      final int unreadCount}) = _$ChatListItemDataImpl;

  @override
  String get chatId;
  @override
  UserProfile get partner; // The other user in the chat
  @override
  String get lastMessage;
  @override
  Timestamp? get lastMessageTimestamp;
  @override
  int get unreadCount;

  /// Create a copy of ChatListItemData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChatListItemDataImplCopyWith<_$ChatListItemDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
