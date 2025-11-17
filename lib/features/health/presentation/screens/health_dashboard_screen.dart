// lib/features/health/presentation/screens/health_dashboard_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:app/features/health/domain/entities/health_dashboard.dart' hide Icons;
import 'package:app/features/health/presentation/providers/health_providers.dart';
import 'package:app/features/health/presentation/widgets/health_metric_card.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';
import 'package:intl/intl.dart';

/// Main Health Dashboard Screen
///
/// Displays overview of all health assessments and allows access to questionnaires
class HealthDashboardScreen extends ConsumerWidget {
  const HealthDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateStreamProvider);
    final userProfile = ref.watch(currentUserProfileProvider);

    return authState.when(
      data: (user) {
        if (user == null) {
          return const Scaffold(
            body: Center(child: Text('Not authenticated')),
          );
        }

        return userProfile.when(
          data: (profile) {
            if (profile == null) {
              return const Scaffold(
                body: Center(child: Text('Profile not found')),
              );
            }

            return _HealthDashboardContent(userId: user.uid);
          },
          loading: () => const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
          error: (error, stack) => Scaffold(
            body: Center(child: Text('Error: $error')),
          ),
        );
      },
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) => Scaffold(
        body: Center(child: Text('Error: $error')),
      ),
    );
  }
}

class _HealthDashboardContent extends ConsumerWidget {
  final String userId;

