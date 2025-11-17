// lib/features/calendar/presentation/widgets/event_list_widget.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:app/features/calendar/domain/entities/displayable_event.dart';
import 'package:app/features/calendar/presentation/providers/calendar_providers.dart';
import 'package:app/features/calendar/presentation/widgets/medication_card.dart';

class EventListWidget extends ConsumerWidget {
  const EventListWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventsAsync = ref.watch(filteredEventsForSelectedDayProvider);

    return eventsAsync.when(
      data: (events) {
        if (events.isEmpty) {
          return _buildEmptyState(context);
        }

        // Sort events by time
        events.sort(DisplayableEvent.compareByTime);

        // Group events by time slot
        final groupedEvents = _groupEventsByTime(events);

        return ListView.builder(
          padding: const EdgeInsets.only(top: 8, bottom: 24),
          itemCount: groupedEvents.length,
          itemBuilder: (context, index) {
            final timeSlot = groupedEvents.keys.elementAt(index);
            final eventsInSlot = groupedEvents[timeSlot]!;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Time header
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text(
                    timeSlot,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[700],
                    ),
                  ),
                ),

                // Events in this time slot
                ...eventsInSlot.map((event) => MedicationCard(event: event)),
              ],
            );
          },
        );
      },
      loading: () => const Center(
        child: CircularProgressIndicator(),
      ),
      error: (error, stack) => Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 48,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                'Error loading events',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                error.toString(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.event_busy,
              size: 64,
              color: Colors.grey[300],
            ),
            const SizedBox(height: 16),
            Text(
              'No events scheduled',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Enjoy your free time!',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Groups events by their time period (morning, afternoon, etc.)
  /// Returns a map of time label -> list of events
  Map<String, List<DisplayableEvent>> _groupEventsByTime(
    List<DisplayableEvent> events,
  ) {
    final Map<String, List<DisplayableEvent>> grouped = {};

    for (final event in events) {
      // Format: "8:30 AM" - clean time display
      final timeStr = DateFormat('h:mm a').format(event.startTime);

      // Use specific time as label
      if (!grouped.containsKey(timeStr)) {
        grouped[timeStr] = [];
      }
      grouped[timeStr]!.add(event);
    }

    // Sort events within each time slot by type:
    // 1. Medications first
    // 2. Then Appointments/Events
    // 3. Then Routines
    for (final timeSlot in grouped.keys) {
      grouped[timeSlot]!.sort((a, b) {
        final aType = _getTypePriority(a.type);
        final bType = _getTypePriority(b.type);

        if (aType != bType) {
          return aType.compareTo(bType);
        }

        // Within same type, sort alphabetically by title
        return a.title.compareTo(b.title);
      });
    }

    return grouped;
  }

  /// Returns priority for sorting (lower = appears first)
  int _getTypePriority(DisplayableEventType type) {
    return switch (type) {
      DisplayableEventType.medication => 1,
      DisplayableEventType.event => 2,
      DisplayableEventType.routine => 3,
    };
  }
}
