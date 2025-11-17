// lib/features/home/presentation/screens/daily_mood_sleep_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:app/features/home/data/models/daily_mood_model.dart';
import 'package:app/features/home/presentation/providers/home_providers.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';

class DailyMoodSleepScreen extends ConsumerStatefulWidget {
  final PatientMood? initialMood;

  const DailyMoodSleepScreen({
    super.key,
    this.initialMood,
  });

  @override
  ConsumerState<DailyMoodSleepScreen> createState() =>
      _DailyMoodSleepScreenState();
}

class _DailyMoodSleepScreenState extends ConsumerState<DailyMoodSleepScreen> {
  // Mood
  PatientMood? _selectedMood;

  // Sleep quality
  SleepQuality _sleepQuality = SleepQuality.fair;

  // Time fields
  TimeOfDay? _bedtime;
  TimeOfDay? _waketime;

  // Optional fields
  final TextEditingController _sleepHoursController = TextEditingController();
  final TextEditingController _awakeningsController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  bool _isLoading = false;
  bool _showSleepSection = false;

  @override
  void initState() {
    super.initState();
    _selectedMood = widget.initialMood;
    _loadExistingData();
  }

  Future<void> _loadExistingData() async {
    try {
      final userProfile = await ref.read(currentUserProfileProvider.future);
      if (userProfile == null) return;

      final datasource = ref.read(moodDatasourceProvider);
      final today = DateTime.now();
      final existing = await datasource.getMoodForDate(userProfile.uid, today);

      if (existing != null && mounted) {
        setState(() {
          _selectedMood = existing.mood;
          if (existing.hasSleepData) {
            _showSleepSection = true;
            if (existing.sleepQuality != null) {
              _sleepQuality = existing.sleepQuality!;
            }
            if (existing.bedtime != null) {
              final parts = existing.bedtime!.split(':');
              _bedtime = TimeOfDay(
                hour: int.parse(parts[0]),
                minute: int.parse(parts[1]),
              );
            }
            if (existing.waketime != null) {
              final parts = existing.waketime!.split(':');
              _waketime = TimeOfDay(
                hour: int.parse(parts[0]),
                minute: int.parse(parts[1]),
              );
            }
            if (existing.sleepHours != null) {
              _sleepHoursController.text = existing.sleepHours.toString();
            }
            if (existing.awakenings != null) {
              _awakeningsController.text = existing.awakenings.toString();
            }
          }
          if (existing.notes != null) {
            _notesController.text = existing.notes!;
          }
        });
      }
    } catch (e) {
      print('Error loading existing data: $e');
    }
  }

