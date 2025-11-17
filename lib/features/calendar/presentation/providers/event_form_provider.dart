// lib/features/calendar/presentation/providers/event_form_provider.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app/features/calendar/data/models/event_model.dart';

class EventFormNotifier extends StateNotifier<Event> {
  EventFormNotifier()
      : super(
          Event(
            title: '',
            category: EventCategory.medicalCare,
            groupId: '',
            frequency: const EventFrequency.everyDay(time: '09:00'),
            isActive: true,
            createdAt: Timestamp.now(),
            timeZone: 'Europe/Lisbon',
            createdBy: '',
          ),
        );

  void initialize(Event event) {
    state = event;
  }

  void updateTitle(String title) {
    state = state.copyWith(title: title);
  }

  void updateCategory(EventCategory category) {
    state = state.copyWith(category: category);
  }

  void updateFrequency(EventFrequency frequency) {
    state = state.copyWith(frequency: frequency);
  }

  void updateDescription(String? description) {
    state = state.copyWith(description: description);
  }

  void updateLocation(String? location) {
    state = state.copyWith(location: location);
  }

  void updateParticipants(List<String> participants) {
    state = state.copyWith(participants: participants);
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

  void updateCreatedBy(String userId) {
    state = state.copyWith(createdBy: userId);
  }

  void reset() {
    state = Event(
      title: '',
      category: EventCategory.medicalCare,
      groupId: state.groupId,
      frequency: const EventFrequency.everyDay(time: '09:00'),
      isActive: true,
      createdAt: Timestamp.now(),
      timeZone: 'Europe/Lisbon',
      createdBy: state.createdBy,
    );
  }
}

// Provider instance
final eventFormProvider = StateNotifierProvider<EventFormNotifier, Event>(
  (ref) => EventFormNotifier(),
);
