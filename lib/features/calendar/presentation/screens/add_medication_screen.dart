// lib/features/calendar/presentation/screens/add_medication_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:app/features/calendar/data/models/medication_model.dart';
import 'package:app/features/calendar/data/providers/repository_providers.dart';
import 'package:app/features/calendar/presentation/providers/medication_form_provider.dart';
import 'package:app/features/calendar/presentation/widgets/form_widgets.dart';
import 'package:app/features/calendar/presentation/screens/medication_form/step_1_name_type.dart';
import 'package:app/features/calendar/presentation/screens/medication_form/step_2_schedule_type.dart';
import 'package:app/features/calendar/presentation/screens/medication_form/step_3_frequency_details.dart';
import 'package:app/features/calendar/presentation/screens/medication_form/step_4_final_details.dart';

class AddMedicationScreen extends ConsumerStatefulWidget {
  final Medication? initialMedication;
  final String? medicationId;

  const AddMedicationScreen({
    super.key,
    this.initialMedication,
    this.medicationId,
  });

  @override
  ConsumerState<AddMedicationScreen> createState() =>
      _AddMedicationScreenState();
}

class _AddMedicationScreenState extends ConsumerState<AddMedicationScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isLoadingMedication = false;
  Medication? _loadedMedication;

  @override
  void initState() {
    super.initState();
    _initializeMedication();
  }

  Future<void> _initializeMedication() async {
    print('[AddMedicationScreen] Initializing - initialMedication: ${widget.initialMedication?.name}, medicationId: ${widget.medicationId}');

    // If we have initialMedication, use it directly
    if (widget.initialMedication != null) {
      print('[AddMedicationScreen] Using initialMedication: ${widget.initialMedication!.name}');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(medicationFormProvider.notifier).initialize(widget.initialMedication!);
      });
      return;
    }

    // If we only have medicationId, fetch it
    if (widget.medicationId != null) {
      print('[AddMedicationScreen] Fetching medication by ID: ${widget.medicationId}');
      setState(() => _isLoadingMedication = true);

      try {
        final medicationRepo = ref.read(medicationRepositoryProvider);
        final medication = await medicationRepo.getMedicationById(widget.medicationId!);

        print('[AddMedicationScreen] Medication fetched: ${medication?.name ?? "null"}');

        if (medication != null && mounted) {
          setState(() {
            _loadedMedication = medication;
            _isLoadingMedication = false;
          });

          print('[AddMedicationScreen] Initializing form with fetched medication');
          ref.read(medicationFormProvider.notifier).initialize(medication);
        } else if (mounted) {
          print('[AddMedicationScreen] ERROR: Medication not found');
          setState(() => _isLoadingMedication = false);
          // Show error
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Erro: Medicamento não encontrado'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } catch (e) {
        print('[AddMedicationScreen] ERROR fetching medication: $e');
        if (mounted) {
          setState(() => _isLoadingMedication = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Erro ao carregar medicamento: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } else {
      print('[AddMedicationScreen] No medication provided - creating new');
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _previousPage() {
    _pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  bool _isNextEnabled() {
    final medication = ref.watch(medicationFormProvider);

    switch (_currentPage) {
      case 0:
        return medication.name.isNotEmpty;
      case 1:
        return true; // Frequency type is always selected
      case 2:
        return medication.frequency.when(
          everyDay: (dosages) => dosages.isNotEmpty,
          specificDays: (weekDays, dosages) => weekDays.isNotEmpty && dosages.isNotEmpty,
          interval: (intervalValue, unit, dosages) => intervalValue > 0 && dosages.isNotEmpty,
        );
      case 3:
        return true; // Step 4 is always valid
      default:
        return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final medication = ref.watch(medicationFormProvider);

    final List<Widget> formSteps = [
      const Step1NameAndType(),
      const Step2ScheduleType(),
      const Step3FrequencyDetails(),
      const Step4FinalDetails(),
    ];

    final titles = [
      "Qual é o medicamento?",
      "Com que frequência toma?",
      "Quais são as horas e doses?",
      "Detalhes Finais",
    ];

    return PopScope(
      canPop: _currentPage == 0,
      onPopInvoked: (bool didPop) {
        if (didPop) return;
        if (_currentPage > 0) {
          _previousPage();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFE5E8FF), // Lilac background
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.close, color: Colors.black54),
            onPressed: () {
              if (_currentPage == 0) {
                _showExitDialog();
              } else {
                _previousPage();
              }
            },
          ),
        ),
        body: Column(
          children: [
            FormHeader(
              title: titles[_currentPage],
              subtitle: medication.name.isEmpty
                  ? "Novo Medicamento"
                  : medication.name,
              icon: Icons.medication,
              iconColor: const Color(0xFF4A90E2),
            ),
            const SizedBox(height: 16),

            // Progress indicator
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                children: List.generate(4, (index) {
                  return Expanded(
                    child: Container(
                      margin: EdgeInsets.only(
                        right: index < 3 ? 8 : 0,
                      ),
                      height: 4,
                      decoration: BoxDecoration(
                        color: index <= _currentPage
                            ? const Color(0xFF7ED957)
                            : Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 16),

            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (page) => setState(() => _currentPage = page),
                  physics: const NeverScrollableScrollPhysics(),
                  children: formSteps,
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF7ED957), // Green button
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16),
              disabledBackgroundColor: Colors.grey[300],
            ),
            onPressed: _isNextEnabled() ? _handleNextOrSave : null,
            child: Text(
              _currentPage < formSteps.length - 1 ? 'Próximo' : 'Salvar',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleNextOrSave() async {
    if (_currentPage < 3) {
      _nextPage();
    } else {
      // Save medication
      final success = await ref.read(medicationFormProvider.notifier).saveMedication();

      if (mounted) {
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(widget.initialMedication != null
                ? 'Medicamento atualizado com sucesso!'
                : 'Medicamento criado com sucesso!'),
              backgroundColor: Colors.green,
            ),
          );
          // Reset form and go back
          ref.read(medicationFormProvider.notifier).reset();
          context.pop();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Erro ao salvar medicamento. Tente novamente.'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  Future<void> _showExitDialog() async {
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Descartar alterações?'),
        content: const Text(
          'Tem a certeza que deseja sair sem guardar?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Sair'),
          ),
        ],
      ),
    );

    if (shouldExit == true && mounted) {
      ref.read(medicationFormProvider.notifier).reset();
      context.pop();
    }
  }
}
