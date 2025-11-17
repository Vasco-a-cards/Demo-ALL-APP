// lib/features/calendar/presentation/widgets/medication_card.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/domain/entities/displayable_event.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'package:app/features/calendar/data/providers/repository_providers.dart';
import 'package:app/features/calendar/presentation/widgets/medication_occurrence_bottom_sheet.dart';
import 'package:app/features/calendar/presentation/widgets/event_occurrence_bottom_sheet.dart';
import 'package:app/features/calendar/presentation/widgets/routine_occurrence_bottom_sheet.dart';

class MedicationCard extends ConsumerWidget {
  final DisplayableEvent event;

  const MedicationCard({
    super.key,
    required this.event,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Check if cancelled
    bool isCancelled = false;
    if (event is MedicationDisplayableEvent) {
      final medEvent = event as MedicationDisplayableEvent;
      isCancelled = medEvent.medication.status == OccurrenceStatus.cancelled;
    } else if (event is EventDisplayableEvent) {
      final eventEvent = event as EventDisplayableEvent;
      isCancelled = eventEvent.event.status == OccurrenceStatus.cancelled;
    } else if (event is RoutineDisplayableEvent) {
      final routineEvent = event as RoutineDisplayableEvent;
      isCancelled = routineEvent.routine.status == OccurrenceStatus.cancelled;
    }

    return GestureDetector(
      onTap: () {
        // Show bottom sheet based on event type
        if (event is MedicationDisplayableEvent) {
          final medEvent = event as MedicationDisplayableEvent;
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => MedicationOccurrenceBottomSheet(
              occurrence: medEvent.medication,
            ),
          );
        } else if (event is EventDisplayableEvent) {
          final eventEvent = event as EventDisplayableEvent;
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => EventOccurrenceBottomSheet(
              occurrence: eventEvent.event,
            ),
          );
        } else if (event is RoutineDisplayableEvent) {
          final routineEvent = event as RoutineDisplayableEvent;
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => RoutineOccurrenceBottomSheet(
              occurrence: routineEvent.routine,
            ),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: isCancelled
              ? Border.all(color: const Color(0xFFEF4444), width: 2)
              : Border.all(color: const Color(0xFFF3F4F6), width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon
            _buildIcon(),
            const SizedBox(width: 16),

            // Content
            Expanded(
              child: _buildContent(context),
            ),

            // Checkbox
            _buildCheckbox(context, ref),
          ],
        ),
      ),
    );
  }

  Widget _buildIcon() {
    Color iconColor;
    IconData iconData;

    switch (event.type) {
      case DisplayableEventType.medication:
        iconColor = const Color(0xFF4A90E2); // Blue
        iconData = Icons.medication_liquid;
        break;
      case DisplayableEventType.event:
        iconColor = Colors.orange; // Orange for events
        iconData = Icons.event;
        break;
      case DisplayableEventType.routine:
        iconColor = Colors.green; // Green for routines
        iconData = Icons.schedule;
        break;
    }

    final iconWidget = Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: iconColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        iconData,
        color: iconColor,
        size: 28,
      ),
    );

    // Return icon without Hero animation for now
    // TODO: Debug Hero animation issue
    return iconWidget;
  }

  Widget _buildContent(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    if (event is MedicationDisplayableEvent) {
      final medEvent = event as MedicationDisplayableEvent;
      final med = medEvent.medication;

      // Get the correct time (reschedule time if exists, otherwise scheduled time)
      final displayTime = med.reschedule?.newScheduledTime ?? med.scheduledTime;
      final timeStr = DateFormat('HH:mm').format(displayTime.toDate());

      // Get the correct quantity (reschedule quantity if exists, otherwise original)
      final displayQuantity = med.reschedule?.newQuantity ?? med.quantity;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Medication name
          Text(
            event.title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 17,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 6),

          // Dosage and time
          Text(
            '${_formatQuantity(displayQuantity)} ${_getUnitLabel(med.medicationType, displayQuantity)} ~ $timeStr',
            style: const TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 15,
              fontWeight: FontWeight.w400,
            ),
          ),

          // Food timing instruction
          if (med.foodTiming != FoodTiming.anytime) ...[
            const SizedBox(height: 6),
            Text(
              _getFoodTimingLabel(med.foodTiming),
              style: const TextStyle(
                color: Color(0xFF9CA3AF),
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ],
      );
    } else if (event is EventDisplayableEvent) {
      final eventEvent = event as EventDisplayableEvent;
      final eventOcc = eventEvent.event;
      final displayTime = eventOcc.reschedule?.newScheduledTime ?? eventOcc.scheduledTime;
      final timeStr = DateFormat('HH:mm').format(displayTime.toDate());

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            event.title,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${eventOcc.location ?? 'Event'} ~ $timeStr',
            style: textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
        ],
      );
    } else if (event is RoutineDisplayableEvent) {
      final routineEvent = event as RoutineDisplayableEvent;
      final routineOcc = routineEvent.routine;
      final displayTime = routineOcc.reschedule?.newScheduledTime ?? routineOcc.scheduledTime;
      final timeStr = DateFormat('HH:mm').format(displayTime.toDate());

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            event.title,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Routine ~ $timeStr',
            style: textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
        ],
      );
    } else {
      // Fallback for unknown types
      final timeStr = DateFormat('HH:mm').format(event.startTime);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            event.title,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            timeStr,
            style: textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
        ],
      );
    }
  }

  Widget _buildCheckbox(BuildContext context, WidgetRef ref) {
    bool isCompleted = false;

    // Check if medication is taken
    if (event is MedicationDisplayableEvent) {
      final medEvent = event as MedicationDisplayableEvent;
      isCompleted = medEvent.medication.status == OccurrenceStatus.taken;
    }

    return GestureDetector(
      onTap: () => _handleCheckboxTap(context, ref),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isCompleted ? const Color(0xFF10B981) : const Color(0xFFD1D5DB),
            width: 2.5,
          ),
          color: isCompleted ? const Color(0xFF10B981) : Colors.transparent,
        ),
        child: isCompleted
            ? const Icon(
                Icons.check_rounded,
                size: 20,
                color: Colors.white,
              )
            : null,
      ),
    );
  }

  Future<void> _handleCheckboxTap(BuildContext context, WidgetRef ref) async {
    if (event is! MedicationDisplayableEvent) return;

    final medEvent = event as MedicationDisplayableEvent;
    final occurrence = medEvent.medication;

    // If already taken, do nothing (or allow undo in future)
    if (occurrence.status == OccurrenceStatus.taken) {
      return;
    }

    // Show dialog to ask when medication was taken
    final takenTime = await _showTakenTimeDialog(context);

    if (takenTime == null) return;

    try {
      // Mark as taken in repository
      final occurrenceRepo = ref.read(occurrenceRepositoryProvider);
      await occurrenceRepo.markAsTaken(
        occurrenceId: occurrence.occurrenceId,
        takenAt: Timestamp.fromDate(takenTime),
      );

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Medicação marcada como tomada'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao marcar medicação: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<DateTime?> _showTakenTimeDialog(BuildContext context) async {
    return showDialog<DateTime>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Quando tomou?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.schedule),
              title: const Text('Agora'),
              onTap: () => Navigator.of(context).pop(DateTime.now()),
            ),
            ListTile(
              leading: const Icon(Icons.edit_calendar),
              title: const Text('Outra hora...'),
              onTap: () async {
                Navigator.of(context).pop(); // Close dialog first
                final pickedTime = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                if (pickedTime != null && context.mounted) {
                  final now = DateTime.now();
                  final selectedDateTime = DateTime(
                    now.year,
                    now.month,
                    now.day,
                    pickedTime.hour,
                    pickedTime.minute,
                  );
                  Navigator.of(context).pop(selectedDateTime);
                }
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
        ],
      ),
    );
  }

  String _getFoodTimingLabel(FoodTiming timing) {
    return switch (timing) {
      FoodTiming.withFood => 'Com comida',
      FoodTiming.afterFood => 'Após refeição',
      FoodTiming.beforeFood => 'Antes de comer',
      FoodTiming.empty => 'Jejum',
      _ => '',
    };
  }

  /// Format quantity to show decimals only when needed
  /// Examples: 1.0 -> "1", 0.5 -> "0.5", 2.5 -> "2.5"
  String _formatQuantity(double quantity) {
    if (quantity == quantity.toInt()) {
      // No decimal part (1.0, 2.0, etc.)
      return quantity.toInt().toString();
    } else {
      // Has decimal part (0.5, 1.5, etc.)
      return quantity.toString();
    }
  }

  /// Get unit label based on medication type
  /// Returns singular or plural form based on quantity
  String _getUnitLabel(String medicationType, double quantity) {
    final isPlural = quantity != 1.0;

    return switch (medicationType) {
      'Pill' => isPlural ? 'pills' : 'pill',
      'Capsule' => isPlural ? 'capsules' : 'capsule',
      'Syrup' => 'ml',
      'Injection' => 'ml',
      'Drops' => isPlural ? 'drops' : 'drop',
      'Cream' => isPlural ? 'applications' : 'application',
      'Patch' => isPlural ? 'patches' : 'patch',
      _ => isPlural ? 'doses' : 'dose',
    };
  }
}
