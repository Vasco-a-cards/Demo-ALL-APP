// lib/features/calendar/presentation/screens/medication_form/step_1_name_type.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app/features/calendar/presentation/providers/medication_form_provider.dart';

class Step1NameAndType extends ConsumerStatefulWidget {
  const Step1NameAndType({super.key});

  @override
  ConsumerState<Step1NameAndType> createState() => _Step1NameAndTypeState();
}

class _Step1NameAndTypeState extends ConsumerState<Step1NameAndType> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    final medication = ref.read(medicationFormProvider);
    _nameController = TextEditingController(text: medication.name);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final medication = ref.watch(medicationFormProvider);
    final notifier = ref.read(medicationFormProvider.notifier);

    // Update controller if medication name changes externally
    if (_nameController.text != medication.name) {
      _nameController.text = medication.name;
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: 'Nome do Medicamento',
              hintText: 'Ex: Paracetamol',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              prefixIcon: const Icon(Icons.medication),
            ),
            onChanged: notifier.updateName,
            style: Theme.of(context).textTheme.titleMedium,
            autofocus: true,
          ),
          const SizedBox(height: 24),
          DropdownButtonFormField<String>(
            value: medication.type,
            decoration: InputDecoration(
              labelText: 'Tipo/Forma',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              prefixIcon: const Icon(Icons.category),
            ),
            items: const [
              DropdownMenuItem(value: 'Pill', child: Text('💊 Comprimido')),
              DropdownMenuItem(value: 'Capsule', child: Text('💊 Cápsula')),
              DropdownMenuItem(value: 'Syrup', child: Text('🥤 Xarope')),
              DropdownMenuItem(value: 'Injection', child: Text('💉 Injeção')),
              DropdownMenuItem(value: 'Drops', child: Text('💧 Gotas')),
              DropdownMenuItem(value: 'Cream', child: Text('🧴 Creme')),
              DropdownMenuItem(value: 'Patch', child: Text('🩹 Adesivo')),
            ],
            onChanged: (value) {
              if (value != null) {
                notifier.updateType(value);
              }
            },
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: Colors.blue[700]),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'O nome do medicamento será usado para criar lembretes e no calendário.',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.blue[900],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
