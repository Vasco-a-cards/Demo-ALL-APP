// lib/features/calendar/presentation/screens/medication_form/step_2_schedule_type.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app/features/calendar/data/models/medication_model.dart';
import 'package:app/features/calendar/presentation/providers/medication_form_provider.dart';

class Step2ScheduleType extends ConsumerWidget {
  const Step2ScheduleType({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentFrequency = ref.watch(medicationFormProvider).frequency;
    final notifier = ref.read(medicationFormProvider.notifier);

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildOption(
          context,
          icon: Icons.calendar_today,
          title: 'Todos os dias',
          subtitle: 'Uma ou mais vezes por dia, todos os dias.',
          isSelected: currentFrequency is EveryDayFrequency,
          onTap: () =>
              notifier.setFrequencyType(const Frequency.everyDay(dosages: [])),
        ),
        const SizedBox(height: 12),
        _buildOption(
          context,
          icon: Icons.event_note,
          title: 'Dias específicos da semana',
          subtitle: 'Ex: Todas as Segundas e Sextas.',
          isSelected: currentFrequency is SpecificDaysFrequency,
          onTap: () => notifier.setFrequencyType(
              const Frequency.specificDays(weekDays: [], dosages: [])),
        ),
        const SizedBox(height: 12),
        _buildOption(
          context,
          icon: Icons.repeat,
          title: 'A cada intervalo de tempo',
          subtitle: 'Ex: A cada 8 horas, ou a cada 3 dias.',
          isSelected: currentFrequency is IntervalFrequency,
          onTap: () => notifier.setFrequencyType(
            const Frequency.interval(
              intervalValue: 1,
              unit: IntervalUnit.days,
              dosages: [],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOption(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: isSelected ? 2 : 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isSelected
              ? Theme.of(context).colorScheme.primary
              : Colors.grey.shade300,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Theme.of(context).primaryColor.withOpacity(0.1)
                      : Colors.grey.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: isSelected
                      ? Theme.of(context).primaryColor
                      : Colors.grey[600],
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (isSelected)
                Icon(
                  Icons.check_circle,
                  color: Theme.of(context).primaryColor,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
