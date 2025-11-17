// lib/features/home/presentation/widgets/mood_selector_widget.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:app/features/home/data/models/daily_mood_model.dart';
import 'package:app/features/home/presentation/providers/home_providers.dart';

class MoodSelectorWidget extends ConsumerWidget {
  const MoodSelectorWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todayMoodAsync = ref.watch(todayMoodProvider);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title with sleep indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'how is the patient\'s mood today?',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1F2937),
                ),
              ),
              todayMoodAsync.maybeWhen(
                data: (mood) {
                  if (mood?.hasSleepData ?? false) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF5BA3E8).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.bedtime,
                            size: 14,
                            color: Color(0xFF5BA3E8),
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Sleep',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF5BA3E8),
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
                orElse: () => const SizedBox.shrink(),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Mood emojis (tappable to open full form)
          GestureDetector(
            onTap: () => _openMoodSleepForm(context, todayMoodAsync.value?.mood),
            behavior: HitTestBehavior.opaque,
            child: todayMoodAsync.when(
              data: (currentMood) {
                final selectedMood = currentMood?.mood;

                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _MoodButton(
                          emoji: '🤩',
                          mood: PatientMood.veryHappy,
                          isSelected: selectedMood == PatientMood.veryHappy,
                          onTap: () => _openMoodSleepForm(context, PatientMood.veryHappy),
                        ),
                        _MoodButton(
                          emoji: '🥰',
                          mood: PatientMood.happy,
                          isSelected: selectedMood == PatientMood.happy,
                          onTap: () => _openMoodSleepForm(context, PatientMood.happy),
                        ),
                        _MoodButton(
                          emoji: '😶',
                          mood: PatientMood.neutral,
                          isSelected: selectedMood == PatientMood.neutral,
                          onTap: () => _openMoodSleepForm(context, PatientMood.neutral),
                        ),
                        _MoodButton(
                          emoji: '😟',
                          mood: PatientMood.sad,
                          isSelected: selectedMood == PatientMood.sad,
                          onTap: () => _openMoodSleepForm(context, PatientMood.sad),
                        ),
                        _MoodButton(
                          emoji: '😡',
                          mood: PatientMood.angry,
                          isSelected: selectedMood == PatientMood.angry,
                          onTap: () => _openMoodSleepForm(context, PatientMood.angry),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    // Label with tap hint
                    if (selectedMood != null)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            selectedMood.label,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.edit,
                            size: 14,
                            color: Color(0xFF9CA3AF),
                          ),
                        ],
                      )
                    else
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Tap to add mood & sleep',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF9CA3AF),
                            ),
                          ),
                          SizedBox(width: 6),
                          Icon(
                            Icons.arrow_forward,
                            size: 14,
                            color: Color(0xFF9CA3AF),
                          ),
                        ],
                      ),
                  ],
                );
              },
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: CircularProgressIndicator(),
                ),
              ),
              error: (error, stack) => Center(
                child: Text(
                  'Error loading mood',
                  style: TextStyle(color: Colors.red[700]),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openMoodSleepForm(BuildContext context, PatientMood? initialMood) {
    // Navigate to full mood & sleep form
    context.push('/mood-sleep', extra: initialMood);
  }
}

class _MoodButton extends StatelessWidget {
  final String emoji;
  final PatientMood mood;
  final bool isSelected;
  final VoidCallback onTap;

  const _MoodButton({
    required this.emoji,
    required this.mood,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF5BA3E8).withOpacity(0.1)
              : Colors.transparent,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected
                ? const Color(0xFF5BA3E8)
                : Colors.transparent,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            emoji,
            style: TextStyle(
              fontSize: isSelected ? 30 : 28,
            ),
          ),
        ),
      ),
    );
  }
}
