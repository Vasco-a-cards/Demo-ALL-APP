import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';
import 'package:app/features/auth/domain/entities/user_profile.dart';
import 'package:app/features/chat/application/chat_service.dart';
import 'package:app/features/chat/data/datasources/firebase_chat_datasource.dart';
import 'package:app/features/chat/data/repositories/chat_repository.dart';
import 'package:app/features/chat/domain/models/chat_message.dart';
import 'package:app/features/chat/domain/models/chat_list_item_data.dart';

part 'chat_providers.g.dart';

@riverpod
FirebaseChatDatasource chatDatasource(ChatDatasourceRef ref) {
  return FirebaseChatDatasource();
}

@riverpod
ChatRepository chatRepository(ChatRepositoryRef ref) {
  return ChatRepository(datasource: ref.watch(chatDatasourceProvider));
}

@riverpod
ChatService chatService(ChatServiceRef ref) {
  return ChatService();
}

@riverpod
Stream<List<ChatMessage>> chatMessages(ChatMessagesRef ref, String chatId) {
  final chatRepository = ref.watch(chatRepositoryProvider);
  return chatRepository.getChatMessages(chatId);
}

@riverpod
Stream<List<ChatListItemData>> ongoingChats(OngoingChatsRef ref) {
  final userProfile = ref.watch(currentUserProfileProvider);
  final chatService = ref.watch(chatServiceProvider);

  return userProfile.when(
    data: (user) {
      if (user == null) {
        return Stream.value([]);
      }
      return chatService.watchOngoingChats(user.uid);
    },
    loading: () => Stream.value([]),
    error: (_, __) => Stream.value([]),
  );
}

// Provider to get group members for chat
final groupMembersProvider = FutureProvider<List<UserProfile>>((ref) async {
  final userProfile = ref.watch(currentUserProfileProvider);
  final chatService = ref.watch(chatServiceProvider);

  return userProfile.when(
    data: (user) async {
      if (user == null || user.groupId == null) {
        return [];
      }
      return chatService.getGroupMembers(user.groupId!, user.uid);
    },
    loading: () => Future.value([]),
    error: (_, __) => Future.value([]),
  );
});
