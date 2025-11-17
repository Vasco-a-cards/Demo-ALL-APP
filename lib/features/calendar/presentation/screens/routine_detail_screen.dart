// lib/features/calendar/presentation/screens/routine_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:app/features/calendar/data/models/routine_model.dart';
import 'package:app/features/calendar/presentation/providers/routine_detail_providers.dart';
import 'package:app/features/calendar/data/providers/repository_providers.dart';

class RoutineDetailScreen extends ConsumerWidget {
  final String routineId;

  const RoutineDetailScreen({
    super.key,
    required this.routineId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final routineAsync = ref.watch(routineByIdProvider(routineId));

    return Scaffold(
      body: routineAsync.when(
        data: (routine) {
          if (routine == null) {
            return const Center(child: Text('Rotina não encontrada'));
          }
          return _buildContent(context, ref, routine);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Text('Erro: $error'),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, WidgetRef ref, Routine routine) {
    return CustomScrollView(
      slivers: [
        // App Bar
        _buildAppBar(context, ref, routine),

        // Content
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section
                _buildHeaderSection(context, routine),

                const SizedBox(height: 24),

                // Frequency Section
                _buildFrequencySection(context, routine),

                const SizedBox(height: 24),

                // Steps Section
                if (routine.steps.isNotEmpty) ...[
                  _buildStepsSection(context, routine),
                  const SizedBox(height: 24),
                ],

                // Goal Section
                if (routine.goal != null && routine.goal!.isNotEmpty) ...[
                  _buildGoalSection(context, routine),
                  const SizedBox(height: 24),
                ],

                // Positive Reinforcement Section
                if (routine.positiveReinforcement != null &&
                    routine.positiveReinforcement!.isNotEmpty) ...[
                  _buildPositiveReinforcementSection(context, routine),
                  const SizedBox(height: 24),
                ],

                // Participants Section
                if (routine.participants.isNotEmpty) ...[
                  _buildParticipantsSection(context, routine),
                  const SizedBox(height: 24),
                ],

                // Schedule Section
                _buildScheduleSection(context, routine),

                const SizedBox(height: 24),

                // Settings Section
                _buildSettingsSection(context, routine),

                const SizedBox(height: 100), // Space for FAB
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAppBar(BuildContext context, WidgetRef ref, Routine routine) {
    return SliverAppBar(
      expandedHeight: 120,
      pinned: true,
      backgroundColor: Colors.green,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => context.pop(),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.edit, color: Colors.white),
          onPressed: () {
            // Navigate to edit screen with routine data
            context.push('/routines/edit', extra: routine);
          },
        ),
        IconButton(
          icon: const Icon(Icons.delete, color: Colors.white),
          onPressed: () => _showDeleteDialog(context, ref, routine),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          routine.title,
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
                Colors.green,
                Colors.green.withOpacity(0.8),
              ],
            ),
          ),
          child: Center(
            child: Icon(
              Icons.schedule,
              size: 48,
              color: Colors.white.withOpacity(0.3),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderSection(BuildContext context, Routine routine) {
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
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _getCategoryLabel(routine.category),
                  style: const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: routine.isActive
                      ? Colors.green.withOpacity(0.1)
                      : Colors.grey.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      routine.isActive ? Icons.check_circle : Icons.cancel,
                      size: 14,
                      color: routine.isActive ? Colors.green : Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      routine.isActive ? 'Ativo' : 'Inativo',
                      style: TextStyle(
                        color: routine.isActive ? Colors.green : Colors.grey,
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
                'Criado em ${DateFormat('dd/MM/yyyy').format(routine.createdAt.toDate())}',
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

  Widget _buildFrequencySection(BuildContext context, Routine routine) {
    return _buildSection(
      context,
      title: 'Frequência',
      icon: Icons.calendar_today,
      child: routine.frequency.when(
        everyDay: (time) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Todos os dias',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            Text(
              'Às $time',
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
          ],
        ),
        weekdays: (weekDays, time) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Dias específicos',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: weekDays
                  .map((day) => Chip(
                        label: Text(_getWeekdayName(day)),
                        backgroundColor: Colors.green.withOpacity(0.1),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 8),
            Text(
              'Às $time',
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
          ],
        ),
        custom: (intervalValue, unit, time) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'A cada $intervalValue ${_getUnitName(unit)}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            Text(
              'Às $time',
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepsSection(BuildContext context, Routine routine) {
    return _buildSection(
      context,
      title: 'Passos',
      icon: Icons.list,
      child: Column(
        children: routine.steps.asMap().entries.map((entry) {
          final index = entry.key;
          final step = entry.value;
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    step.description,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildGoalSection(BuildContext context, Routine routine) {
    return _buildSection(
      context,
      title: 'Objetivo',
      icon: Icons.flag,
      child: Text(
        routine.goal!,
        style: TextStyle(
          fontSize: 15,
          color: Colors.grey[800],
        ),
      ),
    );
  }

  Widget _buildPositiveReinforcementSection(BuildContext context, Routine routine) {
    return _buildSection(
      context,
      title: 'Reforço Positivo',
      icon: Icons.star,
      child: Text(
        routine.positiveReinforcement!,
        style: TextStyle(
          fontSize: 15,
          color: Colors.grey[800],
        ),
      ),
    );
  }

  Widget _buildParticipantsSection(BuildContext context, Routine routine) {
    return _buildSection(
      context,
      title: 'Participantes',
      icon: Icons.people,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: routine.participants
            .map((participant) => Chip(
                  label: Text(participant),
                  backgroundColor: Colors.green.withOpacity(0.1),
                  labelStyle: const TextStyle(fontSize: 13),
                ))
            .toList(),
      ),
    );
  }

  Widget _buildScheduleSection(BuildContext context, Routine routine) {
    return _buildSection(
      context,
      title: 'Agenda',
      icon: Icons.event,
      child: Column(
        children: [
          _buildInfoRow('Início', DateFormat('dd/MM/yyyy').format(routine.startDate.toDate())),
          if (routine.endDate != null)
            _buildInfoRow('Fim', DateFormat('dd/MM/yyyy').format(routine.endDate!.toDate())),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context, Routine routine) {
    return _buildSection(
      context,
      title: 'Definições',
      icon: Icons.settings,
      child: Column(
        children: [
          _buildInfoRow('Lembrete', '${routine.reminderMinutesBefore} min antes'),
          _buildInfoRow('Alarme', routine.useAlarm ? 'Ativado' : 'Desativado'),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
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
              Icon(icon, size: 20, color: Colors.green),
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

  Future<void> _showDeleteDialog(
      BuildContext context, WidgetRef ref, Routine routine) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar Rotina?'),
        content: const Text(
          'Isto irá remover a rotina e todas as suas ocorrências futuras. '
          'O histórico será mantido.',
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
        final repo = ref.read(routineRepositoryProvider);
        await repo.deleteRoutine(routine.id!);

        if (context.mounted) {
          context.pop(); // Close detail screen
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Rotina eliminada')),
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

  String _getCategoryLabel(RoutineCategory category) {
    return switch (category) {
      RoutineCategory.personalCare => 'Cuidados Pessoais',
      RoutineCategory.mobilityHousehold => 'Mobilidade e Casa',
      RoutineCategory.cognitiveSocial => 'Cognitivo e Social',
      RoutineCategory.medicalSelfChecks => 'Verificações Médicas',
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

  String _getUnitName(RoutineIntervalUnit unit) {
    return switch (unit) {
      RoutineIntervalUnit.hours => 'horas',
      RoutineIntervalUnit.days => 'dias',
      RoutineIntervalUnit.weeks => 'semanas',
      RoutineIntervalUnit.months => 'meses',
      RoutineIntervalUnit.years => 'anos',
    };
  }
}
