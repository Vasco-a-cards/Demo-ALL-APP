import 'package:app/features/auth/domain/entities/user_profile.dart';
import 'package:app/features/chat/domain/models/chat_list_item_data.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatService {
  final FirebaseFirestore _firestore;

  ChatService({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Watch ongoing chats for a user
  /// Returns a stream of chat list items with partner info and last message
  Stream<List<ChatListItemData>> watchOngoingChats(String userId) {
    return _firestore
        .collection('chats')
        .where('memberIds', arrayContains: userId)
        .orderBy('lastMessageTimestamp', descending: true)
        .snapshots()
        .asyncMap((chatSnapshot) async {
      if (chatSnapshot.docs.isEmpty) {
        return <ChatListItemData>[];
      }

      final chatItems = <ChatListItemData>[];

      for (final chatDoc in chatSnapshot.docs) {
        try {
          final chatData = chatDoc.data();
          final List<String> memberIds =
              List<String>.from(chatData['memberIds'] ?? []);
          final String otherUserId =
              memberIds.firstWhere((id) => id != userId, orElse: () => '');

          if (otherUserId.isEmpty) continue;

          // Get other user's profile
          final userDoc =
              await _firestore.collection('users').doc(otherUserId).get();

          if (!userDoc.exists) continue;

          final partner = UserProfile.fromJson(userDoc.data()!);

          // Get last message from chat metadata
          final lastMessage = chatData['lastMessage'] as String? ?? '';
          final lastMessageTimestamp =
              chatData['lastMessageTimestamp'] as Timestamp?;

          // Get unread count for this user
          final unreadCount = chatData['unreadCount_$userId'] as int? ?? 0;

          chatItems.add(ChatListItemData(
            chatId: chatDoc.id,
            partner: partner,
            lastMessage: lastMessage.isEmpty ? 'No messages yet' : lastMessage,
            lastMessageTimestamp: lastMessageTimestamp,
            unreadCount: unreadCount,
          ));
        } catch (e) {
          print('Error processing chat ${chatDoc.id}: $e');
          continue;
        }
      }

      return chatItems;
    });
  }

  /// Get list of group members to start chats with
  Future<List<UserProfile>> getGroupMembers(String groupId, String currentUserId) async {
    final groupDoc = await _firestore.collection('groups').doc(groupId).get();

    if (!groupDoc.exists) return [];

    final memberIds = List<String>.from(groupDoc.data()?['memberIds'] ?? []);

    // Remove current user from list
    memberIds.remove(currentUserId);

    final members = <UserProfile>[];

    for (final memberId in memberIds) {
      try {
        final userDoc = await _firestore.collection('users').doc(memberId).get();
        if (userDoc.exists) {
          members.add(UserProfile.fromJson(userDoc.data()!));
        }
      } catch (e) {
        print('Error loading member $memberId: $e');
      }
    }

    return members;
  }
}
