// lib/features/chat/presentation/screens/chat_list_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:app/core/theme/app_theme.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/features/auth/domain/entities/user_profile.dart';
import 'package:app/features/chat/presentation/providers/chat_providers.dart';
import 'package:app/features/chat/presentation/widgets/chat_conversation_item.dart';
import 'package:app/features/chat/presentation/widgets/active_members_list.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';

class ChatListScreen extends ConsumerWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ongoingChatsAsync = ref.watch(ongoingChatsProvider);
    final currentUserProfile = ref.watch(currentUserProfileProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(
          'Messages',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        elevation: 0,
        backgroundColor: AppTheme.white,
        foregroundColor: AppTheme.textDark,
      ),
      body: Column(
        children: [
          // Active members list at the top
          ActiveMembersList(
            onMemberTap: (member) => _startChatWithMember(context, ref, member),
          ),

          // Divider
          Container(
            height: 1,
            color: const Color(0xFFE5E7EB),
          ),

          // Ongoing chats list
          Expanded(
            child: ongoingChatsAsync.when(
              data: (chats) {
                if (chats.isEmpty) {
                  return _buildEmptyState(context);
                }

                return ListView.builder(
                  padding: const EdgeInsets.only(top: 12, bottom: 24),
                  itemCount: chats.length,
                  itemBuilder: (context, index) {
                    final chat = chats[index];
                    return ChatConversationItem(
                      chat: chat,
                      onTap: () {
                        context.push(
                          '${AppRoute.chat.path}/${chat.chatId}',
                          extra: chat.partner,
                        );
                      },
                    );
                  },
                );
              },
              loading: () => const Center(
                child: CircularProgressIndicator(),
              ),
              error: (error, stack) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64,
                        color: Colors.grey[300],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Error loading chats',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.textGrey,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        error.toString(),
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: AppTheme.textGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: currentUserProfile.maybeWhen(
        data: (profile) {
          if (profile == null) return null;
          return FloatingActionButton(
            onPressed: () {
              _showNewChatDialog(context, ref, profile.groupId);
            },
            backgroundColor: AppTheme.primaryGreen,
            child: const Icon(Icons.add, color: AppTheme.white),
          );
        },
        orElse: () => null,
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.chat_bubble_outline,
              size: 80,
              color: Colors.grey[300],
            ),
            const SizedBox(height: 24),
            Text(
              'No conversations yet',
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppTheme.textDark,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Start a conversation with a\ngroup member',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: AppTheme.textGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showNewChatDialog(BuildContext context, WidgetRef ref, String? groupId) {
    if (groupId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('You need to join a group first')),
      );
      return;
    }

    // Members are now shown at the top, FAB is deprecated
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Select a member from the list above')),
    );
  }

  Future<void> _startChatWithMember(
    BuildContext context,
    WidgetRef ref,
    UserProfile member,
  ) async {
    final currentUser = ref.read(currentUserProfileProvider).value;
    if (currentUser == null) return;

    try {
      // Show loading
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
          child: CircularProgressIndicator(),
        ),
      );

      // Get or create chat
      final chatId = await ref.read(chatRepositoryProvider).getOrCreateChat(
            currentUser.uid,
            member.uid,
          );

      // Close loading
      if (context.mounted) {
        Navigator.of(context).pop();
      }

      // Navigate to conversation
      if (context.mounted) {
        context.push(
          '${AppRoute.chat.path}/$chatId',
          extra: member,
        );
      }
    } catch (e) {
      // Close loading if still showing
      if (context.mounted) {
        Navigator.of(context).pop();
      }

      // Show error
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to start chat: $e'),
            backgroundColor: AppTheme.error,
          ),
        );
      }
    }
  }
}
