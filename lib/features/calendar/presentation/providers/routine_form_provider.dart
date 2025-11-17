// lib/features/calendar/presentation/providers/routine_form_provider.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app/features/calendar/data/models/routine_model.dart';

class RoutineFormNotifier extends StateNotifier<Routine> {
  RoutineFormNotifier()
      : super(
          Routine(
            title: '',
            category: RoutineCategory.personalCare,
            groupId: '',
            patientId: '',
            frequency: const RoutineFrequency.everyDay(time: '09:00'),
            isActive: true,
            createdAt: Timestamp.now(),
            startDate: Timestamp.now(),
            timeZone: 'Europe/Lisbon',
            createdBy: '',
          ),
        );

  void initialize(Routine routine) {
    state = routine;
  }

  void updateTitle(String title) {
    state = state.copyWith(title: title);
  }

  void updateCategory(RoutineCategory category) {
    state = state.copyWith(category: category);
  }

  void updateFrequency(RoutineFrequency frequency) {
    state = state.copyWith(frequency: frequency);
  }

  void updateGoal(String? goal) {
    state = state.copyWith(goal: goal);
  }

  void updateParticipants(List<String> participants) {
    state = state.copyWith(participants: participants);
  }

  void updatePositiveReinforcement(String? reinforcement) {
    state = state.copyWith(positiveReinforcement: reinforcement);
  }

  void updateReminderMinutes(int minutes) {
    state = state.copyWith(reminderMinutesBefore: minutes);
  }

  void updateUseAlarm(bool useAlarm) {
    state = state.copyWith(useAlarm: useAlarm);
  }

  void updateGroupId(String groupId) {
    state = state.copyWith(groupId: groupId);
  }

  void updatePatientId(String patientId) {
    state = state.copyWith(patientId: patientId);
  }

  void updateCreatedBy(String userId) {
    state = state.copyWith(createdBy: userId);
  }

  void reset() {
    state = Routine(
      title: '',
      category: RoutineCategory.personalCare,
      groupId: state.groupId,
      patientId: state.patientId,
      frequency: const RoutineFrequency.everyDay(time: '09:00'),
      isActive: true,
      createdAt: Timestamp.now(),
      startDate: Timestamp.now(),
      timeZone: 'Europe/Lisbon',
      createdBy: state.createdBy,
    );
  }
}

// Provider instance
final routineFormProvider = StateNotifierProvider<RoutineFormNotifier, Routine>(
  (ref) => RoutineFormNotifier(),
);
