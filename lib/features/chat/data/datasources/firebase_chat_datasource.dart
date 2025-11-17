import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:app/features/chat/domain/models/chat_message.dart';
import 'package:uuid/uuid.dart';

class FirebaseChatDatasource {
  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;
  final Uuid _uuid;

  FirebaseChatDatasource({
    FirebaseFirestore? firestore,
    FirebaseStorage? storage,
    Uuid? uuid,
  })  : _firestore = firestore ?? FirebaseFirestore.instance,
        _storage = storage ?? FirebaseStorage.instance,
        _uuid = uuid ?? const Uuid();

  /// Get chat messages stream
  Stream<List<ChatMessage>> getChatMessages(String chatId) {
    return _firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => ChatMessage.fromDoc(doc)).toList();
    });
  }

  /// Send a message to a chat
  Future<void> sendMessage(String chatId, Map<String, dynamic> messageData) async {
    // Add message to messages subcollection
    await _firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .add(messageData);

    final receiverId = messageData['receiverId'] as String;

    // Update chat metadata (last message, timestamp, unread count)
    await _firestore.collection('chats').doc(chatId).set({
      'lastMessage': messageData['content'] ?? 'Image',
      'lastMessageTimestamp': messageData['timestamp'],
      'updatedAt': FieldValue.serverTimestamp(),
      'unreadCount_$receiverId': FieldValue.increment(1),
    }, SetOptions(merge: true));
  }

  /// Mark messages as read for a user
  Future<void> markAsRead(String chatId, String userId) async {
    await _firestore.collection('chats').doc(chatId).set({
      'unreadCount_$userId': 0,
    }, SetOptions(merge: true));
  }

  /// Upload image to Firebase Storage
  Future<String> uploadImage(String chatId, String senderId, File file) async {
    final fileId = _uuid.v4();
    final fileExtension = file.path.split('.').last;
    final ref = _storage
        .ref('chat_images')
        .child(chatId)
        .child('${senderId}_$fileId.$fileExtension');

    final uploadTask = ref.putFile(file);
    final snapshot = await uploadTask.whenComplete(() => {});
    final downloadUrl = await snapshot.ref.getDownloadURL();
    return downloadUrl;
  }

  /// Create or get existing chat between two users
  Future<String> getOrCreateChat(String userId1, String userId2) async {
    final chatId = _generateChatId(userId1, userId2);

    final chatDoc = await _firestore.collection('chats').doc(chatId).get();

    if (!chatDoc.exists) {
      // Create new chat
      await _firestore.collection('chats').doc(chatId).set({
        'memberIds': [userId1, userId2],
        'createdAt': FieldValue.serverTimestamp(),
        'lastMessage': '',
        'lastMessageTimestamp': null,
      });
    }

    return chatId;
  }

  /// Generate consistent chat ID from two user IDs
  String _generateChatId(String userId1, String userId2) {
    if (userId1.hashCode <= userId2.hashCode) {
      return '$userId1-$userId2';
    } else {
      return '$userId2-$userId1';
    }
  }
}