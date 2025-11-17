// lib/features/auth/domain/entities/user_profile.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

enum Gender {
  male,
  female,
  other,
}

// Custom converter para aceitar valores case-insensitive
class GenderConverter implements JsonConverter<Gender?, String?> {
  const GenderConverter();

  @override
  Gender? fromJson(String? json) {
    if (json == null) return null;
    switch (json.toLowerCase()) {
      case 'male':
        return Gender.male;
      case 'female':
        return Gender.female;
      case 'other':
        return Gender.other;
      default:
        return null;
    }
  }

  @override
  String? toJson(Gender? gender) {
    return gender?.name.toLowerCase();
  }
}

// Custom converter para aceitar múltiplos formatos de data
class FlexibleDateTimeConverter implements JsonConverter<DateTime?, dynamic> {
  const FlexibleDateTimeConverter();

  @override
  DateTime? fromJson(dynamic json) {
    if (json == null) return null;

    // Se já é Timestamp do Firestore
    if (json is DateTime) return json;

    // Se é string
    if (json is String) {
      // Tentar formato DD/M/YYYY ou DD/MM/YYYY
      if (json.contains('/')) {
        try {
          final parts = json.split('/');
          if (parts.length == 3) {
            final day = int.parse(parts[0]);
            final month = int.parse(parts[1]);
            final year = int.parse(parts[2]);
            return DateTime(year, month, day);
          }
        } catch (_) {}
      }

      // Tentar parse ISO
      try {
        return DateTime.parse(json);
      } catch (_) {}
    }

    return null;
  }

  @override
  dynamic toJson(DateTime? dateTime) {
    return dateTime?.toIso8601String();
  }
}

enum UserRole {
  @JsonValue('patient') patient,
  @JsonValue('caregiver') caregiver,
  @JsonValue('family') family,
}

@freezed
class UserProfile with _$UserProfile {
  const UserProfile._();
  
  const factory UserProfile({
    String? id,
    @Default('') String uid,
    @Default('') String email,
    @Default('') String name,
    @GenderConverter() Gender? gender,
    @FlexibleDateTimeConverter() DateTime? dateOfBirth,
    @Default('') String address,
    @Default('') String phoneNumber,
    String? photoUrl,
    String? groupId,
    @Default(UserRole.patient) UserRole role,
    @Default(false) bool isProfileComplete,
    @Default(false) bool canConfirmMedication,
    @Default(true) bool notificationsEnabled,
    @FlexibleDateTimeConverter() DateTime? createdAt,
    @FlexibleDateTimeConverter() DateTime? updatedAt,
  }) = _UserProfile;
  
  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
      
  int get age {
    if (dateOfBirth == null) return 0;
    final now = DateTime.now();
    int age = now.year - dateOfBirth!.year;
    if (now.month < dateOfBirth!.month ||
        (now.month == dateOfBirth!.month && now.day < dateOfBirth!.day)) {
      age--;
    }
    return age;
  }
  
  bool get hasGroup => groupId != null && groupId!.isNotEmpty;
}
