// lib/features/profile/presentation/screens/user_profile_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';
import 'package:app/features/auth/domain/entities/user_profile.dart';
import 'package:app/features/profile/presentation/widgets/edit_profile_dialog.dart';
import 'package:app/features/profile/presentation/widgets/profile_photo_widget.dart';

class UserProfileScreen extends ConsumerWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userProfileAsync = ref.watch(currentUserProfileProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1F2937),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              final profile = userProfileAsync.value;
              if (profile != null) {
                EditProfileDialog.show(context, profile);
              }
            },
          ),
        ],
      ),
      body: userProfileAsync.when(
        data: (profile) {
          if (profile == null) {
            return const Center(
              child: Text('No profile data available'),
            );
          }
          return _buildProfileContent(context, profile);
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
                size: 64,
                color: Colors.red[300],
              ),
              const SizedBox(height: 16),
              Text(
                'Error loading profile',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.red[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                error.toString(),
                style: TextStyle(color: Colors.grey[600]),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileContent(BuildContext context, UserProfile profile) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Header with Photo
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
            child: Column(
              children: [
                // Profile Photo
                ProfilePhotoWidget(
                  profile: profile,
                  radius: 60,
                  editable: true,
                ),
                const SizedBox(height: 16),
                // Name
                Text(
                  profile.name.isNotEmpty ? profile.name : 'No name',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 4),
                // Email
                Text(
                  profile.email,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 12),
                // Role Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: _getRoleColor(profile.role).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _getRoleLabel(profile.role),
                    style: TextStyle(
                      color: _getRoleColor(profile.role),
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Personal Information
          _buildSection(
            title: 'Personal Information',
            children: [
              if (profile.gender != null)
                _buildInfoTile(
                  icon: Icons.person_outline,
                  label: 'Gender',
                  value: _getGenderLabel(profile.gender!),
                ),
              if (profile.dateOfBirth != null)
                _buildInfoTile(
                  icon: Icons.cake_outlined,
                  label: 'Date of Birth',
                  value: _formatDate(profile.dateOfBirth!),
                ),
              if (profile.phoneNumber.isNotEmpty)
                _buildInfoTile(
                  icon: Icons.phone_outlined,
                  label: 'Phone',
                  value: profile.phoneNumber,
                ),
              if (profile.address.isNotEmpty)
                _buildInfoTile(
                  icon: Icons.location_on_outlined,
                  label: 'Address',
                  value: profile.address,
                ),
            ],
          ),

          const SizedBox(height: 16),

          // Account Settings
          _buildSection(
            title: 'Account Settings',
            children: [
              _buildSwitchTile(
                icon: Icons.notifications_outlined,
                label: 'Notifications',
                value: profile.notificationsEnabled,
                onChanged: (value) {
                  // TODO: Implement toggle
                },
              ),
              if (profile.role == UserRole.caregiver)
                _buildSwitchTile(
                  icon: Icons.medication_outlined,
                  label: 'Can Confirm Medication',
                  value: profile.canConfirmMedication,
                  onChanged: (value) {
                    // TODO: Implement toggle
                  },
                ),
            ],
          ),

          const SizedBox(height: 16),

          // Group Information
          if (profile.groupId != null)
            _buildSection(
              title: 'Group',
              children: [
                _buildInfoTile(
                  icon: Icons.group_outlined,
                  label: 'Group ID',
                  value: profile.groupId!,
                ),
                ListTile(
                  leading: const Icon(
                    Icons.arrow_forward,
                    color: Color(0xFF5BA3E8),
                  ),
                  title: const Text('View Group'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // Navigate to group page
                    context.push('/group');
                  },
                ),
              ],
            ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF5BA3E8)),
      title: Text(
        label,
        style: TextStyle(
          fontSize: 14,
          color: Colors.grey[600],
        ),
      ),
      subtitle: Text(
        value,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Color(0xFF1F2937),
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      secondary: Icon(icon, color: const Color(0xFF5BA3E8)),
      title: Text(label),
      value: value,
      onChanged: onChanged,
      activeColor: const Color(0xFF5BA3E8),
    );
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
        return Colors.blue;
      case UserRole.caregiver:
        return Colors.green;
      case UserRole.family:
        return Colors.orange;
    }
  }

  String _getGenderLabel(Gender gender) {
    switch (gender) {
      case Gender.male:
        return 'Male';
      case Gender.female:
        return 'Female';
      case Gender.other:
        return 'Other';
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
