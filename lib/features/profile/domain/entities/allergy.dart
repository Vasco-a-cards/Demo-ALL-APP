// lib/features/profile/domain/entities/allergy.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'allergy.freezed.dart';
part 'allergy.g.dart';

/// Timestamp converter for Firestore
class TimestampConverter implements JsonConverter<DateTime, Timestamp> {
  const TimestampConverter();

  @override
  DateTime fromJson(Timestamp timestamp) => timestamp.toDate();

  @override
  Timestamp toJson(DateTime dateTime) => Timestamp.fromDate(dateTime);
}

/// Allergy Entity
///
/// Represents a patient's allergy or adverse reaction
@freezed
class Allergy with _$Allergy {
  const factory Allergy({
    @JsonKey(name: 'id') String? id,
    required String patientId,
    required String groupId,

    /// Name of the allergen (e.g., "Penicillin", "Peanuts", "Pollen")
    required String allergen,

    /// Type of allergy
    @Default(AllergyType.other) AllergyType allergyType,

    /// Severity level
    @Default(AllergySeverity.moderate) AllergySeverity severity,

    /// Description of the reaction
    String? reaction,

    /// Additional notes
    String? notes,

    /// When this allergy was first identified
    @TimestampConverter() DateTime? identifiedDate,

    /// Whether this allergy is currently active
    @Default(true) bool isActive,

    /// Created timestamp
    @TimestampConverter() DateTime? createdAt,

    /// Last updated timestamp
    @TimestampConverter() DateTime? updatedAt,
  }) = _Allergy;

  factory Allergy.fromJson(Map<String, dynamic> json) =>
      _$AllergyFromJson(json);
}

/// Extension to add helper methods
extension AllergyExtension on Allergy {
  /// Get color based on severity
  int get severityColor {
    return severity.colorValue;
  }

  /// Check if allergy is critical (life-threatening)
  bool get isCritical {
    return severity == AllergySeverity.lifeThreatening;
  }

  /// Get icon based on allergy type
  int get typeIcon {
    return allergyType.iconCodePoint;
  }
}

/// Types of allergies
enum AllergyType {
  @JsonValue('food')
  food,
  @JsonValue('medication')
  medication,
  @JsonValue('environmental')
  environmental,
  @JsonValue('other')
  other,
}

extension AllergyTypeExtension on AllergyType {
  String get label {
    switch (this) {
      case AllergyType.food:
        return 'Food';
      case AllergyType.medication:
        return 'Medication';
      case AllergyType.environmental:
        return 'Environmental';
      case AllergyType.other:
        return 'Other';
    }
  }

  int get colorValue {
    switch (this) {
      case AllergyType.food:
        return 0xFFFF6B6B; // Red
      case AllergyType.medication:
        return 0xFFEE5A6F; // Pink
      case AllergyType.environmental:
        return 0xFF4ECDC4; // Teal
      case AllergyType.other:
        return 0xFF95A5A6; // Gray
    }
  }

  // Material Icons code points
  int get iconCodePoint {
    switch (this) {
      case AllergyType.food:
        return 0xe56c; // restaurant
      case AllergyType.medication:
        return 0xe3bd; // local_pharmacy
      case AllergyType.environmental:
        return 0xe55f; // eco
      case AllergyType.other:
        return 0xe88e; // report_problem
    }
  }
}

/// Severity levels for allergies
enum AllergySeverity {
  @JsonValue('mild')
  mild,
  @JsonValue('moderate')
  moderate,
  @JsonValue('severe')
  severe,
  @JsonValue('life_threatening')
  lifeThreatening,
}

extension AllergySeverityExtension on AllergySeverity {
  String get label {
    switch (this) {
      case AllergySeverity.mild:
        return 'Mild';
      case AllergySeverity.moderate:
        return 'Moderate';
      case AllergySeverity.severe:
        return 'Severe';
      case AllergySeverity.lifeThreatening:
        return 'Life-Threatening';
    }
  }

  int get colorValue {
    switch (this) {
      case AllergySeverity.mild:
        return 0xFFFFC107; // Amber
      case AllergySeverity.moderate:
        return 0xFFFF9800; // Orange
      case AllergySeverity.severe:
        return 0xFFF44336; // Red
      case AllergySeverity.lifeThreatening:
        return 0xFFB71C1C; // Dark Red
    }
  }

  int get value {
    switch (this) {
      case AllergySeverity.mild:
        return 1;
      case AllergySeverity.moderate:
        return 2;
      case AllergySeverity.severe:
        return 3;
      case AllergySeverity.lifeThreatening:
        return 4;
    }
  }
}

/// Common allergens (for autocomplete/suggestions)
class CommonAllergens {
  static const List<String> food = [
    'Peanuts',
    'Tree Nuts',
    'Milk',
    'Eggs',
    'Wheat',
    'Soy',
    'Fish',
    'Shellfish',
    'Sesame',
  ];

  static const List<String> medication = [
    'Penicillin',
    'Aspirin',
    'Ibuprofen',
    'Codeine',
    'Sulfa Drugs',
    'Anticonvulsants',
    'Insulin',
    'Contrast Dye',
  ];

  static const List<String> environmental = [
    'Pollen',
    'Dust Mites',
    'Mold',
    'Pet Dander',
    'Latex',
    'Insect Stings',
    'Bee Venom',
  ];

  static const List<String> other = [
    'Fragrances',
    'Nickel',
    'Cosmetics',
    'Cleaning Products',
  ];

  static List<String> get all => [
        ...food,
        ...medication,
        ...environmental,
        ...other,
      ];
}
