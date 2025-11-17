// lib/features/calendar/presentation/widgets/event_occurrence_bottom_sheet.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import 'package:app/features/calendar/data/models/event_occurrence_model.dart';
import 'package:app/features/calendar/data/models/event_model.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';
import 'package:app/features/calendar/data/providers/repository_providers.dart';
import 'package:app/features/calendar/presentation/widgets/confirmation_list_widget.dart';
import 'package:app/features/calendar/presentation/widgets/reschedule_event_occurrence_dialog.dart';
import 'package:app/core/router/app_router.dart';

class EventOccurrenceBottomSheet extends ConsumerStatefulWidget {
  final EventOccurrence occurrence;

  const EventOccurrenceBottomSheet({
    super.key,
    required this.occurrence,
  });

  @override
  ConsumerState<EventOccurrenceBottomSheet> createState() =>
      _EventOccurrenceBottomSheetState();
}

class _EventOccurrenceBottomSheetState
    extends ConsumerState<EventOccurrenceBottomSheet> {

  @override
  Widget build(BuildContext context) {
    final occurrence = widget.occurrence;
    final isCancelled = occurrence.status == OccurrenceStatus.cancelled;
    final isConfirmed = occurrence.confirmations.isNotEmpty;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: isCancelled
            ? Border.all(color: Colors.red, width: 2)
            : null,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          _buildHeader(context, occurrence, isCancelled),

          // Content
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Event Info
                  _buildEventInfo(context, occurrence),

                  const SizedBox(height: 20),

                  // Location & Description
                  if (occurrence.location != null || occurrence.description != null)
                    _buildDetailsSection(context, occurrence),

                  if (occurrence.location != null || occurrence.description != null)
                    const SizedBox(height: 20),

                  // Confirmations section
                  ConfirmationListWidget(confirmations: occurrence.confirmations),

                  const SizedBox(height: 24),

                  // Cancellation info (if cancelled)
                  if (isCancelled && occurrence.cancellation != null)
                    CancellationInfoWidget(cancellation: occurrence.cancellation!),

                  const SizedBox(height: 16),

                  // Action buttons
                  if (!isCancelled)
                    _buildActionButtons(context, occurrence, isConfirmed),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, EventOccurrence occurrence, bool isCancelled) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isCancelled
                  ? Colors.red.withOpacity(0.1)
                  : Colors.orange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.event,
              color: isCancelled ? Colors.red : Colors.orange,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),

          // Title
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  occurrence.eventTitle,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  _getCategoryLabel(occurrence.eventCategory),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                ),
              ],
            ),
          ),

          // Edit button
          if (!isCancelled)
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => _showEditOptions(context),
              tooltip: 'Editar',
            ),
        ],
      ),
    );
  }

  Widget _buildEventInfo(BuildContext context, EventOccurrence occurrence) {
    final displayTime = occurrence.reschedule?.newScheduledTime ?? occurrence.scheduledTime;
    final timeStr = occurrence.isAllDay
        ? 'All day'
        : DateFormat('HH:mm').format(displayTime.toDate());

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.access_time, color: Colors.orange, size: 20),
              const SizedBox(width: 12),
              Text(
                timeStr,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1F2937),
                ),
              ),
            ],
          ),
          if (occurrence.reschedule != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, size: 16, color: Colors.blue),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Reagendado: ${occurrence.reschedule!.reason}',
                      style: const TextStyle(fontSize: 12, color: Colors.blue),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDetailsSection(BuildContext context, EventOccurrence occurrence) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (occurrence.location != null) ...[
            Row(
              children: [
                Icon(Icons.location_on, size: 18, color: Colors.grey[600]),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    occurrence.location!,
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
            if (occurrence.description != null) const SizedBox(height: 12),
          ],
          if (occurrence.description != null) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.notes, size: 18, color: Colors.grey[600]),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    occurrence.description!,
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, EventOccurrence occurrence, bool isConfirmed) {
    return Row(
      children: [
        // Confirm button
        if (!isConfirmed)
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () => _handleConfirm(context),
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Confirmar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

        if (!isConfirmed) const SizedBox(width: 12),

        // Cancel button
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => _handleCancel(context),
            icon: const Icon(Icons.cancel_outlined),
            label: const Text('Cancelar'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              side: const BorderSide(color: Colors.red),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showEditOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('Editar Evento'),
              subtitle: const Text('Alterar informações do evento'),
              onTap: () {
                Navigator.pop(context);
                _handleEditEvent(context);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.schedule),
              title: const Text('Reagendar esta Ocorrência'),
              subtitle: const Text('Alterar apenas esta ocorrência'),
              onTap: () {
                Navigator.pop(context);
                _showRescheduleDialog(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleConfirm(BuildContext context) async {
    final confirmedTime = await _showConfirmTimeDialog(context);
    if (confirmedTime == null) return;

    try {
      final userProfile = await ref.read(currentUserProfileProvider.future);
      if (userProfile == null) {
        throw StateError('User not authenticated');
      }

      final confirmation = OccurrenceConfirmation(
        userId: userProfile.uid,
        userName: userProfile.name,
        confirmedAt: Timestamp.now(),
        takenAt: Timestamp.fromDate(confirmedTime),
      );

      final occurrenceRepo = ref.read(eventOccurrenceRepositoryProvider);
      await occurrenceRepo.markAsCompleted(
        occurrenceId: widget.occurrence.occurrenceId,
        completedAt: Timestamp.fromDate(confirmedTime),
        userId: userProfile.uid,
        userName: userProfile.name,
      );

      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Evento confirmado com sucesso'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao confirmar: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _handleCancel(BuildContext context) async {
    // Check if this is a recurring event
    final isRecurring = await _checkIfRecurring();

    if (!isRecurring) {
      // Not recurring - just cancel this occurrence
      final reason = await _showCancelReasonDialog(context);
      if (reason == null || reason.trim().isEmpty) return;
      await _cancelThisOccurrence(context, reason);
    } else {
      // Recurring - show options
      final action = await _showCancelOptionsDialog(context);

      if (action == CancelAction.thisOccurrence) {
        final reason = await _showCancelReasonDialog(context);
        if (reason == null || reason.trim().isEmpty) return;
        await _cancelThisOccurrence(context, reason);
      } else if (action == CancelAction.entireEvent) {
        final confirmed = await _showDeleteEntireEventDialog(context);
        if (confirmed == true) {
          await _deleteEntireEvent(context);
        }
      }
    }
  }

  Future<bool> _checkIfRecurring() async {
    try {
      final occurrenceRepo = ref.read(eventOccurrenceRepositoryProvider);
      final occurrences = await occurrenceRepo
          .getOccurrencesByEvent(widget.occurrence.eventId)
          .first;
      return occurrences.length > 1;
    } catch (e) {
      return false;
    }
  }

  Future<CancelAction?> _showCancelOptionsDialog(BuildContext context) async {
    return showDialog<CancelAction>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancelar Evento'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.cancel_schedule_send),
              title: const Text('Cancelar apenas esta ocorrência'),
              subtitle: const Text('As próximas ocorrências continuam agendadas'),
              onTap: () => Navigator.pop(context, CancelAction.thisOccurrence),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.delete_forever, color: Colors.red),
              title: const Text('Cancelar evento completo', style: TextStyle(color: Colors.red)),
              subtitle: const Text('Remove todas as ocorrências futuras'),
              onTap: () => Navigator.pop(context, CancelAction.entireEvent),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Voltar'),
          ),
        ],
      ),
    );
  }

  Future<String?> _showCancelReasonDialog(BuildContext context) async {
    final controller = TextEditingController();

    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancelar Evento'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Por que está cancelando este evento?'),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Ex: Conflito de agenda, Indisponível...',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Voltar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(controller.text),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Cancelar Evento'),
          ),
        ],
      ),
    );
  }

  Future<bool?> _showDeleteEntireEventDialog(BuildContext context) async {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar Evento Completo?'),
        content: const Text(
          'Isto irá remover o evento e todas as suas ocorrências futuras. '
          'O histórico de confirmações será mantido.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  Future<DateTime?> _showConfirmTimeDialog(BuildContext context) async {
    return showDialog<DateTime>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Quando confirmou?'),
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
                Navigator.of(context).pop();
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

  Future<void> _cancelThisOccurrence(BuildContext context, String reason) async {
    try {
      final userProfile = await ref.read(currentUserProfileProvider.future);
      if (userProfile == null) {
        throw StateError('User not authenticated');
      }

      final cancellation = OccurrenceCancellation(
        userId: userProfile.uid,
        userName: userProfile.name,
        reason: reason.trim(),
        cancelledAt: Timestamp.now(),
      );

      final occurrenceRepo = ref.read(eventOccurrenceRepositoryProvider);
      await occurrenceRepo.cancelOccurrence(
        occurrenceId: widget.occurrence.occurrenceId,
        cancellation: cancellation,
      );

      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Evento cancelado'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao cancelar: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _deleteEntireEvent(BuildContext context) async {
    try {
      final eventRepo = ref.read(eventRepositoryProvider);
      await eventRepo.deleteEvent(widget.occurrence.eventId);

      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Evento eliminado'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao eliminar: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showRescheduleDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => RescheduleEventOccurrenceDialog(
        occurrence: widget.occurrence,
      ),
    );
  }

  Future<void> _handleEditEvent(BuildContext context) async {
    try {
      final eventRepo = ref.read(eventRepositoryProvider);
      final event = await eventRepo.getEventById(widget.occurrence.eventId);

      if (!context.mounted) return;

      if (event == null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Erro: Evento não encontrado'),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }

      if (context.mounted) {
        context.push(AppRoute.addEvent.path, extra: event);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao carregar evento: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  String _getCategoryLabel(EventCategory category) {
    return switch (category) {
      EventCategory.medicalCare => 'Medical & Care',
      EventCategory.socialLeisure => 'Social & Leisure',
      EventCategory.specialEvents => 'Special Events',
    };
  }
}

enum CancelAction { thisOccurrence, entireEvent }