  const _HealthDashboardContent({required this.userId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardAsync = ref.watch(healthDashboardProvider(userId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.read(dashboardRefresherProvider.notifier).refresh(userId);
            },
          ),
        ],
      ),
      body: dashboardAsync.when(
        data: (dashboard) {
          if (dashboard == null) {
            return EmptyHealthState(
              message: 'No health data available yet.\nStart by completing an assessment.',
              icon: Icons.medical_information_outlined,
              actionLabel: 'Take Assessment',
              onAction: () => _showAssessmentMenu(context),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              await ref.read(dashboardRefresherProvider.notifier).refresh(userId);
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Overall Status Banner
                  _buildOverallStatusBanner(context, dashboard),

                  const SizedBox(height: 16),

                  // Quick Actions
                  const HealthSectionHeader(
                    title: 'Assessments',
                    subtitle: 'Complete health evaluations',
                  ),
                  _buildQuickActions(context),

                  const SizedBox(height: 16),

                  // Recent Assessments
                  const HealthSectionHeader(
                    title: 'Recent Results',
                    subtitle: 'Latest assessment scores',
                  ),
                  _buildRecentAssessments(context, ref, dashboard),

                  const SizedBox(height: 16),

                  // Adherence Metrics (if available)
                  if (dashboard.medicationAdherence != null ||
                      dashboard.routineCompletion != null) ...[
                    const HealthSectionHeader(
                      title: 'Adherence',
                      subtitle: 'Medication and routine tracking',
                    ),
                    _buildAdherenceMetrics(dashboard),
                    const SizedBox(height: 16),
                  ],

                  // Statistics
                  _buildStatistics(dashboard),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text('Error loading dashboard: $error'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.invalidate(healthDashboardProvider);
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAssessmentMenu(context),
        icon: const Icon(Icons.add),
        label: const Text('New Assessment'),
        backgroundColor: const Color(0xFF5BA3E8),
      ),
    );
  }

  Widget _buildOverallStatusBanner(BuildContext context, HealthDashboard dashboard) {
    final status = dashboard.overallStatus;
    final color = Color(status.colorValue);

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: 0.2),
            color.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                _getStatusIcon(status),
                color: color,
                size: 32,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Overall Health Status',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      status.label,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (dashboard.concerningAreas.isNotEmpty) ...[
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 12),
            const Text(
              'Areas requiring attention:',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            ...dashboard.concerningAreas.take(3).map((area) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    children: [
                      Icon(Icons.warning_amber, size: 16, color: color),
                      const SizedBox(width: 8),
                      Text(
                        area,
                        style: const TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                )),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.data_usage, size: 14, color: Colors.grey[600]),
              const SizedBox(width: 6),
              Text(
                'Data completeness: ${dashboard.dataCompleteness.toStringAsFixed(0)}%',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[700],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.5,
        children: [
          CompactMetricCard(
            title: 'Depression\nScreening',
            value: 'GDS-5',
            icon: Icons.psychology,
            color: const Color(0xFF9C27B0),
            onTap: () => context.push('/health/gds5'),
          ),
          CompactMetricCard(
            title: 'Functional\nAbility',
            value: 'ADL',
            icon: Icons.accessibility_new,
            color: const Color(0xFF2196F3),
            onTap: () => context.push('/health/adl'),
          ),
          CompactMetricCard(
            title: 'Cognitive\nScreening',
            value: 'Mini-Cog',
            icon: Icons.psychology_alt,
            color: const Color(0xFF4CAF50),
            onTap: () => context.push('/health/mini-cog'),
          ),
          CompactMetricCard(
            title: 'Behavioral\nSymptoms',
            value: 'NPI-Q',
            icon: Icons.monitor_heart,
            color: const Color(0xFFFF9800),
            onTap: () => context.push('/health/npiq'),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentAssessments(
    BuildContext context,
    WidgetRef ref,
    HealthDashboard dashboard,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          if (dashboard.latestGds5 != null)
            HealthMetricCard(
              title: 'Depression (GDS-5)',
              subtitle: _formatDate(dashboard.latestGds5!.date),
              icon: Icons.psychology,
              iconColor: const Color(0xFF9C27B0),
              value: '${dashboard.latestGds5!.score}/5',
              interpretation: _getGds5Interpretation(dashboard.latestGds5!.score),
              statusColor: _getGds5Color(dashboard.latestGds5!.score),
              onTap: () => context.push('/health/gds5'),
            ),
          if (dashboard.latestAdl != null) ...[
            const SizedBox(height: 12),
            HealthMetricCard(
              title: 'Activities of Daily Living (ADL)',
              subtitle: _formatDate(dashboard.latestAdl!.date),
              icon: Icons.accessibility_new,
              iconColor: const Color(0xFF2196F3),
              value: '${dashboard.latestAdl!.score}/12',
              interpretation: _getAdlInterpretation(dashboard.latestAdl!.score),
              statusColor: _getAdlColor(dashboard.latestAdl!.score),
              onTap: () => context.push('/health/adl'),
            ),
          ],
          if (dashboard.latestMiniCog != null) ...[
            const SizedBox(height: 12),
            HealthMetricCard(
              title: 'Cognitive Function (Mini-Cog)',
              subtitle: _formatDate(dashboard.latestMiniCog!.date),
              icon: Icons.psychology_alt,
              iconColor: const Color(0xFF4CAF50),
              value: '${dashboard.latestMiniCog!.score}/5',
              interpretation: _getMiniCogInterpretation(dashboard.latestMiniCog!.score),
              statusColor: _getMiniCogColor(dashboard.latestMiniCog!.score),
              onTap: () => context.push('/health/mini-cog'),
            ),
          ],
          if (dashboard.latestNpiq != null) ...[
            const SizedBox(height: 12),
            HealthMetricCard(
              title: 'Behavioral Symptoms (NPI-Q)',
              subtitle: _formatDate(dashboard.latestNpiq!.date),
              icon: Icons.monitor_heart,
              iconColor: const Color(0xFFFF9800),
              value: '${dashboard.latestNpiq!.score}/36',
              interpretation: _getNpiqInterpretation(dashboard.latestNpiq!.score),
              statusColor: _getNpiqColor(dashboard.latestNpiq!.score),
              onTap: () => context.push('/health/npiq'),
            ),
          ],
          if (dashboard.latestGds5 == null &&
              dashboard.latestAdl == null &&
              dashboard.latestMiniCog == null &&
              dashboard.latestNpiq == null)
            const EmptyHealthState(
              message: 'No assessments completed yet',
              icon: Icons.assignment_outlined,
            ),
        ],
      ),
    );
  }

  Widget _buildAdherenceMetrics(HealthDashboard dashboard) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          if (dashboard.medicationAdherence != null)
            Expanded(
              child: CompactMetricCard(
                title: 'Medication (7d)',
                value: '${(dashboard.medicationAdherence!.last7Days * 100).toInt()}%',
                icon: Icons.medication,
                color: _getAdherenceColor(dashboard.medicationAdherence!.last7Days),
              ),
            ),
          if (dashboard.medicationAdherence != null &&
              dashboard.routineCompletion != null)
            const SizedBox(width: 12),
          if (dashboard.routineCompletion != null)
            Expanded(
              child: CompactMetricCard(
                title: 'Routines (7d)',
                value: '${(dashboard.routineCompletion!.last7Days * 100).toInt()}%',
                icon: Icons.schedule,
                color: _getAdherenceColor(dashboard.routineCompletion!.last7Days),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatistics(HealthDashboard dashboard) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Assessment Statistics',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              _buildStatRow('Total Assessments', '${dashboard.totalAssessments}'),
              const SizedBox(height: 8),
              _buildStatRow('This Month', '${dashboard.assessmentsThisMonth}'),
              if (dashboard.lastUpdated != null) ...[
                const SizedBox(height: 8),
                _buildStatRow(
                  'Last Updated',
                  _formatDate(dashboard.lastUpdated!),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[700],
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  void _showAssessmentMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Choose Assessment',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            _AssessmentMenuItem(
              title: 'GDS-5 Depression Screening',
              subtitle: '5 questions, ~2 minutes',
              icon: Icons.psychology,
              color: const Color(0xFF9C27B0),
              onTap: () {
                Navigator.pop(context);
                context.push('/health/gds5');
              },
            ),
            _AssessmentMenuItem(
              title: 'ADL Functional Assessment',
              subtitle: '6-8 activities, ~5 minutes',
              icon: Icons.accessibility_new,
              color: const Color(0xFF2196F3),
              onTap: () {
                Navigator.pop(context);
                context.push('/health/adl');
              },
            ),
            _AssessmentMenuItem(
              title: 'Mini-Cog Cognitive Test',
              subtitle: '3 steps, ~5 minutes',
              icon: Icons.psychology_alt,
              color: const Color(0xFF4CAF50),
              onTap: () {
                Navigator.pop(context);
                context.push('/health/mini-cog');
              },
            ),
            _AssessmentMenuItem(
              title: 'NPI-Q Behavioral Assessment',
              subtitle: '12 domains, ~10 minutes',
              icon: Icons.monitor_heart,
              color: const Color(0xFFFF9800),
              onTap: () {
                Navigator.pop(context);
                context.push('/health/npiq');
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  // Helper methods
  IconData _getStatusIcon(OverallHealthStatus status) {
    switch (status) {
      case OverallHealthStatus.good:
        return Icons.sentiment_very_satisfied;
      case OverallHealthStatus.fair:
        return Icons.sentiment_satisfied;
      case OverallHealthStatus.concerning:
        return Icons.sentiment_dissatisfied;
      case OverallHealthStatus.critical:
        return Icons.sentiment_very_dissatisfied;
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) return 'Today';
    if (difference.inDays == 1) return 'Yesterday';
    if (difference.inDays < 7) return '${difference.inDays} days ago';
    return DateFormat('MMM d, yyyy').format(date);
  }

  String _getGds5Interpretation(int score) {
    return score <= 1 ? 'Normal' : 'Elevated';
  }

  Color _getGds5Color(int score) {
    return score <= 1 ? Colors.green : Colors.orange;
  }

  String _getAdlInterpretation(int score) {
    if (score >= 10) return 'High independence';
    if (score >= 6) return 'Moderate independence';
    return 'Low independence';
  }

  Color _getAdlColor(int score) {
    if (score >= 10) return Colors.green;
    if (score >= 6) return Colors.orange;
    return Colors.red;
  }

  String _getMiniCogInterpretation(int score) {
    return score >= 3 ? 'Normal cognition' : 'Impairment detected';
  }

  Color _getMiniCogColor(int score) {
    return score >= 3 ? Colors.green : Colors.red;
  }

  String _getNpiqInterpretation(int score) {
    if (score == 0) return 'No symptoms';
    if (score <= 12) return 'Mild symptoms';
    if (score <= 24) return 'Moderate symptoms';
    return 'Severe symptoms';
  }

  Color _getNpiqColor(int score) {
    if (score == 0) return Colors.green;
    if (score <= 12) return Colors.amber;
    if (score <= 24) return Colors.orange;
    return Colors.red;
  }

  Color _getAdherenceColor(double adherence) {
    if (adherence >= 0.8) return Colors.green;
    if (adherence >= 0.6) return Colors.orange;
    return Colors.red;
  }
}

class _AssessmentMenuItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _AssessmentMenuItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
