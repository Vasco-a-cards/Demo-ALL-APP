// lib/features/auth/domain/entities/auth_user.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_user.freezed.dart';

@freezed
class AuthUser with _$AuthUser {
  const AuthUser._();
  
  const factory AuthUser({
    required String uid,
    required String email,
    required bool emailVerified,
    String? groupId,
    String? displayName,
    String? photoUrl,
    String? phoneNumber,
    DateTime? createdAt,
    DateTime? lastSignIn,
    @Default(false) bool isDevMode, // Flag para modo dev
  }) = _AuthUser;
  
  bool get isComplete => emailVerified;
}