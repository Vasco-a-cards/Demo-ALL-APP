// lib/features/home/presentation/widgets/day_events_dialog.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app/features/calendar/domain/entities/displayable_event.dart';
import 'package:app/features/calendar/presentation/widgets/medication_card.dart';
import 'package:app/features/home/presentation/widgets/daily_stats_card.dart';
import 'package:app/features/home/presentation/providers/home_providers.dart';
import 'package:intl/intl.dart';

class DayEventsDialog extends ConsumerWidget {
  final StatsType type;

  const DayEventsDialog({
    super.key,
    required this.type,
  });

  static Future<void> show(BuildContext context, StatsType type) {
    return showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (context) => DayEventsDialog(type: type),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isMedication = type == StatsType.medications;
    final title = isMedication ? 'Today\'s Medications' : 'Today\'s Tasks';
    final color = isMedication ? const Color(0xFF5BA3E8) : const Color(0xFFEC4899);

    final eventsAsync = isMedication
        ? ref.watch(todayMedicationsProvider)
        : ref.watch(todayTasksProvider);

    return Dialog.fullscreen(
      backgroundColor: const Color(0xFFF5F7FA),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FA),
        appBar: AppBar(
          title: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.of(context).pop(),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: color,
              child: Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    color: Colors.white.withOpacity(0.9),
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    DateFormat('EEEE, MMMM d, yyyy').format(DateTime.now()),
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        body: eventsAsync.when(
          data: (events) {
            if (events.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isMedication ? Icons.medication : Icons.event,
                      size: 80,
                      color: Colors.grey[300],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      isMedication
                          ? 'No medications scheduled for today'
                          : 'No tasks scheduled for today',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 16),
              itemCount: events.length,
              itemBuilder: (context, index) {
                final event = events[index];
                return MedicationCard(event: event);
              },
            );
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
                  'Error loading events',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.red[700],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  error.toString(),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
