// lib/features/calendar/presentation/widgets/reschedule_occurrence_dialog.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';
import 'package:app/features/calendar/data/providers/repository_providers.dart';

class RescheduleOccurrenceDialog extends ConsumerStatefulWidget {
  final MedicationOccurrence occurrence;

  const RescheduleOccurrenceDialog({
    super.key,
    required this.occurrence,
  });

  @override
  ConsumerState<RescheduleOccurrenceDialog> createState() =>
      _RescheduleOccurrenceDialogState();
}

class _RescheduleOccurrenceDialogState
    extends ConsumerState<RescheduleOccurrenceDialog> {
  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;
  late double _quantity;
  late FoodTiming _foodTiming;
  String? _foodTimingNotes;
  final _reasonController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    // Initialize with original values
    final originalTime = widget.occurrence.scheduledTime.toDate();
    _selectedDate = DateTime(originalTime.year, originalTime.month, originalTime.day);
    _selectedTime = TimeOfDay.fromDateTime(originalTime);
    _quantity = widget.occurrence.quantity;
    _foodTiming = widget.occurrence.foodTiming;
    _foodTimingNotes = widget.occurrence.foodTimingNotes;
  }

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF4A90E2).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.schedule,
                        color: Color(0xFF4A90E2),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Reagendar esta Toma',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.occurrence.medicationName,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Data
                _buildDatePicker(),
                const SizedBox(height: 16),

                // Hora
                _buildTimePicker(),
                const SizedBox(height: 16),

                // Dosagem
                _buildQuantityInput(),
                const SizedBox(height: 16),

                // Relação com Comida
                _buildFoodTimingDropdown(),
                const SizedBox(height: 16),

                // Razão (obrigatória)
                _buildReasonInput(),
                const SizedBox(height: 24),

                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancelar'),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: _handleSave,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4A90E2),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Reagendar'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDatePicker() {
    return InkWell(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: _selectedDate,
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 365)),
        );
        if (picked != null) {
          setState(() => _selectedDate = picked);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFE5E7EB)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Icons.calendar_today, color: Color(0xFF4A90E2)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Data',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('dd/MM/yyyy').format(_selectedDate),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimePicker() {
    return InkWell(
      onTap: () async {
        final picked = await showTimePicker(
          context: context,
          initialTime: _selectedTime,
        );
        if (picked != null) {
          setState(() => _selectedTime = picked);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFE5E7EB)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Icons.access_time, color: Color(0xFF4A90E2)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Hora',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _selectedTime.format(context),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuantityInput() {
    return TextFormField(
      initialValue: _quantity.toInt().toString(),
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: 'Dosagem',
        prefixIcon: const Icon(Icons.medication_liquid, color: Color(0xFF4A90E2)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF4A90E2)),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Campo obrigatório';
        final number = int.tryParse(value);
        if (number == null || number <= 0) return 'Valor inválido';
        return null;
      },
      onSaved: (value) => _quantity = double.parse(value!),
    );
  }

  Widget _buildFoodTimingDropdown() {
    return DropdownButtonFormField<FoodTiming>(
      value: _foodTiming,
      decoration: InputDecoration(
        labelText: 'Relação com Comida',
        prefixIcon: const Icon(Icons.restaurant, color: Color(0xFF4A90E2)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF4A90E2)),
        ),
      ),
      items: FoodTiming.values.map((timing) {
        return DropdownMenuItem(
          value: timing,
          child: Text(_getFoodTimingLabel(timing)),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() => _foodTiming = value);
        }
      },
    );
  }

  Widget _buildReasonInput() {
    return TextFormField(
      controller: _reasonController,
      maxLines: 3,
      decoration: InputDecoration(
        labelText: 'Razão do Reagendamento *',
        hintText: 'Ex: Consulta médica, Paciente dormindo...',
        alignLabelWithHint: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF4A90E2)),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Por favor indique a razão do reagendamento';
        }
        return null;
      },
    );
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;

    _formKey.currentState!.save();

    try {
      final userProfile = await ref.read(currentUserProfileProvider.future);
      if (userProfile == null) {
        throw StateError('User not authenticated');
      }

      // Combine date and time
      final newScheduledTime = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        _selectedTime.hour,
        _selectedTime.minute,
      );

      final reschedule = OccurrenceReschedule(
        userId: userProfile.uid,
        userName: userProfile.name,
        newScheduledTime: Timestamp.fromDate(newScheduledTime),
        newQuantity: _quantity,
        newFoodTiming: _foodTiming,
        newFoodTimingNotes: _foodTimingNotes,
        reason: _reasonController.text.trim(),
        rescheduledAt: Timestamp.now(),
      );

      final occurrenceRepo = ref.read(occurrenceRepositoryProvider);
      await occurrenceRepo.rescheduleOccurrence(
        occurrenceId: widget.occurrence.occurrenceId,
        reschedule: reschedule,
      );

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Toma reagendada com sucesso'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao reagendar: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  String _getFoodTimingLabel(FoodTiming timing) {
    return switch (timing) {
      FoodTiming.anytime => 'Sem restrições',
      FoodTiming.withFood => 'Com comida',
      FoodTiming.afterFood => 'Após refeição',
      FoodTiming.beforeFood => 'Antes de comer',
      FoodTiming.empty => 'Em jejum',
    };
  }
}
