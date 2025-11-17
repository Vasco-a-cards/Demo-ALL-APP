// lib/features/health/presentation/screens/gds5_questionnaire_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:app/features/health/domain/entities/gds5_assessment.dart';
import 'package:app/features/health/presentation/providers/health_providers.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';

/// GDS-5 (Geriatric Depression Scale - 5 questions) Questionnaire Screen
///
/// Presents 5 yes/no questions to screen for depression in older adults
class Gds5QuestionnaireScreen extends ConsumerStatefulWidget {
  const Gds5QuestionnaireScreen({super.key});

  @override
  ConsumerState<Gds5QuestionnaireScreen> createState() =>
      _Gds5QuestionnaireScreenState();
}

class _Gds5QuestionnaireScreenState
    extends ConsumerState<Gds5QuestionnaireScreen> {
  final PageController _pageController = PageController();
  final Map<String, bool> _answers = {};
  int _currentPage = 0;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _answerQuestion(int index, bool answer) {
    setState(() {
      _answers[index.toString()] = answer;
    });

    // Auto-advance to next question after 500ms
    if (_currentPage < Gds5Questions.questions.length - 1) {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          _pageController.nextPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      });
    }
  }

  int _calculateScore() {
    int score = 0;
    for (var i = 0; i < Gds5Questions.questions.length; i++) {
      final answer = _answers[i.toString()];
      if (answer == null) continue;

      // Questions where "yes" indicates depression: 1, 2, 4
      // Questions where "no" indicates depression: 0, 3
      final concerningAnswer = Gds5Questions.concerningAnswers[i];
      if (answer == concerningAnswer) {
        score++;
      }
    }
    return score;
  }

  Future<void> _submitAssessment() async {
    if (_answers.length < Gds5Questions.questions.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please answer all questions before submitting'),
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

      final assessment = Gds5Assessment(
        userId: authState.uid,
        groupId: userProfile.groupId ?? '',
        assessmentDate: DateTime.now(),
        answers: _answers,
        totalScore: _calculateScore(),
        completedAt: DateTime.now(),
        recordedBy: authState.uid,
      );

      await ref.read(gds5SaverProvider.notifier).save(assessment);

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
    final score = _calculateScore();
    final isComplete = _answers.length == Gds5Questions.questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('GDS-5 Depression Screening'),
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
            value: (_currentPage + 1) / Gds5Questions.questions.length,
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF5BA3E8)),
          ),

          // Instructions banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: const Color(0xFF5BA3E8).withOpacity(0.1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Depression Screening',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Question ${_currentPage + 1} of ${Gds5Questions.questions.length}',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),

          // Questions PageView
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (page) {
                setState(() {
                  _currentPage = page;
                });
              },
              itemCount: Gds5Questions.questions.length,
              itemBuilder: (context, index) {
                final question = Gds5Questions.questions[index];
                final currentAnswer = _answers[index.toString()];

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 24),

                      // Question text
                      Text(
                        question,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          height: 1.4,
                        ),
                      ),

                      const SizedBox(height: 48),

                      // Answer buttons
                      _AnswerButton(
                        label: 'Yes',
                        icon: Icons.check_circle_outline,
                        isSelected: currentAnswer == true,
                        onTap: () => _answerQuestion(index, true),
                      ),

                      const SizedBox(height: 16),

                      _AnswerButton(
                        label: 'No',
                        icon: Icons.cancel_outlined,
                        isSelected: currentAnswer == false,
                        onTap: () => _answerQuestion(index, false),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Bottom navigation
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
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

                // Score preview (only when complete)
                if (isComplete) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _getScoreColor(score).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: _getScoreColor(score),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getScoreIcon(score),
                          color: _getScoreColor(score),
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Score: $score/5',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _getScoreColor(score),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                ],

                // Next/Submit button
                if (!isComplete && _answers.containsKey(_currentPage.toString()))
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
    if (score <= 1) return Colors.green;
    if (score <= 2) return Colors.orange;
    return Colors.red;
  }

  IconData _getScoreIcon(int score) {
    if (score <= 1) return Icons.sentiment_satisfied;
    if (score <= 2) return Icons.sentiment_neutral;
    return Icons.sentiment_dissatisfied;
  }
}

/// Custom answer button widget
class _AnswerButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _AnswerButton({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF5BA3E8).withOpacity(0.1)
              : Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFF5BA3E8) : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFF5BA3E8) : Colors.grey[600],
              size: 28,
            ),
            const SizedBox(width: 16),
            Text(
              label,
              style: TextStyle(
                fontSize: 18,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? const Color(0xFF5BA3E8) : Colors.grey[800],
              ),
            ),
            const Spacer(),
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: Color(0xFF5BA3E8),
              ),
          ],
        ),
      ),
    );
  }
}
