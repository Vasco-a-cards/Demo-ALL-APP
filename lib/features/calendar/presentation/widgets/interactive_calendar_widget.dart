// lib/features/calendar/presentation/widgets/interactive_calendar_widget.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:app/features/calendar/presentation/providers/calendar_providers.dart';

class InteractiveCalendarWidget extends ConsumerStatefulWidget {
  const InteractiveCalendarWidget({super.key});

  @override
  ConsumerState<InteractiveCalendarWidget> createState() =>
      _InteractiveCalendarWidgetState();
}

class _InteractiveCalendarWidgetState
    extends ConsumerState<InteractiveCalendarWidget> {
  @override
  Widget build(BuildContext context) {
    final focusedDay = ref.watch(focusedDateProvider);
    final selectedDay = ref.watch(selectedDateProvider);
    final calendarFormat = ref.watch(calendarFormatStateProvider);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: TableCalendar(
        firstDay: DateTime.utc(2020, 1, 1),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: focusedDay,
        calendarFormat: calendarFormat,

        // Enable horizontal swipe for day/week navigation
        // Vertical gestures handled by parent scroll view
        availableGestures: AvailableGestures.horizontalSwipe,

        // Called when user swipes to change week/month
        onPageChanged: (newFocusedDay) {
          ref.read(focusedDateProvider.notifier).setDate(newFocusedDay);
        },

        // Called when format changes (week <-> month)
        onFormatChanged: (format) {
          ref.read(calendarFormatStateProvider.notifier).setFormat(format);
        },

        // Determine which day appears selected
        selectedDayPredicate: (day) {
          return isSameDay(selectedDay, day);
        },

        // Called when user taps a day
        onDaySelected: (newSelectedDay, newFocusedDay) {
          ref.read(selectedDateProvider.notifier).setDate(newSelectedDay);
          ref.read(focusedDateProvider.notifier).setDate(newFocusedDay);
        },

        // Header styling
        headerStyle: const HeaderStyle(
          titleCentered: false,
          formatButtonVisible: false,
          titleTextStyle: TextStyle(
            color: Color(0xFF1F2937),
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
          leftChevronIcon: Icon(Icons.chevron_left, color: Color(0xFF6B7280)),
          rightChevronIcon: Icon(Icons.chevron_right, color: Color(0xFF6B7280)),
          headerPadding: EdgeInsets.symmetric(vertical: 8),
        ),

        // Days of week styling (Mon, Tue, Wed...)
        daysOfWeekStyle: const DaysOfWeekStyle(
          weekdayStyle: TextStyle(
            color: Color(0xFF6B7280),
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
          weekendStyle: TextStyle(
            color: Color(0xFF6B7280),
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),

        // Calendar cell styling
        calendarStyle: CalendarStyle(
          // Default day text
          defaultTextStyle: const TextStyle(
            color: Color(0xFF1F2937),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          weekendTextStyle: const TextStyle(
            color: Color(0xFF1F2937),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),

          // Outside month days
          outsideTextStyle: const TextStyle(
            color: Color(0xFFD1D5DB),
            fontSize: 16,
          ),

          // Today decoration (subtle light blue)
          todayDecoration: const BoxDecoration(
            color: Color(0xFFE8F1FC),
            shape: BoxShape.circle,
          ),
          todayTextStyle: const TextStyle(
            color: Color(0xFF4A90E2),
            fontWeight: FontWeight.w600,
          ),

          // Selected day decoration (blue pill like in screenshot)
          selectedDecoration: const BoxDecoration(
            color: Color(0xFF4A90E2),
            shape: BoxShape.circle,
          ),
          selectedTextStyle: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),

          // Marker decoration (for events on days)
          markerDecoration: BoxDecoration(
            color: const Color(0xFF4A90E2),
            borderRadius: BorderRadius.circular(2),  // Small rounded square
          ),
          markerSize: 6,
          markersMaxCount: 3,
          cellMargin: const EdgeInsets.all(4),
        ),

        // TODO: Add event markers
        // eventLoader: (day) {
        //   return ref.watch(eventsForDayProvider(day)).valueOrNull ?? [];
        // },
      ),
    );
  }
}
