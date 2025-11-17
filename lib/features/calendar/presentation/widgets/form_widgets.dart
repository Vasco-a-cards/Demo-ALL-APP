// lib/features/calendar/presentation/widgets/form_widgets.dart

import 'package:flutter/material.dart';
import 'package:app/features/calendar/data/models/medication_model.dart';

/// Header widget for multi-step forms
class FormHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;

  const FormHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.iconColor = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 40),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(color: Colors.black54),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

/// Row widget for time and dosage input
class TimeDosageRow extends StatelessWidget {
  final Dosage dosage;
  final VoidCallback onDelete;
  final ValueChanged<Dosage> onChanged;

  const TimeDosageRow({
    super.key,
    required this.dosage,
    required this.onDelete,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final doseOptions = [0.5, 1.0, 1.5, 2.0, 2.5, 3.0];
    if (!doseOptions.contains(dosage.quantity)) {
      doseOptions.add(dosage.quantity);
      doseOptions.sort();
    }

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey[300]!),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 8.0),
        child: Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () async {
                  final parts = dosage.time.split(':');
                  final initialTime = TimeOfDay(
                    hour: int.parse(parts[0]),
                    minute: int.parse(parts[1]),
                  );

                  final newTime = await showTimePicker(
                    context: context,
                    initialTime: initialTime,
                  );

                  if (newTime != null) {
                    final timeString =
                        '${newTime.hour.toString().padLeft(2, '0')}:${newTime.minute.toString().padLeft(2, '0')}';
                    onChanged(dosage.copyWith(time: timeString));
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: Row(
                    children: [
                      Icon(Icons.access_time, color: Colors.grey[600], size: 20),
                      const SizedBox(width: 8),
                      Text(
                        dosage.time,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            DropdownButton<double>(
              value: dosage.quantity,
              underline: const SizedBox.shrink(),
              items: doseOptions
                  .map((d) => DropdownMenuItem(
                        value: d,
                        child: Text('${d.toStringAsFixed(1)} un.'),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  onChanged(dosage.copyWith(quantity: value));
                }
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.grey),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}

/// Widget for selecting weekdays
class WeekdaySelector extends StatelessWidget {
  final List<int> selectedDays; // 1 = Monday, 7 = Sunday (ISO 8601)
  final ValueChanged<List<int>> onChanged;

  const WeekdaySelector({
    super.key,
    required this.selectedDays,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final weekDays = ['S', 'T', 'Q', 'Q', 'S', 'S', 'D'];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Wrap(
        spacing: 10.0,
        alignment: WrapAlignment.center,
        children: List.generate(7, (index) {
          final dayIndex = index + 1;
          final isSelected = selectedDays.contains(dayIndex);
          return ChoiceChip(
            label: Text(weekDays[index]),
            selected: isSelected,
            onSelected: (selected) {
              final newSelection = List<int>.from(selectedDays);
              if (selected) {
                newSelection.add(dayIndex);
              } else {
                newSelection.remove(dayIndex);
              }
              newSelection.sort();
              onChanged(newSelection);
            },
            selectedColor: Theme.of(context).primaryColor.withOpacity(0.3),
            labelStyle: TextStyle(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          );
        }),
      ),
    );
  }
}

/// Widget for interval input
class IntervalPicker extends StatelessWidget {
  final int value;
  final IntervalUnit unit;
  final ValueChanged<int> onValueChanged;
  final ValueChanged<IntervalUnit> onUnitChanged;

  const IntervalPicker({
    super.key,
    required this.value,
    required this.unit,
    required this.onValueChanged,
    required this.onUnitChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey[300]!),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Text(
              'A cada',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(width: 16),
            SizedBox(
              width: 80,
              child: TextFormField(
                initialValue: value.toString(),
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                onChanged: (val) {
                  final newValue = int.tryParse(val);
                  if (newValue != null && newValue > 0) {
                    onValueChanged(newValue);
                  }
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: DropdownButtonFormField<IntervalUnit>(
                value: unit,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                items: [
                  DropdownMenuItem(
                    value: IntervalUnit.hours,
                    child: Text(value == 1 ? 'hora' : 'horas'),
                  ),
                  DropdownMenuItem(
                    value: IntervalUnit.days,
                    child: Text(value == 1 ? 'dia' : 'dias'),
                  ),
                  DropdownMenuItem(
                    value: IntervalUnit.weeks,
                    child: Text(value == 1 ? 'semana' : 'semanas'),
                  ),
                ],
                onChanged: (newUnit) {
                  if (newUnit != null) {
                    onUnitChanged(newUnit);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
