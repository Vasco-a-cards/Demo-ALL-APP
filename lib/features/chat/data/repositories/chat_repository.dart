import 'dart:io';
import 'package:app/features/chat/data/datasources/firebase_chat_datasource.dart';
import 'package:app/features/chat/domain/models/chat_message.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatRepository {
  final FirebaseChatDatasource _datasource;

  ChatRepository({FirebaseChatDatasource? datasource})
      : _datasource = datasource ?? FirebaseChatDatasource();

  /// Get messages stream for a chat
  Stream<List<ChatMessage>> getChatMessages(String chatId) {
    return _datasource.getChatMessages(chatId);
  }

  /// Send a text or image message
  Future<void> sendMessage({
    required String chatId,
    required String senderId,
    required String receiverId,
    String? content,
    String type = 'text',
    String? imageUrl,
  }) async {
    final message = ChatMessage(
      senderId: senderId,
      receiverId: receiverId,
      content: content,
      timestamp: Timestamp.now(),
      type: type,
      imageUrl: imageUrl,
    );
    return _datasource.sendMessage(chatId, message.toJson());
  }

  /// Upload image and send image message
  Future<void> sendImageMessage({
    required String chatId,
    required String senderId,
    required String receiverId,
    required File imageFile,
  }) async {
    // Upload image first
    final imageUrl = await _datasource.uploadImage(chatId, senderId, imageFile);

    // Send message with image URL
    await sendMessage(
      chatId: chatId,
      senderId: senderId,
      receiverId: receiverId,
      type: 'image',
      imageUrl: imageUrl,
      content: '📷 Photo',
    );
  }

  /// Get or create chat between two users
  Future<String> getOrCreateChat(String userId1, String userId2) {
    return _datasource.getOrCreateChat(userId1, userId2);
  }

  /// Mark messages as read
  Future<void> markAsRead(String chatId, String userId) {
    return _datasource.markAsRead(chatId, userId);
  }

  /// Generate chat ID from two user IDs (for navigation)
  String getChatId(String userId1, String userId2) {
    if (userId1.hashCode <= userId2.hashCode) {
      return '$userId1-$userId2';
    } else {
      return '$userId2-$userId1';
    }
  }
}