// lib/features/profile/presentation/widgets/medical_conditions_widget.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app/features/profile/domain/entities/medical_condition.dart';
import 'package:app/features/profile/presentation/providers/medical_profile_providers.dart';

/// Medical Conditions Widget
///
/// Displays a list of active medical conditions with CRUD operations
class MedicalConditionsWidget extends ConsumerWidget {
  final String patientId;

  const MedicalConditionsWidget({
    super.key,
    required this.patientId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final conditionsAsync = ref.watch(medicalConditionsProvider(patientId));

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.medical_information,
                      color: Colors.orange[700],
                      size: 24,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Medical Conditions',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: () => _showAddConditionDialog(context, ref),
                  tooltip: 'Add Condition',
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(height: 1),
            const SizedBox(height: 12),
            conditionsAsync.when(
              data: (conditions) {
                if (conditions.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        'No medical conditions recorded',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  );
                }
                return Column(
                  children: conditions
                      .map((condition) => _buildConditionItem(context, ref, condition))
                      .toList(),
                );
              },
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
              error: (error, stack) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Error: ${error.toString()}',
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConditionItem(
    BuildContext context,
    WidgetRef ref,
    MedicalCondition condition,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Color(condition.severityColor).withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: Color(condition.severityColor),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  condition.name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Color(condition.severityColor).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        condition.severity.label,
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(condition.severityColor),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    if (condition.diagnosisDate != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        condition.diagnosisDuration,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                    if (condition.isChronic) ...[
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.timelapse,
                        size: 14,
                        color: Colors.grey,
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          PopupMenuButton(
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    Icon(Icons.edit, size: 18),
                    SizedBox(width: 8),
                    Text('Edit'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(Icons.delete, size: 18, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Delete', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
            onSelected: (value) {
              if (value == 'edit') {
                _showEditConditionDialog(context, ref, condition);
              } else if (value == 'delete') {
                _confirmDelete(context, ref, condition);
              }
            },
          ),
        ],
      ),
    );
  }

  void _showAddConditionDialog(BuildContext context, WidgetRef ref) {
    // TODO: Show dialog to add new condition
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add condition dialog - To be implemented')),
    );
  }

  void _showEditConditionDialog(
    BuildContext context,
    WidgetRef ref,
    MedicalCondition condition,
  ) {
    // TODO: Show dialog to edit condition
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Edit ${condition.name} - To be implemented')),
    );
  }

  void _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    MedicalCondition condition,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Condition'),
        content: Text('Are you sure you want to delete "${condition.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              if (condition.id != null) {
                await ref
                    .read(medicalProfileNotifierProvider.notifier)
                    .deleteMedicalCondition(condition.id!);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Condition deleted')),
                  );
                }
              }
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
