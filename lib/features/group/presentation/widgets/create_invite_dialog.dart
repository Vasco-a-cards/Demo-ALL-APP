// lib/features/group/presentation/widgets/create_invite_dialog.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app/features/auth/domain/usecases/create_group_invite.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';
import 'package:app/features/auth/presentation/providers/repository_providers.dart';

class CreateInviteDialog extends ConsumerStatefulWidget {
  final String groupId;
  final String userName;

  const CreateInviteDialog({
    super.key,
    required this.groupId,
    required this.userName,
  });

  @override
  ConsumerState<CreateInviteDialog> createState() => _CreateInviteDialogState();

  static Future<void> show(
    BuildContext context,
    String groupId,
    String userName,
  ) {
    return showDialog(
      context: context,
      builder: (context) => CreateInviteDialog(
        groupId: groupId,
        userName: userName,
      ),
    );
  }
}

class _CreateInviteDialogState extends ConsumerState<CreateInviteDialog> {
  final _formKey = GlobalKey<FormState>();
  final _maxUsesController = TextEditingController(text: '10');
  int _validityDays = 7;
  bool _isLoading = false;
  String? _generatedCode;
  DateTime? _expiryDate;

  @override
  void dispose() {
    _maxUsesController.dispose();
    super.dispose();
  }

  Future<void> _createInvite() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final userProfile = ref.read(currentUserProfileProvider).value;

      if (userProfile == null) {
        throw Exception('User profile not found');
      }

      // Create use case instance
      final createInviteUseCase = CreateGroupInvite(
        inviteRepository: ref.read(groupInviteRepositoryProvider),
        memberRepository: ref.read(groupMemberRepositoryProvider),
        activityRepository: ref.read(activityLogRepositoryProvider),
      );

      // Execute use case
      final result = await createInviteUseCase(
        groupId: widget.groupId,
        createdBy: userProfile.uid,
        createdByName: userProfile.name,
        maxUses: int.tryParse(_maxUsesController.text) ?? 10,
        validity: Duration(days: _validityDays),
      );

      if (!mounted) return;

      result.fold(
        (failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: ${failure.message}'),
              backgroundColor: Colors.red,
            ),
          );
          setState(() {
            _isLoading = false;
          });
        },
        (invite) {
          setState(() {
            _generatedCode = invite.code;
            _expiryDate = invite.expiresAt;
            _isLoading = false;
          });
        },
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _copyCode() {
    if (_generatedCode != null) {
      Clipboard.setData(ClipboardData(text: _generatedCode!));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invite code copied to clipboard!'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: _generatedCode == null
              ? _buildInviteForm()
              : _buildInviteResult(),
        ),
      ),
    );
  }

  Widget _buildInviteForm() {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF5BA3E8).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.person_add,
                  color: Color(0xFF5BA3E8),
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Create Invite',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Description
          Text(
            'Create an invitation code to add new members to your group.',
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey[600],
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),

          // Max Uses Field
          TextFormField(
            controller: _maxUsesController,
            decoration: InputDecoration(
              labelText: 'Maximum Uses',
              prefixIcon: const Icon(Icons.people_outline),
              helperText: 'How many people can use this invite',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Color(0xFF5BA3E8),
                  width: 2,
                ),
              ),
            ),
            keyboardType: TextInputType.number,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter maximum uses';
              }
              final num = int.tryParse(value);
              if (num == null || num < 1) {
                return 'Must be at least 1';
              }
              if (num > 100) {
                return 'Maximum 100 uses';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),

          // Validity Slider
          Text(
            'Valid for: $_validityDays days',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 8),
          Slider(
            value: _validityDays.toDouble(),
            min: 1,
            max: 30,
            divisions: 29,
            activeColor: const Color(0xFF5BA3E8),
            label: '$_validityDays days',
            onChanged: (value) {
              setState(() {
                _validityDays = value.toInt();
              });
            },
          ),
          Text(
            'Invite will expire in $_validityDays ${_validityDays == 1 ? "day" : "days"}',
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 24),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _isLoading ? null : () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    side: const BorderSide(color: Color(0xFF5BA3E8)),
                  ),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _createInvite,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5BA3E8),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : const Text(
                          'Create',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInviteResult() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Success Icon
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.green.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 64,
          ),
        ),
        const SizedBox(height: 24),

        // Title
        const Text(
          'Invite Created!',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 12),

        // Description
        Text(
          'Share this code with people you want to invite to your group.',
          style: TextStyle(
            fontSize: 15,
            color: Colors.grey[600],
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),

        // Invite Code Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF5BA3E8).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFF5BA3E8).withValues(alpha: 0.3),
            ),
          ),
          child: Column(
            children: [
              const Text(
                'INVITE CODE',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF5BA3E8),
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _generatedCode!,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                      letterSpacing: 4,
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    icon: const Icon(Icons.copy),
                    color: const Color(0xFF5BA3E8),
                    onPressed: _copyCode,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Expiry Info
        if (_expiryDate != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.access_time, size: 18, color: Colors.orange),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Expires: ${_formatDate(_expiryDate!)}',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.orange,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 24),

        // Close Button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF5BA3E8),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Done',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} at ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}
