// lib/features/calendar/presentation/screens/event_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:app/features/calendar/data/models/event_model.dart';
import 'package:app/features/calendar/presentation/providers/event_detail_providers.dart';
import 'package:app/features/calendar/data/providers/repository_providers.dart';

class EventDetailScreen extends ConsumerWidget {
  final String eventId;

  const EventDetailScreen({
    super.key,
    required this.eventId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventAsync = ref.watch(eventByIdProvider(eventId));

    return Scaffold(
      body: eventAsync.when(
        data: (event) {
          if (event == null) {
            return const Center(child: Text('Evento não encontrado'));
          }
          return _buildContent(context, ref, event);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Text('Erro: $error'),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, WidgetRef ref, Event event) {
    return CustomScrollView(
      slivers: [
        // App Bar
        _buildAppBar(context, ref, event),

        // Content
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section
                _buildHeaderSection(context, event),

                const SizedBox(height: 24),

                // Frequency Section
                _buildFrequencySection(context, event),

                const SizedBox(height: 24),

                // Details Section
                if (event.description != null || event.location != null)
                  _buildDetailsSection(context, event),

                if (event.description != null || event.location != null)
                  const SizedBox(height: 24),

                // Participants Section
                if (event.participants.isNotEmpty) ...[
                  _buildParticipantsSection(context, event),
                  const SizedBox(height: 24),
                ],

                // Settings Section
                _buildSettingsSection(context, event),

                const SizedBox(height: 100), // Space for FAB
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAppBar(BuildContext context, WidgetRef ref, Event event) {
    return SliverAppBar(
      expandedHeight: 120,
      pinned: true,
      backgroundColor: Colors.orange,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => context.pop(),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.edit, color: Colors.white),
          onPressed: () {
            // Navigate to edit screen with event data
            context.push('/events/edit', extra: event);
          },
        ),
        IconButton(
          icon: const Icon(Icons.delete, color: Colors.white),
          onPressed: () => _showDeleteDialog(context, ref, event),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          event.title,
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
                Colors.orange,
                Colors.orange.withOpacity(0.8),
              ],
            ),
          ),
          child: Center(
            child: Icon(
              Icons.event,
              size: 48,
              color: Colors.white.withOpacity(0.3),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderSection(BuildContext context, Event event) {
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
                  color: Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _getCategoryLabel(event.category),
                  style: const TextStyle(
                    color: Colors.orange,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: event.isActive
                      ? Colors.green.withOpacity(0.1)
                      : Colors.grey.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      event.isActive ? Icons.check_circle : Icons.cancel,
                      size: 14,
                      color: event.isActive ? Colors.green : Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      event.isActive ? 'Ativo' : 'Inativo',
                      style: TextStyle(
                        color: event.isActive ? Colors.green : Colors.grey,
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
                'Criado em ${DateFormat('dd/MM/yyyy').format(event.createdAt.toDate())}',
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

  Widget _buildFrequencySection(BuildContext context, Event event) {
    return _buildSection(
      context,
      title: 'Frequência',
      icon: Icons.calendar_today,
      child: event.frequency.when(
        allDay: (startDate, endDate) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Dia completo',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            Text(
              endDate != null
                  ? '${DateFormat('dd/MM/yyyy').format(startDate)} - ${DateFormat('dd/MM/yyyy').format(endDate)}'
                  : DateFormat('dd/MM/yyyy').format(startDate),
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
          ],
        ),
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
                        backgroundColor: Colors.orange.withOpacity(0.1),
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

  Widget _buildDetailsSection(BuildContext context, Event event) {
    return _buildSection(
      context,
      title: 'Detalhes',
      icon: Icons.info_outline,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (event.location != null) ...[
            _buildInfoRow('Local', event.location!),
            const SizedBox(height: 12),
          ],
          if (event.description != null) ...[
            const Text(
              'Descrição',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              event.description!,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[800],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildParticipantsSection(BuildContext context, Event event) {
    return _buildSection(
      context,
      title: 'Participantes',
      icon: Icons.people,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: event.participants
            .map((participant) => Chip(
                  label: Text(participant),
                  backgroundColor: Colors.orange.withOpacity(0.1),
                  labelStyle: const TextStyle(fontSize: 13),
                ))
            .toList(),
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context, Event event) {
    return _buildSection(
      context,
      title: 'Definições',
      icon: Icons.settings,
      child: Column(
        children: [
          _buildInfoRow('Lembrete', '${event.reminderMinutesBefore} min antes'),
          _buildInfoRow('Alarme', event.useAlarm ? 'Ativado' : 'Desativado'),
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
              Icon(icon, size: 20, color: Colors.orange),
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
      BuildContext context, WidgetRef ref, Event event) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar Evento?'),
        content: const Text(
          'Isto irá remover o evento e todas as suas ocorrências futuras. '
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
        final repo = ref.read(eventRepositoryProvider);
        await repo.deleteEvent(event.id!);

        if (context.mounted) {
          context.pop(); // Close detail screen
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Evento eliminado')),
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

  IconData _getEventIcon(EventCategory category) {
    return switch (category) {
      EventCategory.medicalCare => Icons.medical_services,
      EventCategory.socialLeisure => Icons.people,
      EventCategory.specialEvents => Icons.celebration,
    };
  }

  String _getCategoryLabel(EventCategory category) {
    return switch (category) {
      EventCategory.medicalCare => 'Cuidados Médicos',
      EventCategory.socialLeisure => 'Social e Lazer',
      EventCategory.specialEvents => 'Eventos Especiais',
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

  String _getUnitName(EventIntervalUnit unit) {
    return switch (unit) {
      EventIntervalUnit.hours => 'horas',
      EventIntervalUnit.days => 'dias',
      EventIntervalUnit.weeks => 'semanas',
      EventIntervalUnit.months => 'meses',
      EventIntervalUnit.years => 'anos',
    };
  }
}
