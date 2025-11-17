// lib/features/calendar/presentation/screens/calendar_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app/features/calendar/presentation/widgets/calendar_header.dart';
import 'package:app/features/calendar/presentation/widgets/calendar_tab_toggle.dart';
import 'package:app/features/calendar/presentation/widgets/interactive_calendar_widget.dart';
import 'package:app/features/calendar/presentation/widgets/event_list_widget.dart';
import 'package:app/features/calendar/presentation/widgets/add_event_bottom_sheet.dart';

class CalendarScreen extends ConsumerWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // Light blue-gray background
      floatingActionButton: FloatingActionButton(
        onPressed: () => AddEventBottomSheet.show(context),
        backgroundColor: Theme.of(context).primaryColor,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: Column(
        children: [
          // Header with user name and group icon
          const CalendarHeader(),

          // Medication/Events toggle tabs
          const CalendarTabToggle(),

          // Interactive calendar with week/month view
          const InteractiveCalendarWidget(),

          // Divider
          Container(
            height: 1,
            color: const Color(0xFFE5E7EB),
          ),

          // List of events for selected day
          const Expanded(
            child: EventListWidget(),
          ),
        ],
      ),
    );
  }
}
