// lib/features/profile/presentation/widgets/health_summary_card.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Health Summary Card Widget
///
/// Displays a summary of health metrics and provides navigation to the Health Dashboard
class HealthSummaryCard extends StatelessWidget {
  final String patientId;
  final Map<String, dynamic>? healthSummary;
  final bool isLoading;

  const HealthSummaryCard({
    super.key,
    required this.patientId,
    this.healthSummary,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => context.push('/health-dashboard/$patientId'),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF5BA3E8).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.health_and_safety,
                      color: Color(0xFF5BA3E8),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Health Dashboard',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'View assessments & metrics',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: Colors.grey[400],
                  ),
                ],
              ),
              if (isLoading) ...[
                const SizedBox(height: 16),
                const Center(
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ] else if (healthSummary != null) ...[
                const SizedBox(height: 16),
                const Divider(height: 1),
                const SizedBox(height: 12),
                _buildHealthMetrics(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHealthMetrics() {
    final mood = healthSummary?['latestMood'];
    final gds5 = healthSummary?['latestGds5'];
    final adl = healthSummary?['latestAdl'];
    final iadl = healthSummary?['latestIadl'];

    return Column(
      children: [
        if (mood != null) _buildMetricRow('Latest Mood', mood),
        if (gds5 != null) _buildMetricRow('GDS-5 Score', gds5),
        if (adl != null) _buildMetricRow('ADL Score', adl),
        if (iadl != null) _buildMetricRow('IADL Score', iadl),
        if (mood == null && gds5 == null && adl == null && iadl == null)
          const Text(
            'No recent assessments',
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey,
            ),
          ),
      ],
    );
  }

  Widget _buildMetricRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.grey,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
