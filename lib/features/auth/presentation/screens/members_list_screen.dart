// lib/features/auth/presentation/screens/members_list_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/group_member.dart';
import '../../domain/entities/user_profile.dart';
import '../providers/auth_provider.dart';
import '../providers/members_provider.dart';

class MembersListScreen extends ConsumerWidget {
  const MembersListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final membersState = ref.watch(groupMembersProvider);
    final currentUser = ref.watch(authStateStreamProvider).valueOrNull;
    final currentMember = ref.watch(currentUserMemberProvider).valueOrNull;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Group Members'),
        elevation: 0,
      ),
      body: membersState.when(
        data: (members) {
          if (members.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.people_outline,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No members yet',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }

          // Ordenar: Super Admin → Admins → Members
          final sortedMembers = _sortMembers(members);

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: sortedMembers.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final member = sortedMembers[index];
              final isCurrentUser = member.userId == currentUser?.uid;

              return _MemberCard(
                member: member,
                isCurrentUser: isCurrentUser,
                canManage: currentMember?.isAdmin ?? false,
                onTap: () {
                  // Navegar para detalhes do membro
                  context.push('/members/${member.userId}');
                },
              );
            },
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 60,
                color: Colors.red[300],
              ),
              const SizedBox(height: 16),
              Text(
                'Error loading members',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                error.toString(),
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: currentMember?.isAdmin ?? false
          ? FloatingActionButton.extended(
              onPressed: () {
                // TODO: Mostrar dialog para criar convite
                _showCreateInviteDialog(context, ref);
              },
              icon: const Icon(Icons.person_add),
              label: const Text('Invite Member'),
            )
          : null,
    );
  }

  List<GroupMember> _sortMembers(List<GroupMember> members) {
    final sorted = List<GroupMember>.from(members);
    sorted.sort((a, b) {
      // Super Admin first
      if (a.isSuperAdmin && !b.isSuperAdmin) return -1;
      if (!a.isSuperAdmin && b.isSuperAdmin) return 1;

      // Then Admins
      if (a.isAdmin && !b.isAdmin) return -1;
      if (!a.isAdmin && b.isAdmin) return 1;

      // Then by name
      return a.userName.compareTo(b.userName);
    });
    return sorted;
  }

  void _showCreateInviteDialog(BuildContext context, WidgetRef ref) {
    // TODO: Implementar dialog de criação de convite
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Create invite feature coming soon!'),
      ),
    );
  }
}

class _MemberCard extends StatelessWidget {
  final GroupMember member;
  final bool isCurrentUser;
  final bool canManage;
  final VoidCallback onTap;

  const _MemberCard({
    required this.member,
    required this.isCurrentUser,
    required this.canManage,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: canManage || isCurrentUser ? onTap : null,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Avatar
              CircleAvatar(
                radius: 28,
                backgroundColor: _getAvatarColor(),
                child: Text(
                  _getInitials(member.userName),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            member.userName,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (isCurrentUser) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: theme.primaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'You',
                              style: TextStyle(
                                fontSize: 12,
                                color: theme.primaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      member.userEmail,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        _buildChip(
                          label: _getAccessLevelLabel(),
                          color: _getAccessLevelColor(),
                        ),
                        _buildChip(
                          label: _getRoleLabel(),
                          color: _getRoleColor(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Arrow icon if can manage
              if (canManage || isCurrentUser) ...[
                const SizedBox(width: 8),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.grey[400],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChip({required String label, required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  String _getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  Color _getAvatarColor() {
    if (member.isSuperAdmin) return Colors.purple;
    if (member.isAdmin) return Colors.blue;
    return Colors.green;
  }

  String _getAccessLevelLabel() {
    if (member.isSuperAdmin) return 'Super Admin';
    if (member.isAdmin) return 'Admin';
    return 'Member';
  }

  Color _getAccessLevelColor() {
    if (member.isSuperAdmin) return Colors.purple;
    if (member.isAdmin) return Colors.blue;
    return Colors.green;
  }

  String _getRoleLabel() {
    switch (member.role) {
      case UserRole.patient:
        return 'Patient';
      case UserRole.caregiver:
        return 'Caregiver';
      case UserRole.family:
        return 'Family';
    }
  }

  Color _getRoleColor() {
    switch (member.role) {
      case UserRole.patient:
        return Colors.red;
      case UserRole.caregiver:
        return Colors.orange;
      case UserRole.family:
        return Colors.teal;
    }
  }
}
