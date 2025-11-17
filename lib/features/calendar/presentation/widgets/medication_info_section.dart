// lib/features/calendar/presentation/widgets/medication_info_section.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app/features/calendar/data/models/medication_occurrence_model.dart';

class MedicationInfoSection extends StatelessWidget {
  final MedicationOccurrence occurrence;

  const MedicationInfoSection({
    super.key,
    required this.occurrence,
  });

  @override
  Widget build(BuildContext context) {
    final timeStr = DateFormat('HH:mm').format(occurrence.scheduledTime.toDate());
    final dateStr = DateFormat('dd MMM yyyy').format(occurrence.scheduledTime.toDate());

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.access_time, color: Colors.grey[700], size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  timeStr,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  dateStr,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF4A90E2).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '${occurrence.quantity.toInt()}x',
              style: const TextStyle(
                color: Color(0xFF4A90E2),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FoodTimingSection extends StatelessWidget {
  final FoodTiming foodTiming;
  final String? notes;

  const FoodTimingSection({
    super.key,
    required this.foodTiming,
    this.notes,
  });

  @override
  Widget build(BuildContext context) {
    if (foodTiming == FoodTiming.anytime) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(_getFoodTimingIcon(foodTiming),
              color: Colors.orange, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _getFoodTimingLabel(foodTiming),
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.orange,
                  ),
                ),
                if (notes != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    notes!,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getFoodTimingIcon(FoodTiming timing) {
    return switch (timing) {
      FoodTiming.withFood || FoodTiming.afterFood => Icons.restaurant,
      FoodTiming.beforeFood => Icons.schedule,
      FoodTiming.empty => Icons.no_meals,
      _ => Icons.info_outline,
    };
  }

  String _getFoodTimingLabel(FoodTiming timing) {
    return switch (timing) {
      FoodTiming.withFood => 'Com comida',
      FoodTiming.afterFood => 'Após refeição',
      FoodTiming.beforeFood => 'Antes de comer',
      FoodTiming.empty => 'Jejum',
      _ => '',
    };
  }
}
