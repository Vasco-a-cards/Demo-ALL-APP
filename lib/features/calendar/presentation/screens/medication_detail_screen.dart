// lib/features/calendar/presentation/screens/medication_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:app/features/calendar/data/models/medication_model.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'package:app/features/calendar/presentation/providers/medication_detail_providers.dart';
import 'package:app/features/calendar/data/providers/repository_providers.dart';

class MedicationDetailScreen extends ConsumerWidget {
  final String medicationId;

  const MedicationDetailScreen({
    super.key,
    required this.medicationId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final medicationAsync = ref.watch(medicationByIdProvider(medicationId));

    return Scaffold(
      body: medicationAsync.when(
        data: (medication) {
          if (medication == null) {
            return const Center(child: Text('Medicamento não encontrado'));
          }
          return _buildContent(context, ref, medication);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Text('Erro: $error'),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, WidgetRef ref, Medication medication) {
    return CustomScrollView(
      slivers: [
        // App Bar
        _buildAppBar(context, ref, medication),

        // Content
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section
                _buildHeaderSection(context, medication),

                const SizedBox(height: 24),

                // Frequency Section
                _buildFrequencySection(context, medication),

                const SizedBox(height: 24),

                // Schedule Section
                _buildScheduleSection(context, medication),

                const SizedBox(height: 24),

                // Settings Section
                _buildSettingsSection(context, medication),

                if (medication.foodTimingNotes != null) ...[
                  const SizedBox(height: 24),
                  _buildNotesSection(context, medication),
                ],

                const SizedBox(height: 100), // Space for FAB
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAppBar(BuildContext context, WidgetRef ref, Medication medication) {
    return SliverAppBar(
      expandedHeight: 120,
      pinned: true,
      backgroundColor: const Color(0xFFC8B4E6),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => context.pop(),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.edit, color: Colors.white),
          onPressed: () {
            // Navigate to edit screen with medication data
            context.push('/medications/edit', extra: medication);
          },
        ),
        IconButton(
          icon: const Icon(Icons.delete, color: Colors.white),
          onPressed: () => _showDeleteDialog(context, ref, medication),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          medication.name,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFFC8B4E6),
                const Color(0xFFC8B4E6).withOpacity(0.8),
              ],
            ),
          ),
          child: Center(
            child: Icon(
              _getMedicationIcon(medication.type),
              size: 48,
              color: Colors.white.withOpacity(0.3),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderSection(BuildContext context, Medication medication) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF4A90E2).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  medication.type,
                  style: const TextStyle(
                    color: Color(0xFF4A90E2),
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: medication.isActive ? Colors.green.withOpacity(0.1) : Colors.grey.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      medication.isActive ? Icons.check_circle : Icons.cancel,
                      size: 14,
                      color: medication.isActive ? Colors.green : Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      medication.isActive ? 'Ativo' : 'Inativo',
                      style: TextStyle(
                        color: medication.isActive ? Colors.green : Colors.grey,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
              const SizedBox(width: 8),
              Text(
                'Criado em ${DateFormat('dd/MM/yyyy').format(medication.createdAt.toDate())}',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFrequencySection(BuildContext context, Medication medication) {
    return _buildSection(
      context,
      title: 'Frequência',
      icon: Icons.calendar_today,
      child: medication.frequency.when(
        everyDay: (dosages) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Todos os dias',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 16),
            _buildDosagesList(dosages),
          ],
        ),
        specificDays: (weekDays, dosages) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Dias específicos',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: weekDays.map((day) => Chip(
                label: Text(_getWeekdayName(day)),
                backgroundColor: const Color(0xFF4A90E2).withOpacity(0.1),
              )).toList(),
            ),
            const SizedBox(height: 16),
            _buildDosagesList(dosages),
          ],
        ),
        interval: (intervalValue, unit, dosages) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'A cada $intervalValue ${_getUnitName(unit)}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 16),
            _buildDosagesList(dosages),
          ],
        ),
      ),
    );
  }

  Widget _buildDosagesList(List<Dosage> dosages) {
    return Column(
      children: dosages.map((dosage) => Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(Icons.schedule, size: 20, color: Colors.grey[700]),
            const SizedBox(width: 12),
            Text(
              dosage.time,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF4A90E2).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${dosage.quantity.toInt()}',
                style: const TextStyle(
                  color: Color(0xFF4A90E2),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      )).toList(),
    );
  }

  Widget _buildScheduleSection(BuildContext context, Medication medication) {
    return _buildSection(
      context,
      title: 'Agenda',
      icon: Icons.event,
      child: Column(
        children: [
          _buildInfoRow('Início', DateFormat('dd/MM/yyyy').format(medication.startDate.toDate())),
          if (medication.endDate != null)
            _buildInfoRow('Fim', DateFormat('dd/MM/yyyy').format(medication.endDate!.toDate())),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context, Medication medication) {
    return _buildSection(
      context,
      title: 'Definições',
      icon: Icons.settings,
      child: Column(
        children: [
          _buildInfoRow('Lembrete', '${medication.reminderMinutesBefore} min antes'),
          _buildInfoRow('Alarme', medication.useAlarm ? 'Ativado' : 'Desativado'),
          _buildInfoRow('Com comida', _getFoodTimingLabel(medication.foodTiming)),
        ],
      ),
    );
  }

  Widget _buildNotesSection(BuildContext context, Medication medication) {
    return _buildSection(
      context,
      title: 'Notas',
      icon: Icons.note,
      child: Text(
        medication.foodTimingNotes ?? '',
        style: TextStyle(
          color: Colors.grey[700],
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, {
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: const Color(0xFF4A90E2)),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showDeleteDialog(BuildContext context, WidgetRef ref, Medication medication) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar Medicamento?'),
        content: const Text(
          'Isto irá remover o medicamento e todas as suas ocorrências futuras. '
          'O histórico de tomas será mantido.',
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

    if (confirmed == true && context.mounted) {
      try {
        final repo = ref.read(medicationRepositoryProvider);
        await repo.deleteMedication(medication.id!);

        if (context.mounted) {
          context.pop(); // Close detail screen
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Medicamento eliminado')),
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
  }

  IconData _getMedicationIcon(String type) {
    return switch (type.toLowerCase()) {
      'pill' => Icons.medication,
      'capsule' => Icons.medication,
      'liquid' || 'syrup' => Icons.local_drink,
      'injection' => Icons.vaccines,
      _ => Icons.medication_liquid,
    };
  }

  String _getWeekdayName(int day) {
    return switch (day) {
      1 => 'Seg',
      2 => 'Ter',
      3 => 'Qua',
      4 => 'Qui',
      5 => 'Sex',
      6 => 'Sáb',
      7 => 'Dom',
      _ => '',
    };
  }

  String _getUnitName(IntervalUnit unit) {
    return switch (unit) {
      IntervalUnit.hours => 'horas',
      IntervalUnit.days => 'dias',
      IntervalUnit.weeks => 'semanas',
    };
  }

  String _getFoodTimingLabel(FoodTiming timing) {
    return switch (timing) {
      FoodTiming.anytime => 'A qualquer hora',
      FoodTiming.withFood => 'Com comida',
      FoodTiming.afterFood => 'Após refeição',
      FoodTiming.beforeFood => 'Antes de comer',
      FoodTiming.empty => 'Em jejum',
    };
  }
}
