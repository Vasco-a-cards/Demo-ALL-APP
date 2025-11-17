// lib/features/calendar/presentation/screens/medication_form/step_3_frequency_details.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app/features/calendar/data/models/medication_model.dart';
import 'package:app/features/calendar/presentation/providers/medication_form_provider.dart';
import 'package:app/features/calendar/presentation/widgets/form_widgets.dart';

class Step3FrequencyDetails extends ConsumerWidget {
  const Step3FrequencyDetails({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final frequency = ref.watch(medicationFormProvider).frequency;
    final notifier = ref.read(medicationFormProvider.notifier);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Show frequency-specific inputs
          frequency.when(
            everyDay: (_) => const SizedBox.shrink(),
            specificDays: (weekDays, dosages) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Selecione os dias da semana:',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                WeekdaySelector(
                  selectedDays: weekDays,
                  onChanged: notifier.updateSpecificWeekDays,
                ),
                const SizedBox(height: 24),
              ],
            ),
            interval: (intervalValue, unit, dosages) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Defina o intervalo:',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                IntervalPicker(
                  value: intervalValue,
                  unit: unit,
                  onValueChanged: notifier.updateIntervalValue,
                  onUnitChanged: notifier.updateIntervalUnit,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),

          // Dosages section
          const Divider(),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Horas e Doses',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              TextButton.icon(
                onPressed: notifier.addDosage,
                icon: const Icon(Icons.add),
                label: const Text('Adicionar'),
              ),
            ],
          ),
          const SizedBox(height: 12),

          if (frequency.map(
            everyDay: (f) => f.dosages.isEmpty,
            specificDays: (f) => f.dosages.isEmpty,
            interval: (f) => f.dosages.isEmpty,
          ))
            Container(
              padding: const EdgeInsets.symmetric(vertical: 32.0),
              alignment: Alignment.center,
              child: Column(
                children: [
                  Icon(Icons.schedule, size: 48, color: Colors.grey[400]),
                  const SizedBox(height: 12),
                  Text(
                    'Adicione pelo menos uma hora de toma',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ],
              ),
            )
          else
            ...frequency
                .map(
                  everyDay: (f) => f.dosages,
                  specificDays: (f) => f.dosages,
                  interval: (f) => f.dosages,
                )
                .asMap()
                .entries
                .map((entry) {
              final index = entry.key;
              final dosage = entry.value;
              return TimeDosageRow(
                key: ValueKey(dosage),
                dosage: dosage,
                onChanged: (newDosage) => notifier.updateDosage(index, newDosage),
                onDelete: () => notifier.removeDosage(index),
              );
            }),
        ],
      ),
    );
  }
}