  @override
  void dispose() {
    _sleepHoursController.dispose();
    _awakeningsController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_selectedMood == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a mood'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await ref.read(moodSaverProvider.notifier).saveMood(
            mood: _selectedMood!,
            notes: _notesController.text.trim().isEmpty
                ? null
                : _notesController.text.trim(),
            bedtime: _showSleepSection && _bedtime != null
                ? '${_bedtime!.hour.toString().padLeft(2, '0')}:${_bedtime!.minute.toString().padLeft(2, '0')}'
                : null,
            waketime: _showSleepSection && _waketime != null
                ? '${_waketime!.hour.toString().padLeft(2, '0')}:${_waketime!.minute.toString().padLeft(2, '0')}'
                : null,
            sleepHours: _showSleepSection &&
                    _sleepHoursController.text.isNotEmpty
                ? double.tryParse(_sleepHoursController.text)
                : null,
            awakenings: _showSleepSection &&
                    _awakeningsController.text.isNotEmpty
                ? int.tryParse(_awakeningsController.text)
                : null,
            sleepQuality: _showSleepSection ? _sleepQuality : null,
          );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Mood & Sleep saved successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Daily Mood & Sleep'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Mood Section
            _buildSectionCard(
              title: 'How is the patient\'s mood today?',
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      for (final mood in PatientMood.values)
                        _MoodButton(
                          emoji: mood.emoji,
                          mood: mood,
                          isSelected: _selectedMood == mood,
                          onTap: () => setState(() => _selectedMood = mood),
                        ),
                    ],
                  ),
                  if (_selectedMood != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _selectedMood!.label,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF5BA3E8),
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Add Sleep Data Toggle
            if (!_showSleepSection)
              OutlinedButton.icon(
                onPressed: () => setState(() => _showSleepSection = true),
                icon: const Icon(Icons.bedtime),
                label: const Text('Add Sleep Data'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: Color(0xFF5BA3E8)),
                  foregroundColor: const Color(0xFF5BA3E8),
                ),
              ),

            // Sleep Section
            if (_showSleepSection) ...[
              _buildSectionCard(
                title: 'How was the patient\'s sleep last night?',
                trailing: IconButton(
                  icon: const Icon(Icons.close, size: 20),
                  onPressed: () => setState(() => _showSleepSection = false),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),

                    // Sleep Quality
                    const Text(
                      'Sleep Quality',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        for (final quality in SleepQuality.values)
                          _SleepQualityButton(
                            emoji: quality.emoji,
                            quality: quality,
                            isSelected: _sleepQuality == quality,
                            onTap: () => setState(() => _sleepQuality = quality),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Center(
                      child: Text(
                        _sleepQuality.label,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Time pickers
                    Row(
                      children: [
                        Expanded(
                          child: _buildTimeField(
                            label: 'Bedtime',
                            time: _bedtime,
                            onTap: () => _selectTime(true),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildTimeField(
                            label: 'Wake time',
                            time: _waketime,
                            onTap: () => _selectTime(false),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Optional numeric fields
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _sleepHoursController,
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: true),
                            decoration: const InputDecoration(
                              labelText: 'Sleep Hours',
                              hintText: '7.5',
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 14,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _awakeningsController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Awakenings',
                              hintText: '0',
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 14,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Notes Section
            _buildSectionCard(
              title: 'Notes (optional)',
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  TextField(
                    controller: _notesController,
                    maxLength: 200,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'Any additional observations...',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.all(12),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Submit Button
            ElevatedButton(
              onPressed: _isLoading ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5BA3E8),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Text(
                      'Save Entry',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required Widget child,
    Widget? trailing,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1F2937),
                ),
              ),
              if (trailing != null) trailing,
            ],
          ),
          child,
        ],
      ),
    );
  }

  Widget _buildTimeField({
    required String label,
    required TimeOfDay? time,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 14,
          ),
          suffixIcon: const Icon(Icons.access_time, size: 20),
        ),
        child: Text(
          time != null ? time.format(context) : '--:--',
          style: TextStyle(
            fontSize: 16,
            color: time != null ? Colors.black87 : Colors.grey,
          ),
        ),
      ),
    );
  }

  Future<void> _selectTime(bool isBedtime) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: (isBedtime ? _bedtime : _waketime) ?? TimeOfDay.now(),
    );
    if (picked != null && mounted) {
      setState(() {
        if (isBedtime) {
          _bedtime = picked;
        } else {
          _waketime = picked;
        }
      });
    }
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
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF5BA3E8).withOpacity(0.1)
              : Colors.transparent,
          shape: BoxShape.circle,
          border: Border.all(
            color:
                isSelected ? const Color(0xFF5BA3E8) : Colors.transparent,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            emoji,
            style: TextStyle(
              fontSize: isSelected ? 32 : 28,
            ),
          ),
        ),
      ),
    );
  }
}

class _SleepQualityButton extends StatelessWidget {
  final String emoji;
  final SleepQuality quality;
  final bool isSelected;
  final VoidCallback onTap;

  const _SleepQualityButton({
    required this.emoji,
    required this.quality,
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
            color:
                isSelected ? const Color(0xFF5BA3E8) : Colors.transparent,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            emoji,
            style: TextStyle(
              fontSize: isSelected ? 28 : 24,
            ),
          ),
        ),
      ),
    );
  }
}
