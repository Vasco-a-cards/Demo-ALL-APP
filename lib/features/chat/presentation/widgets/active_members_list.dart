// lib/features/chat/presentation/widgets/active_members_list.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:app/core/theme/app_theme.dart';
import 'package:app/core/widgets/user_avatar.dart';
import 'package:app/features/auth/domain/entities/user_profile.dart';
import 'package:app/features/chat/presentation/providers/chat_providers.dart';

class ActiveMembersList extends ConsumerWidget {
  final Function(UserProfile member) onMemberTap;

  const ActiveMembersList({
    super.key,
    required this.onMemberTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final groupMembersAsync = ref.watch(groupMembersProvider);

    return Container(
      color: AppTheme.white,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Group Members',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.textDark,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 90,
            child: groupMembersAsync.when(
              data: (members) {
                if (members.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'No group members found',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: AppTheme.textGrey,
                        ),
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: members.length,
                  itemBuilder: (context, index) {
                    final member = members[index];
                    return _MemberItem(
                      member: member,
                      onTap: () => onMemberTap(member),
                    );
                  },
                );
              },
              loading: () => const Center(
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              error: (error, stack) => Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Error loading members',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: AppTheme.error,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MemberItem extends StatelessWidget {
  final UserProfile member;
  final VoidCallback onTap;

  const _MemberItem({
    required this.member,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 70,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            UserAvatar(
              imageUrl: member.photoUrl,
              name: member.name,
              size: 54,
              showBorder: true,
              borderColor: AppTheme.primaryGreen,
            ),
            const SizedBox(height: 6),
            Text(
              member.name,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppTheme.textDark,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
