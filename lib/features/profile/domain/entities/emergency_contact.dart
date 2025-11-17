// lib/features/profile/domain/entities/emergency_contact.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'emergency_contact.freezed.dart';
part 'emergency_contact.g.dart';

/// Timestamp converter for Firestore
class TimestampConverter implements JsonConverter<DateTime, Timestamp> {
  const TimestampConverter();

  @override
  DateTime fromJson(Timestamp timestamp) => timestamp.toDate();

  @override
  Timestamp toJson(DateTime dateTime) => Timestamp.fromDate(dateTime);
}

/// Emergency Contact Entity
///
/// Represents an emergency contact for a patient
@freezed
class EmergencyContact with _$EmergencyContact {
  const factory EmergencyContact({
    @JsonKey(name: 'id') String? id,
    required String patientId,
    required String groupId,

    /// Contact's full name
    required String name,

    /// Relationship to patient (e.g., "Spouse", "Daughter", "Friend")
    required String relationship,

    /// Primary phone number
    required String phoneNumber,

    /// Alternative phone number
    String? alternativePhone,

    /// Email address
    String? email,

    /// Physical address
    String? address,

    /// Priority/order (1 = primary contact, 2 = secondary, etc.)
    @Default(1) int priority,

    /// Whether this contact can make medical decisions
    @Default(false) bool canMakeMedicalDecisions,

    /// Whether this contact lives with the patient
    @Default(false) bool livesWithPatient,

    /// Additional notes
    String? notes,

    /// Whether this contact is currently active
    @Default(true) bool isActive,

    /// Created timestamp
    @TimestampConverter() DateTime? createdAt,

    /// Last updated timestamp
    @TimestampConverter() DateTime? updatedAt,
  }) = _EmergencyContact;

  factory EmergencyContact.fromJson(Map<String, dynamic> json) =>
      _$EmergencyContactFromJson(json);
}

/// Extension to add helper methods
extension EmergencyContactExtension on EmergencyContact {
  /// Get display name with relationship
  String get displayName {
    return '$name ($relationship)';
  }

  /// Check if contact is primary (first priority)
  bool get isPrimary {
    return priority == 1;
  }

  /// Get priority label
  String get priorityLabel {
    switch (priority) {
      case 1:
        return 'Primary';
      case 2:
        return 'Secondary';
      case 3:
        return 'Tertiary';
      default:
        return 'Contact #$priority';
    }
  }

  /// Get color based on priority
  int get priorityColor {
    switch (priority) {
      case 1:
        return 0xFFF44336; // Red (most important)
      case 2:
        return 0xFFFF9800; // Orange
      case 3:
        return 0xFFFFC107; // Amber
      default:
        return 0xFF9E9E9E; // Gray
    }
  }

  /// Format phone number for display
  String get formattedPhone {
    // Simple formatting - can be enhanced based on locale
    final cleaned = phoneNumber.replaceAll(RegExp(r'\D'), '');
    if (cleaned.length == 9) {
      // Portuguese format: 912 345 678
      return '${cleaned.substring(0, 3)} ${cleaned.substring(3, 6)} ${cleaned.substring(6)}';
    }
    return phoneNumber;
  }

  /// Check if contact has complete information
  bool get isComplete {
    return name.isNotEmpty &&
        relationship.isNotEmpty &&
        phoneNumber.isNotEmpty;
  }
}

/// Common relationships (for autocomplete/suggestions)
class CommonRelationships {
  static const List<String> family = [
    'Spouse',
    'Partner',
    'Son',
    'Daughter',
    'Father',
    'Mother',
    'Brother',
    'Sister',
    'Grandson',
    'Granddaughter',
    'Nephew',
    'Niece',
  ];

  static const List<String> caregivers = [
    'Primary Caregiver',
    'Home Health Aide',
    'Nurse',
    'Case Manager',
    'Social Worker',
  ];

  static const List<String> other = [
    'Friend',
    'Neighbor',
    'Legal Guardian',
    'Power of Attorney',
    'Healthcare Proxy',
  ];

  static List<String> get all => [
        ...family,
        ...caregivers,
        ...other,
      ];
}

/// Priority levels for emergency contacts
enum ContactPriority {
  @JsonValue(1)
  primary,
  @JsonValue(2)
  secondary,
  @JsonValue(3)
  tertiary,
}

extension ContactPriorityExtension on ContactPriority {
  String get label {
    switch (this) {
      case ContactPriority.primary:
        return 'Primary Contact';
      case ContactPriority.secondary:
        return 'Secondary Contact';
      case ContactPriority.tertiary:
        return 'Tertiary Contact';
    }
  }

  int get value {
    switch (this) {
      case ContactPriority.primary:
        return 1;
      case ContactPriority.secondary:
        return 2;
      case ContactPriority.tertiary:
        return 3;
    }
  }

  int get colorValue {
    switch (this) {
      case ContactPriority.primary:
        return 0xFFF44336; // Red
      case ContactPriority.secondary:
        return 0xFFFF9800; // Orange
      case ContactPriority.tertiary:
        return 0xFFFFC107; // Amber
    }
  }
}
