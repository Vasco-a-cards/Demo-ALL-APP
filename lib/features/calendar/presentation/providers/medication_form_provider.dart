// lib/features/calendar/presentation/providers/medication_form_provider.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:app/features/calendar/data/models/medication_model.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';
import 'package:app/features/calendar/data/providers/repository_providers.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';

part 'medication_form_provider.g.dart';

@riverpod
class MedicationForm extends _$MedicationForm {
  @override
  Medication build() {
    return Medication(
      name: '',
      type: 'Pill',
      groupId: '',
      frequency: const Frequency.everyDay(dosages: []),
      isActive: true,
      createdAt: Timestamp.now(),
      startDate: Timestamp.now(),
      timeZone: 'UTC',
      endDate: null,
      reminderMinutesBefore: 15,
      useAlarm: false,
      foodTiming: FoodTiming.anytime,
      foodTimingNotes: null,
    );
  }

  // Initialize for editing
  void initialize(Medication medication) {
    print('[MedicationForm] Initializing with medication: ${medication.name}, frequency: ${medication.frequency}');
    state = medication;
    print('[MedicationForm] State updated. New state name: ${state.name}');
  }

  // Basic fields
  void updateName(String name) => state = state.copyWith(name: name.trim());

  void updateType(String type) => state = state.copyWith(type: type);

  void updateStartDate(DateTime newDate) =>
      state = state.copyWith(startDate: Timestamp.fromDate(newDate));

  // Frequency type
  void setFrequencyType(Frequency newFrequency) {
    final currentDosages = state.frequency.map(
      everyDay: (f) => f.dosages,
      specificDays: (f) => f.dosages,
      interval: (f) => f.dosages,
    );

    final updatedFrequency = newFrequency.map(
      everyDay: (f) => f.copyWith(dosages: currentDosages),
      specificDays: (f) => f.copyWith(dosages: currentDosages),
      interval: (f) => f.copyWith(dosages: currentDosages),
    );

    state = state.copyWith(frequency: updatedFrequency);
  }

  // Dosages
  void addDosage() {
    final current = state.frequency;
    final currentDosages = current.map(
      everyDay: (f) => f.dosages,
      specificDays: (f) => f.dosages,
      interval: (f) => f.dosages,
    );

    final newDosage = currentDosages.isEmpty
        ? const Dosage(time: '08:00', quantity: 1.0)
        : Dosage(
            time: _calculateNextTime(currentDosages.last.time),
            quantity: 1.0,
          );

    final newDosages = [...currentDosages, newDosage];
    _updateDosages(newDosages);
  }

  void removeDosage(int index) {
    final current = state.frequency;
    final currentDosages = current.map(
      everyDay: (f) => f.dosages,
      specificDays: (f) => f.dosages,
      interval: (f) => f.dosages,
    );

    final newDosages = List<Dosage>.from(currentDosages)..removeAt(index);
    _updateDosages(newDosages);
  }

  void updateDosage(int index, Dosage updatedDosage) {
    final current = state.frequency;
    final currentDosages = current.map(
      everyDay: (f) => f.dosages,
      specificDays: (f) => f.dosages,
      interval: (f) => f.dosages,
    );

    final newDosages = List<Dosage>.from(currentDosages);
    newDosages[index] = updatedDosage;
    _updateDosages(newDosages);
  }

  void _updateDosages(List<Dosage> newDosages) {
    final current = state.frequency;
    final updated = current.map(
      everyDay: (f) => f.copyWith(dosages: newDosages),
      specificDays: (f) => f.copyWith(dosages: newDosages),
      interval: (f) => f.copyWith(dosages: newDosages),
    );
    state = state.copyWith(frequency: updated);
  }

  String _calculateNextTime(String lastTime) {
    final parts = lastTime.split(':');
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);
    final nextHour = (hour + 2) % 24;
    return '${nextHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  }

  // Specific Days
  void updateSpecificWeekDays(List<int> newWeekDays) {
    state.frequency.mapOrNull(
      specificDays: (f) {
        state = state.copyWith(
          frequency: f.copyWith(weekDays: newWeekDays),
        );
      },
    );
  }

  // Interval
  void updateIntervalValue(int value) {
    state.frequency.mapOrNull(
      interval: (f) {
        state = state.copyWith(
          frequency: f.copyWith(intervalValue: value),
        );
      },
    );
  }

  void updateIntervalUnit(IntervalUnit unit) {
    state.frequency.mapOrNull(
      interval: (f) {
        state = state.copyWith(
          frequency: f.copyWith(unit: unit),
        );
      },
    );
  }

  // Step 4 fields
  void updateEndDate(DateTime? newEndDate) {
    state = state.copyWith(
      endDate: newEndDate != null ? Timestamp.fromDate(newEndDate) : null,
    );
  }

  void updateReminderMinutes(int minutes) {
    state = state.copyWith(reminderMinutesBefore: minutes);
  }

  void updateUseAlarm(bool useAlarm) {
    state = state.copyWith(useAlarm: useAlarm);
  }

  void updateFoodTiming(FoodTiming timing) {
    state = state.copyWith(foodTiming: timing);
  }

  void updateFoodTimingNotes(String? notes) {
    state = state.copyWith(foodTimingNotes: notes?.trim());
  }

  // Save
  Future<bool> saveMedication() async {
    try {
      // Get user profile
      final userProfile = await ref.read(currentUserProfileProvider.future);

      if (userProfile == null || userProfile.groupId == null) {
        throw StateError('User not authenticated or no group associated');
      }

      // Get repository
      final repo = ref.read(medicationRepositoryProvider);

      // Check if editing (has ID) or creating new
      if (state.id != null) {
        // UPDATE existing medication
        final medicationToUpdate = state.copyWith(groupId: userProfile.groupId!);
        await repo.updateMedication(medicationToUpdate);
      } else {
        // CREATE new medication
        final medicationToSave = state.copyWith(groupId: userProfile.groupId!);
        await repo.createMedication(medicationToSave);
      }

      return true;
    } catch (e) {
      print('Error saving medication: $e');
      return false;
    }
  }

  // Reset form
  void reset() {
    state = Medication(
      name: '',
      type: 'Pill',
      groupId: '',
      frequency: const Frequency.everyDay(dosages: []),
      isActive: true,
      createdAt: Timestamp.now(),
      startDate: Timestamp.now(),
      timeZone: 'UTC',
      endDate: null,
      reminderMinutesBefore: 15,
      useAlarm: false,
      foodTiming: FoodTiming.anytime,
      foodTimingNotes: null,
    );
  }
}
