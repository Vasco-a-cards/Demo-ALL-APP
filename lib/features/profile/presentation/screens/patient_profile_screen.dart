// lib/features/profile/presentation/screens/patient_profile_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:app/features/auth/presentation/providers/auth_provider.dart';
import 'package:app/features/profile/presentation/widgets/health_summary_card.dart';
import 'package:app/features/profile/presentation/widgets/medical_conditions_widget.dart';
import 'package:app/features/profile/presentation/widgets/allergies_widget.dart';
import 'package:app/features/profile/presentation/widgets/emergency_contacts_widget.dart';
import 'package:app/features/profile/presentation/widgets/medication_summary_widget.dart';

/// Patient Profile Screen
///
/// Displays comprehensive medical profile including:
/// - Health Dashboard Summary (links to assessments)
/// - Medical Conditions
/// - Allergies
/// - Emergency Contacts
/// - Medication Summary
class PatientProfileScreen extends ConsumerWidget {
  final String? patientId;

  const PatientProfileScreen({
    super.key,
    this.patientId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Get current user if patientId not provided
    final authUser = ref.watch(authStateStreamProvider);
    final effectivePatientId = patientId ?? authUser.value?.uid ?? '';

    if (effectivePatientId.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Patient Profile'),
        ),
        body: const Center(
          child: Text('No patient ID available'),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          'Medical Profile',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1F2937),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              // TODO: Navigate to profile settings
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Profile settings - To be implemented'),
                ),
              );
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // Refresh all data
          ref.invalidate(authStateStreamProvider);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Header
                _buildProfileHeader(context, ref, effectivePatientId),
                const SizedBox(height: 24),

                // Health Dashboard Summary Card
                HealthSummaryCard(
                  patientId: effectivePatientId,
                  // TODO: Pass actual health summary data
                  healthSummary: null,
                  isLoading: false,
                ),
                const SizedBox(height: 16),

                // Medication Summary
                MedicationSummaryWidget(
                  patientId: effectivePatientId,
                  // TODO: Pass actual medication data from medication repository
                  activeMedicationsCount: null,
                  upcomingDosesCount: null,
                  lastTakenMedication: null,
                  isLoading: false,
                ),
                const SizedBox(height: 16),

                // Medical Conditions
                MedicalConditionsWidget(
                  patientId: effectivePatientId,
                ),
                const SizedBox(height: 16),

                // Allergies
                AllergiesWidget(
                  patientId: effectivePatientId,
                ),
                const SizedBox(height: 16),

                // Emergency Contacts
                EmergencyContactsWidget(
                  patientId: effectivePatientId,
                ),
                const SizedBox(height: 24),

                // Quick Actions Section
                _buildQuickActions(context, effectivePatientId),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(
    BuildContext context,
    WidgetRef ref,
    String patientId,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF5BA3E8),
            const Color(0xFF5BA3E8).withValues(alpha: 0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5BA3E8).withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.person,
              size: 32,
              color: Color(0xFF5BA3E8),
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Medical Records',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Complete medical profile & history',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, String patientId) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildActionChip(
              context,
              icon: Icons.health_and_safety,
              label: 'Health Dashboard',
              onTap: () => context.push('/health-dashboard/$patientId'),
            ),
            _buildActionChip(
              context,
              icon: Icons.calendar_today,
              label: 'Calendar',
              onTap: () => context.push('/calendar'),
            ),
            _buildActionChip(
              context,
              icon: Icons.medical_services,
              label: 'Medications',
              onTap: () => context.push('/medications/$patientId'),
            ),
            _buildActionChip(
              context,
              icon: Icons.assessment,
              label: 'Assessments',
              onTap: () => context.push('/health-dashboard/$patientId'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionChip(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: const Color(0xFF5BA3E8),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1F2937),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
