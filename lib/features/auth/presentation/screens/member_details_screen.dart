// lib/features/auth/presentation/screens/member_details_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/group_member.dart';
import '../../domain/entities/user_profile.dart';
import '../providers/auth_provider.dart';
import '../providers/members_provider.dart';
import '../widgets/edit_permissions_dialog.dart';

class MemberDetailsScreen extends ConsumerWidget {
  final String userId;

  const MemberDetailsScreen({
    Key? key,
    required this.userId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final memberState = ref.watch(memberByUserIdProvider(userId));
    final currentUser = ref.watch(authStateStreamProvider).valueOrNull;
    final currentMember = ref.watch(currentUserMemberProvider).valueOrNull;
    final actionsState = ref.watch(memberActionsProvider);

    // Listen to actions state for success/error messages
    ref.listen(memberActionsProvider, (previous, next) {
      if (next.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.error!),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
        ref.read(memberActionsProvider.notifier).clearMessages();
      }
      if (next.successMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.successMessage!),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
        ref.read(memberActionsProvider.notifier).clearMessages();

        // Se foi remoção, voltar para lista
        if (next.successMessage!.contains('removed')) {
          context.pop();
        }
      }
    });

    return memberState.when(
      data: (member) {
        if (member == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Member Details')),
            body: const Center(
              child: Text('Member not found'),
            ),
          );
        }

        final isCurrentUser = member.userId == currentUser?.uid;
        final canManage = currentMember?.isAdmin ?? false;
        final isSuperAdmin = currentMember?.isSuperAdmin ?? false;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Member Details'),
            elevation: 0,
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                // Header com avatar e info
                _buildHeader(context, theme, member, isCurrentUser),

                const SizedBox(height: 24),

                // Informações básicas
                _buildInfoSection(context, theme, member),

                const SizedBox(height: 24),

                // Permissões (se for Member)
                if (!member.isAdmin)
                  _buildPermissionsSection(
                    context,
                    theme,
                    member,
                    canManage && !isCurrentUser,
                  ),

                const SizedBox(height: 24),

                // Ações (apenas para admins)
                if (canManage && !isCurrentUser)
                  _buildActionsSection(
                    context,
                    theme,
                    member,
                    isSuperAdmin,
                    actionsState.isLoading,
                  ),

                const SizedBox(height: 32),
              ],
            ),
          ),
        );
      },
      loading: () => Scaffold(
        appBar: AppBar(title: const Text('Member Details')),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) => Scaffold(
        appBar: AppBar(title: const Text('Member Details')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 60, color: Colors.red),
              const SizedBox(height: 16),
              Text(error.toString()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    ThemeData theme,
    GroupMember member,
    bool isCurrentUser,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            theme.primaryColor.withOpacity(0.1),
            Colors.white,
          ],
        ),
      ),
      child: Column(
        children: [
          // Avatar
          CircleAvatar(
            radius: 50,
            backgroundColor: _getAvatarColor(member),
            child: Text(
              _getInitials(member.userName),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Nome
          Text(
            member.userName,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),

          // Email
          Text(
            member.userEmail,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),

          // Badges
          Wrap(
            spacing: 12,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              _buildLargeBadge(
                label: _getAccessLevelLabel(member),
                color: _getAccessLevelColor(member),
                icon: _getAccessLevelIcon(member),
              ),
              _buildLargeBadge(
                label: _getRoleLabel(member.role),
                color: _getRoleColor(member.role),
                icon: _getRoleIcon(member.role),
              ),
              if (isCurrentUser)
                _buildLargeBadge(
                  label: 'You',
                  color: theme.primaryColor,
                  icon: Icons.person,
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLargeBadge({
    required String label,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(
    BuildContext context,
    ThemeData theme,
    GroupMember member,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Information',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              _buildInfoRow(
                icon: Icons.badge_outlined,
                label: 'User ID',
                value: member.userId,
              ),
              const Divider(height: 24),
              _buildInfoRow(
                icon: Icons.calendar_today_outlined,
                label: 'Joined',
                value: _formatDate(member.joinedAt),
              ),
              if (member.lastActive != null) ...[
                const Divider(height: 24),
                _buildInfoRow(
                  icon: Icons.access_time,
                  label: 'Last Active',
                  value: _formatDate(member.lastActive!),
                ),
              ],
              const Divider(height: 24),
              _buildInfoRow(
                icon: Icons.toggle_on_outlined,
                label: 'Status',
                value: member.isActive ? 'Active' : 'Inactive',
                valueColor: member.isActive ? Colors.green : Colors.red,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: valueColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPermissionsSection(
    BuildContext context,
    ThemeData theme,
    GroupMember member,
    bool canEdit,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Permissions',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (canEdit)
                    TextButton.icon(
                      onPressed: () {
                        _showEditPermissionsDialog(context, member);
                      },
                      icon: const Icon(Icons.edit, size: 18),
                      label: const Text('Edit'),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              if (member.permissions.isEmpty)
                Text(
                  'No permissions granted',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontStyle: FontStyle.italic,
                  ),
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: member.permissions.map((permission) {
                    return Chip(
                      label: Text(_getPermissionLabel(permission)),
                      avatar: Icon(
                        _getPermissionIcon(permission),
                        size: 18,
                      ),
                    );
                  }).toList(),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionsSection(
    BuildContext context,
    ThemeData theme,
    GroupMember member,
    bool isSuperAdmin,
    bool isLoading,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Actions',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              // Promover a Admin (apenas Super Admin pode)
              if (isSuperAdmin && !member.isAdmin)
                _buildActionButton(
                  icon: Icons.shield_outlined,
                  label: 'Promote to Admin',
                  color: Colors.blue,
                  onPressed: isLoading
                      ? null
                      : () => _showPromoteDialog(context, member),
                ),

              // Transferir Propriedade (apenas Super Admin para outros Admins)
              if (isSuperAdmin && member.isAdmin && !member.isSuperAdmin) ...[
                const SizedBox(height: 12),
                _buildActionButton(
                  icon: Icons.swap_horiz,
                  label: 'Transfer Ownership',
                  color: Colors.purple,
                  onPressed: isLoading
                      ? null
                      : () => _showTransferOwnershipDialog(context, member),
                ),
              ],

              // Remover Membro (não pode remover Super Admin)
              if (!member.isSuperAdmin) ...[
                const SizedBox(height: 12),
                _buildActionButton(
                  icon: Icons.person_remove_outlined,
                  label: 'Remove from Group',
                  color: Colors.red,
                  onPressed: isLoading
                      ? null
                      : () => _showRemoveMemberDialog(context, member),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback? onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label),
        style: OutlinedButton.styleFrom(
          foregroundColor: color,
          side: BorderSide(color: color, width: 2),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  // ============================================================================
  // DIALOGS
  // ============================================================================

  void _showEditPermissionsDialog(BuildContext context, GroupMember member) {
    showDialog(
      context: context,
      builder: (context) => EditPermissionsDialog(member: member),
    );
  }

  void _showPromoteDialog(BuildContext context, GroupMember member) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Promote to Admin'),
        content: Text(
          'Are you sure you want to promote ${member.userName} to Admin?\n\n'
          'They will have full permissions to manage the group and members.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _promoteToAdmin(context, member);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
            child: const Text('Promote'),
          ),
        ],
      ),
    );
  }

  void _showTransferOwnershipDialog(BuildContext context, GroupMember member) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Transfer Ownership'),
        content: Text(
          'Are you sure you want to transfer group ownership to ${member.userName}?\n\n'
          '⚠️ You will become a regular Admin and will no longer have Super Admin privileges.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _transferOwnership(context, member);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              foregroundColor: Colors.white,
            ),
            child: const Text('Transfer'),
          ),
        ],
      ),
    );
  }

  void _showRemoveMemberDialog(BuildContext context, GroupMember member) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove Member'),
        content: Text(
          'Are you sure you want to remove ${member.userName} from the group?\n\n'
          'This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _removeMember(context, member);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }

  // ============================================================================
  // ACTIONS
  // ============================================================================

  void _promoteToAdmin(BuildContext context, GroupMember member) {
    final ref = ProviderScope.containerOf(context);
    final authUser = ref.read(authStateStreamProvider).valueOrNull;

    if (authUser?.groupId == null) return;

    ref.read(memberActionsProvider.notifier).promoteToAdmin(
          groupId: authUser!.groupId!,
          targetUserId: member.userId,
          targetUserName: member.userName,
        );
  }

  void _transferOwnership(BuildContext context, GroupMember member) {
    final ref = ProviderScope.containerOf(context);
    final authUser = ref.read(authStateStreamProvider).valueOrNull;

    if (authUser?.groupId == null) return;

    ref.read(memberActionsProvider.notifier).transferSuperAdmin(
          groupId: authUser!.groupId!,
          newSuperAdminId: member.userId,
          newSuperAdminName: member.userName,
        );
  }

  void _removeMember(BuildContext context, GroupMember member) {
    final ref = ProviderScope.containerOf(context);
    final authUser = ref.read(authStateStreamProvider).valueOrNull;

    if (authUser?.groupId == null) return;

    ref.read(memberActionsProvider.notifier).removeMember(
          groupId: authUser!.groupId!,
          targetUserId: member.userId,
          targetUserName: member.userName,
        );
  }

  // ============================================================================
  // HELPERS
  // ============================================================================

  String _getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  Color _getAvatarColor(GroupMember member) {
    if (member.isSuperAdmin) return Colors.purple;
    if (member.isAdmin) return Colors.blue;
    return Colors.green;
  }

  String _getAccessLevelLabel(GroupMember member) {
    if (member.isSuperAdmin) return 'Super Admin';
    if (member.isAdmin) return 'Admin';
    return 'Member';
  }

  Color _getAccessLevelColor(GroupMember member) {
    if (member.isSuperAdmin) return Colors.purple;
    if (member.isAdmin) return Colors.blue;
    return Colors.green;
  }

  IconData _getAccessLevelIcon(GroupMember member) {
    if (member.isSuperAdmin) return Icons.stars;
    if (member.isAdmin) return Icons.shield;
    return Icons.person;
  }

  String _getRoleLabel(UserRole role) {
    switch (role) {
      case UserRole.patient:
        return 'Patient';
      case UserRole.caregiver:
        return 'Caregiver';
      case UserRole.family:
        return 'Family';
    }
  }

  Color _getRoleColor(UserRole role) {
    switch (role) {
      case UserRole.patient:
        return Colors.red;
      case UserRole.caregiver:
        return Colors.orange;
      case UserRole.family:
        return Colors.teal;
    }
  }

  IconData _getRoleIcon(UserRole role) {
    switch (role) {
      case UserRole.patient:
        return Icons.local_hospital;
      case UserRole.caregiver:
        return Icons.favorite;
      case UserRole.family:
        return Icons.family_restroom;
    }
  }

  String _getPermissionLabel(Permission permission) {
    switch (permission) {
      case Permission.manageEntities:
        return 'Manage Calendar';
      case Permission.confirmEntities:
        return 'Confirm Medications';
      case Permission.manageMembers:
        return 'Manage Members';
      case Permission.managePhotoAlbum:
        return 'Manage Photos';
      case Permission.viewPhotoAlbum:
        return 'View Photos';
      case Permission.viewSensitiveData:
        return 'View Sensitive Data';
      case Permission.manageGroupSettings:
        return 'Manage Settings';
    }
  }

  IconData _getPermissionIcon(Permission permission) {
    switch (permission) {
      case Permission.manageEntities:
        return Icons.calendar_today;
      case Permission.confirmEntities:
        return Icons.check_circle;
      case Permission.manageMembers:
        return Icons.people;
      case Permission.managePhotoAlbum:
        return Icons.photo_library;
      case Permission.viewPhotoAlbum:
        return Icons.photo;
      case Permission.viewSensitiveData:
        return Icons.lock;
      case Permission.manageGroupSettings:
        return Icons.settings;
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      if (difference.inHours == 0) {
        return '${difference.inMinutes} minutes ago';
      }
      return '${difference.inHours} hours ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
