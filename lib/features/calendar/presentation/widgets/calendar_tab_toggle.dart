// lib/features/calendar/presentation/widgets/calendar_tab_toggle.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app/features/calendar/domain/entities/calendar_view_type.dart';
import 'package:app/features/calendar/presentation/providers/calendar_providers.dart';

class CalendarTabToggle extends ConsumerWidget {
  const CalendarTabToggle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentViewType = ref.watch(calendarViewTypeStateProvider);
    final primaryColor = Theme.of(context).primaryColor;

    return Container(
      margin: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F1FC), // Light blue background
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Expanded(
            child: _TabButton(
              label: 'Medication',
              isSelected: currentViewType == CalendarViewType.medication,
              color: primaryColor,
              onTap: () {
                ref
                    .read(calendarViewTypeStateProvider.notifier)
                    .setViewType(CalendarViewType.medication);
              },
            ),
          ),
          Expanded(
            child: _TabButton(
              label: 'Events',
              isSelected: currentViewType == CalendarViewType.events,
              color: primaryColor,
              onTap: () {
                ref
                    .read(calendarViewTypeStateProvider.notifier)
                    .setViewType(CalendarViewType.events);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color color;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.isSelected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF4A90E2) : Colors.transparent,
          borderRadius: BorderRadius.circular(26),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF4A90E2).withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [],
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : const Color(0xFF6B7280),
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
