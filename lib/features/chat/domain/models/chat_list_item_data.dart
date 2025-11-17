// lib/features/chat/domain/models/chat_list_item_data.dart
import 'package:app/features/auth/domain/entities/user_profile.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_list_item_data.freezed.dart';

@freezed
class ChatListItemData with _$ChatListItemData {
  const factory ChatListItemData({
    required String chatId,
    required UserProfile partner, // The other user in the chat
    required String lastMessage,
    Timestamp? lastMessageTimestamp,
    @Default(0) int unreadCount,
  }) = _ChatListItemData;
}