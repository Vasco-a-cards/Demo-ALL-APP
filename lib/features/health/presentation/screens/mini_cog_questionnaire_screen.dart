// lib/features/health/presentation/screens/mini_cog_questionnaire_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'dart:math';
import 'package:app/features/health/domain/entities/mini_cog_assessment.dart';
import 'package:app/features/health/presentation/providers/health_providers.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';

/// Mini-Cog Cognitive Assessment Screen
///
/// A brief cognitive screening tool combining word recall with clock drawing
class MiniCogQuestionnaireScreen extends ConsumerStatefulWidget {
  const MiniCogQuestionnaireScreen({super.key});

  @override
  ConsumerState<MiniCogQuestionnaireScreen> createState() =>
      _MiniCogQuestionnaireScreenState();
}

class _MiniCogQuestionnaireScreenState
    extends ConsumerState<MiniCogQuestionnaireScreen> {
  final PageController _pageController = PageController();
  final TextEditingController _notesController = TextEditingController();

  int _currentPage = 0;
  String _selectedWords = '';
  int _recallScore = 0;
  int? _clockScore;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    // Randomly select a word set
    final random = Random();
    _selectedWords =
        MiniCogInstructions.sampleWords[random.nextInt(MiniCogInstructions.sampleWords.length)];
  }

  @override
  void dispose() {
    _pageController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _setRecallScore(int score) {
    setState(() {
      _recallScore = score;
    });
  }

  void _setClockScore(int score) {
    setState(() {
      _clockScore = score;
    });
  }

  int _calculateTotalScore() {
    return _recallScore + (_clockScore ?? 0);
  }

  void _nextPage() {
    if (_currentPage < 2) {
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

      final assessment = MiniCogAssessment(
        userId: authState.uid,
        groupId: userProfile.groupId ?? '',
        assessmentDate: DateTime.now(),
        recallScore: _recallScore,
        clockScore: _clockScore,
        totalScore: _calculateTotalScore(),
        completedAt: DateTime.now(),
        recordedBy: authState.uid,
        notes: _notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim(),
      );

      await ref.read(miniCogSaverProvider.notifier).save(assessment);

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
    final isComplete = _clockScore != null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini-Cog Assessment'),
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
            value: (_currentPage + 1) / 3,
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
                  'Cognitive Screening',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Step ${_currentPage + 1} of 3',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),

          // Pages
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (page) {
                setState(() {
                  _currentPage = page;
                });
              },
              children: [
                _buildWordPresentationPage(),
                _buildClockDrawingPage(),
                _buildWordRecallPage(),
              ],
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
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getScoreIcon(totalScore),
                          color: _getScoreColor(totalScore),
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Score: $totalScore/5',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _getScoreColor(totalScore),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                ],

                // Next/Submit button
                if (!isComplete && _canProceed())
                  ElevatedButton.icon(
                    onPressed: _nextPage,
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

  bool _canProceed() {
    if (_currentPage == 0) return true; // Can always proceed from instructions
    if (_currentPage == 1) return true; // Can always proceed from clock drawing
    return false;
  }

  Widget _buildWordPresentationPage() {
    final words = _selectedWords.split(', ');

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          const Icon(
            Icons.psychology,
            size: 64,
            color: Color(0xFF5BA3E8),
          ),
          const SizedBox(height: 24),
          const Text(
            'Step 1: Word Recall Setup',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Instructions:',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '1. Say to the patient: "I am going to say three words. Please listen carefully and repeat them after me."\n\n'
            '2. Read the three words below clearly\n\n'
            '3. Ask the patient to repeat them immediately\n\n'
            '4. Say: "Remember these words. I will ask you to repeat them again in a few minutes."',
            style: TextStyle(fontSize: 15, height: 1.5),
          ),
          const SizedBox(height: 32),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF5BA3E8).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFF5BA3E8),
                width: 2,
              ),
            ),
            child: Column(
              children: [
                const Text(
                  'The Three Words:',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                ...words.map((word) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        word,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF5BA3E8),
                        ),
                      ),
                    )),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.amber),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_outline, color: Colors.amber),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Proceed to clock drawing test after patient repeats the words',
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClockDrawingPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          const Icon(
            Icons.access_time,
            size: 64,
            color: Color(0xFF5BA3E8),
          ),
          const SizedBox(height: 24),
          const Text(
            'Step 2: Clock Drawing Test',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Instructions:',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '1. Give the patient blank paper and a pen\n\n'
            '2. Say: "Draw a clock. Put in all the numbers and set the time to 10 past 11."\n\n'
            '3. Do not give additional instructions or hints\n\n'
            '4. Observe and score the drawing',
            style: TextStyle(fontSize: 15, height: 1.5),
          ),
          const SizedBox(height: 32),
          const Text(
            'Score the Clock Drawing:',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          _ClockScoreOption(
            score: 2,
            label: 'Normal (2 points)',
            description:
                'All numbers 1-12 present in correct positions, hands pointing to 11 and 2',
            isSelected: _clockScore == 2,
            onTap: () => _setClockScore(2),
          ),
          const SizedBox(height: 12),
          _ClockScoreOption(
            score: 0,
            label: 'Abnormal (0 points)',
            description: 'Any errors in number placement, hand position, or time',
            isSelected: _clockScore == 0,
            onTap: () => _setClockScore(0),
          ),
        ],
      ),
    );
  }

  Widget _buildWordRecallPage() {
    final words = _selectedWords.split(', ');

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          const Icon(
            Icons.memory,
            size: 64,
            color: Color(0xFF5BA3E8),
          ),
          const SizedBox(height: 24),
          const Text(
            'Step 3: Word Recall',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Ask the patient:',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF5BA3E8).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              '"What were the three words I asked you to remember?"',
              style: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'The words were:',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          ...words.map((word) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  '• $word',
                  style: const TextStyle(fontSize: 15),
                ),
              )),
          const SizedBox(height: 32),
          const Text(
            'How many words did the patient recall?',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _RecallScoreButton(
                score: 0,
                isSelected: _recallScore == 0,
                onTap: () => _setRecallScore(0),
              ),
              _RecallScoreButton(
                score: 1,
                isSelected: _recallScore == 1,
                onTap: () => _setRecallScore(1),
              ),
              _RecallScoreButton(
                score: 2,
                isSelected: _recallScore == 2,
                onTap: () => _setRecallScore(2),
              ),
              _RecallScoreButton(
                score: 3,
                isSelected: _recallScore == 3,
                onTap: () => _setRecallScore(3),
              ),
            ],
          ),
          const SizedBox(height: 32),
          if (_clockScore != null) ...[
            const Text(
              'Optional Notes:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _notesController,
              decoration: const InputDecoration(
                hintText: 'Add any observations...',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
              maxLength: 500,
            ),
          ],
        ],
      ),
    );
  }

  Color _getScoreColor(int score) {
    if (score >= 3) return Colors.green;
    if (score >= 1) return Colors.orange;
    return Colors.red;
  }

  IconData _getScoreIcon(int score) {
    if (score >= 3) return Icons.sentiment_satisfied;
    if (score >= 1) return Icons.sentiment_neutral;
    return Icons.sentiment_dissatisfied;
  }
}

/// Clock score option widget
class _ClockScoreOption extends StatelessWidget {
  final int score;
  final String label;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  const _ClockScoreOption({
    required this.score,
    required this.label,
    required this.description,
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
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF5BA3E8).withValues(alpha: 0.1)
              : Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFF5BA3E8) : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                      color: isSelected
                          ? const Color(0xFF5BA3E8)
                          : Colors.grey[800],
                    ),
                  ),
                ),
                if (isSelected)
                  const Icon(
                    Icons.check_circle,
                    color: Color(0xFF5BA3E8),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[700],
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Recall score button widget
class _RecallScoreButton extends StatelessWidget {
  final int score;
  final bool isSelected;
  final VoidCallback onTap;

  const _RecallScoreButton({
    required this.score,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF5BA3E8)
              : Colors.grey[200],
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? const Color(0xFF5BA3E8) : Colors.grey[400]!,
            width: isSelected ? 3 : 1,
          ),
        ),
        child: Center(
          child: Text(
            '$score',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : Colors.grey[700],
            ),
          ),
        ),
      ),
    );
  }
}
