// lib/features/health/presentation/screens/npiq_questionnaire_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:app/features/health/domain/entities/npiq_assessment.dart';
import 'package:app/features/health/presentation/providers/health_providers.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';

/// NPI-Q (Neuropsychiatric Inventory Questionnaire) Assessment Screen
///
/// Assesses 12 behavioral and psychological symptoms and caregiver distress
class NpiqQuestionnaireScreen extends ConsumerStatefulWidget {
  const NpiqQuestionnaireScreen({super.key});

  @override
  ConsumerState<NpiqQuestionnaireScreen> createState() =>
      _NpiqQuestionnaireScreenState();
}

class _NpiqQuestionnaireScreenState
    extends ConsumerState<NpiqQuestionnaireScreen> {
  final PageController _pageController = PageController();
  final TextEditingController _notesController = TextEditingController();
  final Map<String, NpiqDomain> _domains = {};

  int _currentPage = 0;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    // Initialize all domains
    for (final key in NpiqDomains.allDomainKeys) {
      _domains[key] = NpiqDomain(
        name: key,
        isPresent: false,
        severity: 0,
        distress: 0,
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _updateDomain(String domainKey, {bool? isPresent, int? severity, int? distress}) {
    setState(() {
      final current = _domains[domainKey]!;
      _domains[domainKey] = current.copyWith(
        isPresent: isPresent ?? current.isPresent,
        severity: severity ?? current.severity,
        distress: distress ?? current.distress,
      );
    });
  }

  int _calculateSeverityTotal() {
    return _domains.values
        .where((d) => d.isPresent)
        .fold(0, (sum, d) => sum + d.severity);
  }

  int _calculateDistressTotal() {
    return _domains.values.fold(0, (sum, d) => sum + d.distress);
  }

  void _nextPage() {
    if (_currentPage < NpiqDomains.allDomainKeys.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _submitAssessment() async {
    setState(() {
      _isSubmitting = true;
    });

    try {
      final authState = ref.read(authStateStreamProvider).value;
      final userProfile = ref.read(currentUserProfileProvider).value;

      if (authState == null || userProfile == null) {
        throw Exception('User not authenticated');
      }

      final assessment = NpiqAssessment(
        userId: authState.uid,
        groupId: userProfile.groupId ?? '',
        assessmentDate: DateTime.now(),
        domains: _domains.values.toList(),
        severityTotal: _calculateSeverityTotal(),
        distressTotal: _calculateDistressTotal(),
        completedAt: DateTime.now(),
        recordedBy: authState.uid,
        notes: _notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim(),
      );

      await ref.read(npiqSaverProvider.notifier).save(assessment);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Assessment saved successfully'),
            backgroundColor: Colors.green,
          ),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving assessment: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final domainKeys = NpiqDomains.allDomainKeys;
    final isComplete = _currentPage == domainKeys.length - 1;
    final severityTotal = _calculateSeverityTotal();
    final distressTotal = _calculateDistressTotal();

    return Scaffold(
      appBar: AppBar(
        title: const Text('NPI-Q Assessment'),
        actions: [
          if (isComplete)
            IconButton(
              icon: const Icon(Icons.check),
              onPressed: _isSubmitting ? null : _submitAssessment,
            ),
        ],
      ),
      body: Column(
        children: [
          // Progress indicator
          LinearProgressIndicator(
            value: (_currentPage + 1) / domainKeys.length,
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF5BA3E8)),
          ),

          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: const Color(0xFF5BA3E8).withValues(alpha: 0.1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Neuropsychiatric Assessment',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Domain ${_currentPage + 1} of ${domainKeys.length}',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),

          // Domains PageView
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (page) {
                setState(() {
                  _currentPage = page;
                });
              },
              itemCount: domainKeys.length,
              itemBuilder: (context, index) {
                final domainKey = domainKeys[index];
                final domain = _domains[domainKey]!;
                final displayName = NpiqDomains.getDisplayName(domainKey);
                final description = NpiqDomains.getDescription(domainKey);

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),

                      // Domain name
                      Text(
                        displayName,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Description
                      Text(
                        description,
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey[700],
                          height: 1.4,
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Presence question
                      const Text(
                        'Is this symptom present?',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Row(
                        children: [
                          Expanded(
                            child: _PresenceButton(
                              label: 'No',
                              isSelected: !domain.isPresent,
                              onTap: () => _updateDomain(
                                domainKey,
                                isPresent: false,
                                severity: 0,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _PresenceButton(
                              label: 'Yes',
                              isSelected: domain.isPresent,
                              onTap: () => _updateDomain(
                                domainKey,
                                isPresent: true,
                                severity: domain.severity == 0 ? 1 : domain.severity,
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Severity rating (if present)
                      if (domain.isPresent) ...[
                        const SizedBox(height: 32),
                        const Text(
                          'Severity',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'How severe is this symptom?',
                          style: TextStyle(fontSize: 14),
                        ),
                        const SizedBox(height: 12),
                        _SeveritySelector(
                          selectedSeverity: domain.severity,
                          onSelect: (severity) =>
                              _updateDomain(domainKey, severity: severity),
                        ),
                      ],

                      // Distress rating (always shown)
                      const SizedBox(height: 32),
                      const Text(
                        'Caregiver Distress',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'How distressing is this for the caregiver?',
                        style: TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 12),
                      _DistressSelector(
                        selectedDistress: domain.distress,
                        onSelect: (distress) =>
                            _updateDomain(domainKey, distress: distress),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Notes section (last page)
          if (isComplete)
            Container(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _notesController,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                  hintText: 'Add any additional observations...',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
                maxLength: 500,
              ),
            ),

          // Bottom navigation
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                // Back button
                if (_currentPage > 0)
                  TextButton.icon(
                    onPressed: () {
                      _pageController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Back'),
                  )
                else
                  const SizedBox.shrink(),

                const Spacer(),

                // Score preview
                if (isComplete) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orange.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.orange),
                    ),
                    child: Text(
                      'Severity: $severityTotal/36',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.blue),
                    ),
                    child: Text(
                      'Distress: $distressTotal/60',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                ],

                // Next/Submit button
                if (!isComplete)
                  ElevatedButton.icon(
                    onPressed: _nextPage,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Next'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5BA3E8),
                      foregroundColor: Colors.white,
                    ),
                  )
                else
                  ElevatedButton.icon(
                    onPressed: _isSubmitting ? null : _submitAssessment,
                    icon: _isSubmitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : const Icon(Icons.check),
                    label: Text(_isSubmitting ? 'Saving...' : 'Submit'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Presence button widget
class _PresenceButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _PresenceButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF5BA3E8).withValues(alpha: 0.1)
              : Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? const Color(0xFF5BA3E8) : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected ? const Color(0xFF5BA3E8) : Colors.grey[700],
            ),
          ),
        ),
      ),
    );
  }
}

/// Severity selector widget
class _SeveritySelector extends StatelessWidget {
  final int selectedSeverity;
  final Function(int) onSelect;

  const _SeveritySelector({
    required this.selectedSeverity,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _SeverityOption(
          severity: 1,
          label: 'Mild',
          description: 'Noticeable but not a significant problem',
          isSelected: selectedSeverity == 1,
          onTap: () => onSelect(1),
        ),
        const SizedBox(height: 8),
        _SeverityOption(
          severity: 2,
          label: 'Moderate',
          description: 'Significant problem but manageable',
          isSelected: selectedSeverity == 2,
          onTap: () => onSelect(2),
        ),
        const SizedBox(height: 8),
        _SeverityOption(
          severity: 3,
          label: 'Severe',
          description: 'Very significant, difficult to manage',
          isSelected: selectedSeverity == 3,
          onTap: () => onSelect(3),
        ),
      ],
    );
  }
}

/// Severity option widget
class _SeverityOption extends StatelessWidget {
  final int severity;
  final String label;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  const _SeverityOption({
    required this.severity,
    required this.label,
    required this.description,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = _getColor();

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: 0.1) : Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? color : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 8,
              height: 40,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                      color: isSelected ? color : Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: color, size: 20),
          ],
        ),
      ),
    );
  }

  Color _getColor() {
    switch (severity) {
      case 1:
        return const Color(0xFFFFC107); // Amber
      case 2:
        return const Color(0xFFFF9800); // Orange
      case 3:
        return const Color(0xFFF44336); // Red
      default:
        return Colors.grey;
    }
  }
}

/// Distress selector widget
class _DistressSelector extends StatelessWidget {
  final int selectedDistress;
  final Function(int) onSelect;

  const _DistressSelector({
    required this.selectedDistress,
    required this.onSelect,
  });

  static const labels = [
    'Not distressing',
    'Minimal',
    'Mild',
    'Moderate',
    'Severe',
    'Very severe',
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: List.generate(6, (index) {
        final isSelected = selectedDistress == index;
        return InkWell(
          onTap: () => onSelect(index),
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFF5BA3E8).withValues(alpha: 0.2)
                  : Colors.grey[100],
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? const Color(0xFF5BA3E8) : Colors.grey[300]!,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Text(
              '${labels[index]} ($index)',
              style: TextStyle(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color:
                    isSelected ? const Color(0xFF5BA3E8) : Colors.grey[700],
              ),
            ),
          ),
        );
      }),
    );
  }
}
