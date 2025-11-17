// lib/features/profile/presentation/widgets/allergies_widget.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app/features/profile/domain/entities/allergy.dart';
import 'package:app/features/profile/presentation/providers/medical_profile_providers.dart';

/// Allergies Widget
///
/// Displays a list of patient allergies with CRUD operations
class AllergiesWidget extends ConsumerWidget {
  final String patientId;

  const AllergiesWidget({
    super.key,
    required this.patientId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allergiesAsync = ref.watch(allergiesProvider(patientId));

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
                      Icons.warning_amber_rounded,
                      color: Colors.red[700],
                      size: 24,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Allergies',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: () => _showAddAllergyDialog(context, ref),
                  tooltip: 'Add Allergy',
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(height: 1),
            const SizedBox(height: 12),
            allergiesAsync.when(
              data: (allergies) {
                if (allergies.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        'No allergies recorded',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  );
                }
                return Column(
                  children: allergies
                      .map((allergy) => _buildAllergyItem(context, ref, allergy))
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

  Widget _buildAllergyItem(
    BuildContext context,
    WidgetRef ref,
    Allergy allergy,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: allergy.isCritical
            ? Colors.red.shade50
            : Color(allergy.allergyType.colorValue).withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: allergy.isCritical
              ? Colors.red.shade300
              : Color(allergy.allergyType.colorValue).withValues(alpha: 0.3),
          width: allergy.isCritical ? 2 : 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Color(allergy.allergyType.colorValue).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              IconData(allergy.typeIcon, fontFamily: 'MaterialIcons'),
              color: Color(allergy.allergyType.colorValue),
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (allergy.isCritical)
                      const Padding(
                        padding: EdgeInsets.only(right: 4),
                        child: Icon(
                          Icons.emergency,
                          size: 16,
                          color: Colors.red,
                        ),
                      ),
                    Expanded(
                      child: Text(
                        allergy.allergen,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: allergy.isCritical
                              ? FontWeight.bold
                              : FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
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
                        color: Color(allergy.allergyType.colorValue)
                            .withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        allergy.allergyType.label,
                        style: TextStyle(
                          fontSize: 10,
                          color: Color(allergy.allergyType.colorValue),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Color(allergy.severityColor).withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        allergy.severity.label,
                        style: TextStyle(
                          fontSize: 10,
                          color: Color(allergy.severityColor),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                if (allergy.reaction != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Reaction: ${allergy.reaction}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.grey,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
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
                _showEditAllergyDialog(context, ref, allergy);
              } else if (value == 'delete') {
                _confirmDelete(context, ref, allergy);
              }
            },
          ),
        ],
      ),
    );
  }

  void _showAddAllergyDialog(BuildContext context, WidgetRef ref) {
    // TODO: Show dialog to add new allergy
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add allergy dialog - To be implemented')),
    );
  }

  void _showEditAllergyDialog(
    BuildContext context,
    WidgetRef ref,
    Allergy allergy,
  ) {
    // TODO: Show dialog to edit allergy
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Edit ${allergy.allergen} - To be implemented')),
    );
  }

  void _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    Allergy allergy,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Allergy'),
        content: Text('Are you sure you want to delete "${allergy.allergen}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              if (allergy.id != null) {
                await ref
                    .read(medicalProfileNotifierProvider.notifier)
                    .deleteAllergy(allergy.id!);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Allergy deleted')),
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
