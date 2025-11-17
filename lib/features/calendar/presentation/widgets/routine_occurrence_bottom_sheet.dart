// lib/features/calendar/presentation/widgets/routine_occurrence_bottom_sheet.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:app/features/calendar/data/models/routine_occurrence_model.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';
import 'package:app/features/calendar/data/providers/repository_providers.dart';
import 'package:app/features/calendar/presentation/widgets/confirmation_list_widget.dart';
import 'package:app/features/calendar/presentation/widgets/reschedule_routine_occurrence_dialog.dart';

enum CancelAction { thisOccurrence, entireRoutine }

class RoutineOccurrenceBottomSheet extends ConsumerStatefulWidget {
  final RoutineOccurrence occurrence;

  const RoutineOccurrenceBottomSheet({
    super.key,
    required this.occurrence,
  });

  @override
  ConsumerState<RoutineOccurrenceBottomSheet> createState() =>
      _RoutineOccurrenceBottomSheetState();
}

class _RoutineOccurrenceBottomSheetState
    extends ConsumerState<RoutineOccurrenceBottomSheet> {
  @override
  Widget build(BuildContext context) {
    final occurrence = widget.occurrence;
    final isCancelled = occurrence.status == OccurrenceStatus.cancelled;
    final isCompleted =
        occurrence.status == OccurrenceStatus.taken || occurrence.confirmations.isNotEmpty;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: isCancelled ? Border.all(color: Colors.red, width: 2) : null,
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
                  // Time and category info
                  _buildInfoSection(occurrence),

                  const SizedBox(height: 20),

                  // Goal section
                  if (occurrence.goal != null && occurrence.goal!.isNotEmpty) ...[
                    _buildGoalSection(occurrence),
                    const SizedBox(height: 20),
                  ],

                  // Positive reinforcement section
                  if (occurrence.positiveReinforcement != null &&
                      occurrence.positiveReinforcement!.isNotEmpty) ...[
                    _buildPositiveReinforcementSection(occurrence),
                    const SizedBox(height: 20),
                  ],

                  // Participants section
                  if (occurrence.participants.isNotEmpty) ...[
                    _buildParticipantsSection(occurrence),
                    const SizedBox(height: 20),
                  ],

                  // Confirmations section
                  ConfirmationListWidget(confirmations: occurrence.confirmations),

                  const SizedBox(height: 24),

                  // Cancellation info (if cancelled)
                  if (isCancelled && occurrence.cancellation != null)
                    _buildCancellationInfo(occurrence.cancellation!),

                  const SizedBox(height: 16),

                  // Action buttons
                  if (!isCancelled) _buildActionButtons(context, occurrence, isCompleted),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(
      BuildContext context, RoutineOccurrence occurrence, bool isCancelled) {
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
                  : Colors.green.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.schedule,
              color: isCancelled ? Colors.red : Colors.green,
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
                  occurrence.routineTitle,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  _getCategoryLabel(occurrence.routineCategory),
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

  Widget _buildInfoSection(RoutineOccurrence occurrence) {
    final displayTime = occurrence.reschedule?.newScheduledTime ?? occurrence.scheduledTime;
    final timeStr = DateFormat('HH:mm').format(displayTime.toDate());
    final dateStr = DateFormat('dd/MM/yyyy').format(displayTime.toDate());

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.access_time, size: 20, color: Colors.grey[700]),
              const SizedBox(width: 8),
              Text(
                'Horário',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '$timeStr - $dateStr',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (occurrence.reschedule != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.schedule, color: Colors.orange, size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Reagendado: ${occurrence.reschedule!.reason}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.orange,
                      ),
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

  Widget _buildGoalSection(RoutineOccurrence occurrence) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.flag, size: 20, color: Colors.blue[700]),
              const SizedBox(width: 8),
              Text(
                'Objetivo',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.blue[700],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            occurrence.goal!,
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey[800],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPositiveReinforcementSection(RoutineOccurrence occurrence) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.purple.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.purple.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.star, size: 20, color: Colors.purple[700]),
              const SizedBox(width: 8),
              Text(
                'Reforço Positivo',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.purple[700],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            occurrence.positiveReinforcement!,
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey[800],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildParticipantsSection(RoutineOccurrence occurrence) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.people, size: 20, color: Colors.grey[700]),
              const SizedBox(width: 8),
              Text(
                'Participantes',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: occurrence.participants
                .map((participant) => Chip(
                      label: Text(participant),
                      backgroundColor: Colors.green.withOpacity(0.1),
                      labelStyle: const TextStyle(fontSize: 13),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCancellationInfo(OccurrenceCancellation cancellation) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.cancel, color: Colors.red, size: 20),
              const SizedBox(width: 8),
              const Text(
                'Cancelado',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.red,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Razão: ${cancellation.reason}',
            style: TextStyle(fontSize: 14, color: Colors.grey[800]),
          ),
          const SizedBox(height: 4),
          Text(
            'Por: ${cancellation.userName}',
            style: TextStyle(fontSize: 13, color: Colors.grey[600]),
          ),
          Text(
            'Em: ${DateFormat('dd/MM/yyyy HH:mm').format(cancellation.cancelledAt.toDate())}',
            style: TextStyle(fontSize: 13, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(
      BuildContext context, RoutineOccurrence occurrence, bool isCompleted) {
    return Row(
      children: [
        // Confirm button
        if (!isCompleted)
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () => _handleConfirm(context),
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Confirmar Conclusão'),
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

        if (!isCompleted) const SizedBox(width: 12),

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
              title: const Text('Editar Rotina'),
              subtitle: const Text('Alterar informações da rotina completa'),
              onTap: () {
                Navigator.pop(context);
                _handleEditRoutine(context);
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
    final completedTime = await _showCompletedTimeDialog(context);
    if (completedTime == null) return;

    try {
      final userProfile = await ref.read(currentUserProfileProvider.future);
      if (userProfile == null) {
        throw StateError('User not authenticated');
      }

      final confirmation = OccurrenceConfirmation(
        userId: userProfile.uid,
        userName: userProfile.name,
        confirmedAt: Timestamp.now(),
        takenAt: Timestamp.fromDate(completedTime),
      );

      final occurrenceRepo = ref.read(routineOccurrenceRepositoryProvider);
      await occurrenceRepo.addConfirmation(
        occurrenceId: widget.occurrence.occurrenceId,
        confirmation: confirmation,
      );

      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Rotina confirmada com sucesso'),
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
    // Check if this is a recurring routine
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
      } else if (action == CancelAction.entireRoutine) {
        final confirmed = await _showDeleteEntireRoutineDialog(context);
        if (confirmed == true) {
          await _deleteEntireRoutine(context);
        }
      }
    }
  }

  Future<bool> _checkIfRecurring() async {
    try {
      final repo = ref.read(routineOccurrenceRepositoryProvider);
      final occurrencesStream = repo.getOccurrencesByRoutine(
        widget.occurrence.routineId,
      );
      final occurrences = await occurrencesStream.first;
      return occurrences.length > 1;
    } catch (e) {
      return false;
    }
  }

  Future<CancelAction?> _showCancelOptionsDialog(BuildContext context) async {
    return showDialog<CancelAction>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cancelar Rotina'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.cancel_schedule_send),
              title: const Text('Cancelar apenas esta ocorrência'),
              subtitle: const Text('As próximas ocorrências continuam agendadas'),
              onTap: () => Navigator.pop(dialogContext, CancelAction.thisOccurrence),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.delete_forever, color: Colors.red),
              title: const Text('Cancelar rotina completa'),
              subtitle: const Text('Remove todas as ocorrências futuras'),
              onTap: () => Navigator.pop(dialogContext, CancelAction.entireRoutine),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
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
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cancelar Rotina'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Por que está cancelando esta rotina?'),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Ex: Paciente cansado, Adiado para mais tarde...',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Voltar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext, controller.text),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Cancelar Rotina'),
          ),
        ],
      ),
    );
  }

  Future<bool?> _showDeleteEntireRoutineDialog(BuildContext context) async {
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cancelar Rotina Completa?'),
        content: const Text(
          'Isto irá remover todas as ocorrências futuras desta rotina. '
          'O histórico será mantido.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Voltar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Cancelar Rotina'),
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

      final occurrenceRepo = ref.read(routineOccurrenceRepositoryProvider);
      await occurrenceRepo.cancelOccurrence(
        occurrenceId: widget.occurrence.occurrenceId,
        cancellation: cancellation,
      );

      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Ocorrência cancelada'),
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

  Future<void> _deleteEntireRoutine(BuildContext context) async {
    try {
      final routineRepo = ref.read(routineRepositoryProvider);
      await routineRepo.deleteRoutine(widget.occurrence.routineId);

      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Rotina cancelada completamente'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao cancelar rotina: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<DateTime?> _showCompletedTimeDialog(BuildContext context) async {
    return showDialog<DateTime>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Quando completou?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.schedule),
              title: const Text('Agora'),
              onTap: () => Navigator.of(dialogContext).pop(DateTime.now()),
            ),
            ListTile(
              leading: const Icon(Icons.edit_calendar),
              title: const Text('Outra hora...'),
              onTap: () async {
                Navigator.of(dialogContext).pop();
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
                  Navigator.of(dialogContext).pop(selectedDateTime);
                }
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancelar'),
          ),
        ],
      ),
    );
  }

  void _showRescheduleDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => RescheduleRoutineOccurrenceDialog(
        occurrence: widget.occurrence,
      ),
    );
  }

  Future<void> _handleEditRoutine(BuildContext context) async {
    try {
      final routineRepo = ref.read(routineRepositoryProvider);
      final routine = await routineRepo.getRoutineById(
        widget.occurrence.routineId,
      );

      if (!context.mounted) return;

      if (routine == null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                  'Erro: Rotina não encontrada (ID: ${widget.occurrence.routineId})'),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 5),
            ),
          );
        }
        return;
      }

      // Navigate to edit screen
      if (context.mounted) {
        context.push(
          '/routines/edit/${widget.occurrence.routineId}',
          extra: routine,
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao carregar rotina: $e'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    }
  }

  String _getCategoryLabel(dynamic category) {
    // Handle both enum and string cases
    final categoryStr = category.toString().split('.').last;

    return switch (categoryStr) {
      'personalCare' => 'Cuidados Pessoais',
      'mobilityHousehold' => 'Mobilidade e Casa',
      'cognitiveSocial' => 'Cognitivo e Social',
      'medicalSelfChecks' => 'Verificações Médicas',
      _ => categoryStr,
    };
  }
}
