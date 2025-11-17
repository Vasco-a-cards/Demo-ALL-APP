// lib/features/health/presentation/screens/adl_questionnaire_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:app/features/health/domain/entities/adl_assessment.dart';
import 'package:app/features/health/presentation/providers/health_providers.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';

/// ADL/IADL (Activities of Daily Living) Questionnaire Screen
///
/// Evaluates patient's ability to perform daily activities independently
class AdlQuestionnaireScreen extends ConsumerStatefulWidget {
  final AdlType assessmentType;

  const AdlQuestionnaireScreen({
    super.key,
    required this.assessmentType,
  });

  @override
  ConsumerState<AdlQuestionnaireScreen> createState() =>
      _AdlQuestionnaireScreenState();
}

class _AdlQuestionnaireScreenState
    extends ConsumerState<AdlQuestionnaireScreen> {
  final PageController _pageController = PageController();
  final Map<String, FunctionalScore> _responses = {};
  final TextEditingController _notesController = TextEditingController();
  int _currentPage = 0;
  bool _isSubmitting = false;

  Map<String, String> get _activities {
    return widget.assessmentType == AdlType.adl
        ? AdlActivities.activities
        : IadlActivities.activities;
  }

  Map<String, AdlActivityDescription> get _descriptions {
    return widget.assessmentType == AdlType.adl
        ? AdlActivities.descriptions
        : IadlActivities.descriptions;
  }

  @override
  void dispose() {
    _pageController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _selectScore(String activityId, FunctionalScore score) {
    setState(() {
      _responses[activityId] = score;
    });

    // Auto-advance after 600ms
    if (_currentPage < _activities.length - 1) {
      Future.delayed(const Duration(milliseconds: 600), () {
        if (mounted) {
          _pageController.nextPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      });
    }
  }

  int _calculateTotalScore() {
    return _responses.values.fold(0, (sum, score) => sum + score.numericValue);
  }

  int get _maxScore => _activities.length * 2; // 2 points per activity (independent)

  Future<void> _submitAssessment() async {
    if (_responses.length < _activities.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete all activities before submitting'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      final authState = ref.read(authStateStreamProvider).value;
      final userProfile = ref.read(currentUserProfileProvider).value;

      if (authState == null || userProfile == null) {
        throw Exception('User not authenticated');
      }

      final assessment = AdlAssessment(
        userId: authState.uid,
        groupId: userProfile.groupId ?? '',
        assessmentDate: DateTime.now(),
        type: widget.assessmentType,
        responses: _responses,
        totalScore: _calculateTotalScore(),
        maxScore: _maxScore,
        completedAt: DateTime.now(),
        recordedBy: authState.uid,
        notes: _notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim(),
      );

      await ref.read(adlSaverProvider.notifier).save(assessment);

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
    final totalScore = _calculateTotalScore();
    final isComplete = _responses.length == _activities.length;
    final activityKeys = _activities.keys.toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.assessmentType.label),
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
            value: (_currentPage + 1) / _activities.length,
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
                Text(
                  widget.assessmentType.shortLabel,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Activity ${_currentPage + 1} of ${_activities.length}',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),

          // Activities PageView
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (page) {
                setState(() {
                  _currentPage = page;
                });
              },
              itemCount: _activities.length,
              itemBuilder: (context, index) {
                final activityId = activityKeys[index];
                final activityName = _activities[activityId]!;
                final description = _descriptions[activityId];
                final currentScore = _responses[activityId];

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),

                      // Activity name
                      Text(
                        activityName,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Score options
                      _ScoreOption(
                        score: FunctionalScore.independent,
                        label: FunctionalScore.independent.label,
                        description: description?.independent ??
                            'Can perform this activity independently',
                        isSelected: currentScore == FunctionalScore.independent,
                        onTap: () => _selectScore(activityId, FunctionalScore.independent),
                      ),

                      const SizedBox(height: 12),

                      _ScoreOption(
                        score: FunctionalScore.needsAssistance,
                        label: FunctionalScore.needsAssistance.label,
                        description: description?.assistance ??
                            'Needs some assistance with this activity',
                        isSelected:
                            currentScore == FunctionalScore.needsAssistance,
                        onTap: () =>
                            _selectScore(activityId, FunctionalScore.needsAssistance),
                      ),

                      const SizedBox(height: 12),

                      _ScoreOption(
                        score: FunctionalScore.dependent,
                        label: FunctionalScore.dependent.label,
                        description:
                            'Cannot perform this activity, completely dependent',
                        isSelected: currentScore == FunctionalScore.dependent,
                        onTap: () => _selectScore(activityId, FunctionalScore.dependent),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Notes section (last page)
          if (_currentPage == _activities.length - 1 && isComplete)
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
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _getScoreColor(totalScore).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: _getScoreColor(totalScore),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      'Score: $totalScore/$_maxScore',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: _getScoreColor(totalScore),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                ],

                // Next/Submit button
                if (!isComplete &&
                    _responses.containsKey(activityKeys[_currentPage]))
                  ElevatedButton.icon(
                    onPressed: () {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Next'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5BA3E8),
                      foregroundColor: Colors.white,
                    ),
                  )
                else if (isComplete)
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

  Color _getScoreColor(int score) {
    final percentage = (score / _maxScore) * 100;
    if (percentage >= 80) return Colors.green;
    if (percentage >= 50) return Colors.orange;
    return Colors.red;
  }
}

/// Custom score option widget
class _ScoreOption extends StatelessWidget {
  final FunctionalScore score;
  final String label;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  const _ScoreOption({
    required this.score,
    required this.label,
    required this.description,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = Color(score.colorValue);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: 0.1) : Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  _getIcon(),
                  color: isSelected ? color : Colors.grey[600],
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                      color: isSelected ? color : Colors.grey[800],
                    ),
                  ),
                ),
                if (isSelected)
                  Icon(
                    Icons.check_circle,
                    color: color,
                    size: 24,
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: TextStyle(
                fontSize: 13,
                color: isSelected ? Colors.grey[800] : Colors.grey[600],
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIcon() {
    switch (score) {
      case FunctionalScore.independent:
        return Icons.check_circle_outline;
      case FunctionalScore.needsAssistance:
        return Icons.help_outline;
      case FunctionalScore.dependent:
        return Icons.priority_high;
    }
  }
}
