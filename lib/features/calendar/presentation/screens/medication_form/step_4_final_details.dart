// lib/features/calendar/presentation/screens/medication_form/step_4_final_details.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'package:app/features/calendar/presentation/providers/medication_form_provider.dart';

enum EndDateType { ongoing, date, duration }

class Step4FinalDetails extends ConsumerStatefulWidget {
  const Step4FinalDetails({super.key});

  @override
  ConsumerState<Step4FinalDetails> createState() => _Step4FinalDetailsState();
}

class _Step4FinalDetailsState extends ConsumerState<Step4FinalDetails> {
  EndDateType _endDateType = EndDateType.ongoing;
  final _durationController = TextEditingController(text: '7');

  @override
  void dispose() {
    _durationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final medication = ref.watch(medicationFormProvider);
    final notifier = ref.read(medicationFormProvider.notifier);
    final dateFormat = DateFormat('dd/MM/yyyy');

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        // Duration section
        Text(
          'Duração do Tratamento',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        _buildDurationOptions(medication, notifier, dateFormat),

        const Divider(height: 32),

        // Food Timing section
        Text(
          'Relação com Comida',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<FoodTiming>(
          value: medication.foodTiming,
          decoration: InputDecoration(
            labelText: 'Quando tomar',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            prefixIcon: const Icon(Icons.restaurant),
          ),
          items: const [
            DropdownMenuItem(
              value: FoodTiming.anytime,
              child: Text('A qualquer hora'),
            ),
            DropdownMenuItem(
              value: FoodTiming.withFood,
              child: Text('Com comida'),
            ),
            DropdownMenuItem(
              value: FoodTiming.afterFood,
              child: Text('Após refeição'),
            ),
            DropdownMenuItem(
              value: FoodTiming.beforeFood,
              child: Text('Antes de comer'),
            ),
            DropdownMenuItem(
              value: FoodTiming.empty,
              child: Text('Em jejum'),
            ),
          ],
          onChanged: (value) {
            if (value != null) notifier.updateFoodTiming(value);
          },
        ),
        const SizedBox(height: 12),
        if (medication.foodTiming != FoodTiming.anytime)
          TextFormField(
            initialValue: medication.foodTimingNotes ?? '',
            decoration: InputDecoration(
              labelText: 'Notas adicionais (opcional)',
              hintText: 'Ex: Com um copo de água',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            maxLines: 2,
            onChanged: notifier.updateFoodTimingNotes,
          ),

        const Divider(height: 32),

        // Reminders section
        Text(
          'Lembretes',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<int>(
          value: medication.reminderMinutesBefore,
          decoration: InputDecoration(
            labelText: 'Lembrar-me antes',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            prefixIcon: const Icon(Icons.notifications),
          ),
          items: [0, 5, 10, 15, 20, 30, 60]
              .map((m) => DropdownMenuItem(
                    value: m,
                    child: Text(m == 0 ? 'Na hora exata' : '$m minutos antes'),
                  ))
              .toList(),
          onChanged: (value) {
            if (value != null) notifier.updateReminderMinutes(value);
          },
        ),
        const SizedBox(height: 16),
        SwitchListTile(
          title: const Text('Usar som de alarme crítico'),
          subtitle: const Text('O som tocará mesmo em modo silencioso.'),
          value: medication.useAlarm,
          onChanged: notifier.updateUseAlarm,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Colors.grey[300]!),
          ),
        ),
      ],
    );
  }

  Widget _buildDurationOptions(
    medication,
    notifier,
    DateFormat dateFormat,
  ) {
    return Column(
      children: [
        RadioListTile<EndDateType>(
          title: const Text('Contínuo'),
          subtitle: const Text('Sem data de fim definida'),
          value: EndDateType.ongoing,
          groupValue: _endDateType,
          onChanged: (val) {
            setState(() => _endDateType = val!);
            notifier.updateEndDate(null);
          },
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Colors.grey[300]!),
          ),
        ),
        const SizedBox(height: 8),
        RadioListTile<EndDateType>(
          title: const Text('Até uma data específica'),
          value: EndDateType.date,
          groupValue: _endDateType,
          onChanged: (val) => setState(() => _endDateType = val!),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Colors.grey[300]!),
          ),
        ),
        if (_endDateType == EndDateType.date) ...[
          const SizedBox(height: 8),
          ListTile(
            title: Text(
              medication.endDate == null
                  ? 'Selecionar data'
                  : dateFormat.format(medication.endDate!.toDate()),
            ),
            leading: const Icon(Icons.calendar_today),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () async {
              final newDate = await showDatePicker(
                context: context,
                initialDate: medication.endDate?.toDate() ??
                    medication.startDate.toDate().add(const Duration(days: 1)),
                firstDate: medication.startDate.toDate(),
                lastDate: DateTime(2100),
              );
              if (newDate != null) notifier.updateEndDate(newDate);
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.grey[300]!),
            ),
          ),
        ],
        const SizedBox(height: 8),
        RadioListTile<EndDateType>(
          title: const Text('Durante um número de dias'),
          value: EndDateType.duration,
          groupValue: _endDateType,
          onChanged: (val) => setState(() => _endDateType = val!),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Colors.grey[300]!),
          ),
        ),
        if (_endDateType == EndDateType.duration) ...[
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextFormField(
              controller: _durationController,
              decoration: InputDecoration(
                labelText: 'Número de dias',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: const Icon(Icons.timer),
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                final days = int.tryParse(value);
                if (days != null && days > 0) {
                  final endDate = medication.startDate
                      .toDate()
                      .add(Duration(days: days));
                  notifier.updateEndDate(endDate);
                }
              },
            ),
          ),
        ],
      ],
    );
  }
}
