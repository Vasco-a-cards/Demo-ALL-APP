// lib/features/auth/presentation/widgets/edit_permissions_dialog.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/group_member.dart';
import '../providers/auth_provider.dart';
import '../providers/members_provider.dart';

class EditPermissionsDialog extends ConsumerStatefulWidget {
  final GroupMember member;

  const EditPermissionsDialog({
    Key? key,
    required this.member,
  }) : super(key: key);

  @override
  ConsumerState<EditPermissionsDialog> createState() =>
      _EditPermissionsDialogState();
}

class _EditPermissionsDialogState extends ConsumerState<EditPermissionsDialog> {
  late Set<Permission> _selectedPermissions;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _selectedPermissions = Set.from(widget.member.permissions);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      title: Row(
        children: [
          const Icon(Icons.edit, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Edit Permissions'),
                const SizedBox(height: 4),
                Text(
                  widget.member.userName,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Info sobre admins
              if (widget.member.isAdmin)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Colors.blue.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue[700]),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Admins have all permissions by default',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.blue[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else ...[
                // Permissions list
                Text(
                  'Select permissions:',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),

                // Calendar Permissions
                _buildPermissionCategory(
                  'Calendar & Medications',
                  Icons.calendar_today,
                  [
                    Permission.manageEntities,
                    Permission.confirmEntities,
                  ],
                ),
                const SizedBox(height: 16),

                // Photo Album Permissions
                _buildPermissionCategory(
                  'Photo Album',
                  Icons.photo_library,
                  [
                    Permission.managePhotoAlbum,
                    Permission.viewPhotoAlbum,
                  ],
                ),
                const SizedBox(height: 16),

                // Admin Permissions
                _buildPermissionCategory(
                  'Administration',
                  Icons.admin_panel_settings,
                  [
                    Permission.manageMembers,
                    Permission.manageGroupSettings,
                  ],
                ),
                const SizedBox(height: 16),

                // Sensitive Data
                _buildPermissionCategory(
                  'Sensitive Data',
                  Icons.lock,
                  [
                    Permission.viewSensitiveData,
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        if (!widget.member.isAdmin)
          ElevatedButton(
            onPressed: _isLoading ? null : _savePermissions,
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.primaryColor,
              foregroundColor: Colors.white,
            ),
            child: _isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Text('Save'),
          ),
      ],
    );
  }

  Widget _buildPermissionCategory(
    String title,
    IconData icon,
    List<Permission> permissions,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: Colors.grey[700]),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...permissions.map((permission) => _buildPermissionTile(permission)),
      ],
    );
  }

  Widget _buildPermissionTile(Permission permission) {
    final isSelected = _selectedPermissions.contains(permission);

    return CheckboxListTile(
      value: isSelected,
      onChanged: (value) {
        setState(() {
          if (value == true) {
            _selectedPermissions.add(permission);
          } else {
            _selectedPermissions.remove(permission);
          }
        });
      },
      title: Text(
        _getPermissionLabel(permission),
        style: const TextStyle(fontSize: 14),
      ),
      subtitle: Text(
        _getPermissionDescription(permission),
        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
      ),
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      controlAffinity: ListTileControlAffinity.leading,
    );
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

  String _getPermissionDescription(Permission permission) {
    switch (permission) {
      case Permission.manageEntities:
        return 'Create, edit, and delete medications, events, and routines';
      case Permission.confirmEntities:
        return 'Mark medications and tasks as completed';
      case Permission.manageMembers:
        return 'Invite and manage group members';
      case Permission.managePhotoAlbum:
        return 'Add, edit, and delete photos';
      case Permission.viewPhotoAlbum:
        return 'View photos in the album';
      case Permission.viewSensitiveData:
        return 'Access sensitive medical documents and reports';
      case Permission.manageGroupSettings:
        return 'Change group name and settings';
    }
  }

  Future<void> _savePermissions() async {
    setState(() => _isLoading = true);

    final authUser = ref.read(authStateStreamProvider).valueOrNull;
    if (authUser?.groupId == null) {
      setState(() => _isLoading = false);
      return;
    }

    await ref.read(memberActionsProvider.notifier).updatePermissions(
          groupId: authUser!.groupId!,
          targetUserId: widget.member.userId,
          targetUserName: widget.member.userName,
          newPermissions: _selectedPermissions.toList(),
        );

    setState(() => _isLoading = false);

    if (mounted) {
      Navigator.of(context).pop();
    }
  }
}
