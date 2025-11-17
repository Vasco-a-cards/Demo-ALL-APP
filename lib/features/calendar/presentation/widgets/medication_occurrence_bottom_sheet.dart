// lib/features/calendar/presentation/widgets/medication_occurrence_bottom_sheet.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';
import 'package:app/features/calendar/data/providers/repository_providers.dart';
import 'package:app/features/calendar/presentation/widgets/medication_info_section.dart';
import 'package:app/features/calendar/presentation/widgets/confirmation_list_widget.dart';
import 'package:app/features/calendar/presentation/widgets/reschedule_occurrence_dialog.dart';

enum CancelAction { thisOccurrence, entireMedication }

class MedicationOccurrenceBottomSheet extends ConsumerStatefulWidget {
  final MedicationOccurrence occurrence;

  const MedicationOccurrenceBottomSheet({
    super.key,
    required this.occurrence,
  });

  @override
  ConsumerState<MedicationOccurrenceBottomSheet> createState() =>
      _MedicationOccurrenceBottomSheetState();
}

class _MedicationOccurrenceBottomSheetState
    extends ConsumerState<MedicationOccurrenceBottomSheet> {

  @override
  Widget build(BuildContext context) {
    final occurrence = widget.occurrence;
    final isCancelled = occurrence.status == OccurrenceStatus.cancelled;
    final isTaken = occurrence.status == OccurrenceStatus.taken || occurrence.confirmations.isNotEmpty;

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
                  // Time and Dosage
                  MedicationInfoSection(occurrence: occurrence),

                  const SizedBox(height: 20),

                  // Food timing
                  FoodTimingSection(
                    foodTiming: occurrence.foodTiming,
                    notes: occurrence.foodTimingNotes,
                  ),

                  const SizedBox(height: 24),

                  // Confirmations section
                  ConfirmationListWidget(confirmations: occurrence.confirmations),

                  const SizedBox(height: 24),

                  // Cancellation info (if cancelled)
                  if (isCancelled && occurrence.cancellation != null)
                    CancellationInfoWidget(cancellation: occurrence.cancellation!),

                  const SizedBox(height: 16),

                  // Action buttons
                  if (!isCancelled)
                    _buildActionButtons(context, occurrence, isTaken),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, MedicationOccurrence occurrence, bool isCancelled) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          // Icon (without Hero for now - investigating BoxDecoration error)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isCancelled
                  ? Colors.red.withOpacity(0.1)
                  : const Color(0xFF4A90E2).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.medication_liquid,
              color: isCancelled ? Colors.red : const Color(0xFF4A90E2),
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
                  occurrence.medicationName,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  occurrence.medicationType,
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

  Widget _buildActionButtons(BuildContext context, MedicationOccurrence occurrence, bool isTaken) {
    return Row(
      children: [
        // Confirm button
        if (!isTaken)
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () => _handleConfirm(context),
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Confirmar Toma'),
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

        if (!isTaken) const SizedBox(width: 12),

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
              title: const Text('Editar Medicamento'),
              subtitle: const Text('Alterar informações do medicamento'),
              onTap: () {
                Navigator.pop(context);
                _handleEditMedication(context);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.schedule),
              title: const Text('Reagendar esta Toma'),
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
    final takenTime = await _showTakenTimeDialog(context);
    if (takenTime == null) return;

    try {
      final userProfile = await ref.read(currentUserProfileProvider.future);
      if (userProfile == null) {
        throw StateError('User not authenticated');
      }

      final confirmation = OccurrenceConfirmation(
        userId: userProfile.uid,
        userName: userProfile.name,
        confirmedAt: Timestamp.now(),
        takenAt: Timestamp.fromDate(takenTime),
      );

      final occurrenceRepo = ref.read(occurrenceRepositoryProvider);
      await occurrenceRepo.addConfirmation(
        occurrenceId: widget.occurrence.occurrenceId,
        confirmation: confirmation,
      );

      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Medicação confirmada com sucesso'),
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
    // Check if this is a recurring medication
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
      } else if (action == CancelAction.entireMedication) {
        final confirmed = await _showDeleteEntireMedicationDialog(context);
        if (confirmed == true) {
          await _deleteEntireMedication(context);
        }
      }
    }
  }

  Future<bool> _checkIfRecurring() async {
    try {
      final repo = ref.read(occurrenceRepositoryProvider);
      final occurrencesStream =
          repo.getOccurrencesByMedication(widget.occurrence.medicationId);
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
        title: const Text('Cancelar Medicação'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.cancel_schedule_send),
              title: const Text('Cancelar apenas esta toma'),
              subtitle:
                  const Text('As próximas tomas continuam agendadas'),
              onTap: () =>
                  Navigator.pop(dialogContext, CancelAction.thisOccurrence),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.delete_forever, color: Colors.red),
              title: const Text('Cancelar medicação completa'),
              subtitle: const Text('Remove todas as ocorrências futuras'),
              onTap: () =>
                  Navigator.pop(dialogContext, CancelAction.entireMedication),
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
        title: const Text('Cancelar Medicação'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Por que está cancelando esta medicação?'),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Ex: Paciente dormindo, Indisponível no momento...',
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
            child: const Text('Cancelar Medicação'),
          ),
        ],
      ),
    );
  }

  Future<bool?> _showDeleteEntireMedicationDialog(
      BuildContext context) async {
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cancelar Medicação Completa?'),
        content: const Text(
          'Isto irá remover todas as ocorrências futuras desta medicação. '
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
            child: const Text('Cancelar Medicação'),
          ),
        ],
      ),
    );
  }

  Future<void> _cancelThisOccurrence(
      BuildContext context, String reason) async {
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

      final occurrenceRepo = ref.read(occurrenceRepositoryProvider);
      await occurrenceRepo.cancelOccurrence(
        occurrenceId: widget.occurrence.occurrenceId,
        cancellation: cancellation,
      );

      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Toma cancelada'),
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

  Future<void> _deleteEntireMedication(BuildContext context) async {
    try {
      final medicationRepo = ref.read(medicationRepositoryProvider);
      await medicationRepo.deleteMedication(widget.occurrence.medicationId);

      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Medicação cancelada completamente'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao cancelar medicação: $e'),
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

  void _showRescheduleDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => RescheduleOccurrenceDialog(
        occurrence: widget.occurrence,
      ),
    );
  }

  Future<void> _handleEditMedication(BuildContext context) async {
    print('[EditMedication] Starting - medicationId: ${widget.occurrence.medicationId}');

    // Don't show loading - navigate directly with medicationId
    // The AddMedicationScreen will handle loading internally if needed
    try {
      final medicationRepo = ref.read(medicationRepositoryProvider);
      print('[EditMedication] Fetching medication from Firestore...');

      final medication = await medicationRepo.getMedicationById(
        widget.occurrence.medicationId,
      );

      print('[EditMedication] Medication fetched: ${medication != null ? medication.name : "null"}');

      if (!context.mounted) return;

      if (medication == null) {
        print('[EditMedication] ERROR: Medication not found for id: ${widget.occurrence.medicationId}');
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Erro: Medicamento não encontrado (ID: ${widget.occurrence.medicationId})'),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 5),
            ),
          );
        }
        return;
      }

      // Navigate to edit screen
      print('[EditMedication] Navigating to edit screen with medication: ${medication.name}');
      if (context.mounted) {
        // Navigate to edit using medicationId as path parameter
        context.push(
          '/medications/edit/${widget.occurrence.medicationId}',
          extra: medication, // Pass as extra as fallback
        );
        print('[EditMedication] Navigation completed');
      }
    } catch (e, stackTrace) {
      print('[EditMedication] ERROR: $e');
      print('[EditMedication] StackTrace: $stackTrace');

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao carregar medicamento: $e'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    }
  }
}
