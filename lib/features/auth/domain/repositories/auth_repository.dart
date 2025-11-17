// lib/features/auth/domain/repositories/auth_repository.dart

import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/auth_user.dart';
import '../entities/user_profile.dart';
import '../entities/group.dart';

abstract class AuthRepository {
  // Auth State
  Stream<AuthUser?> authStateChanges();
  Future<AuthUser?> getCurrentUser();
  
  // Authentication
  Future<Either<Failure, AuthUser>> signUp({
    required String email,
    required String password,
  });
  
  Future<Either<Failure, AuthUser>> signIn({
    required String email,
    required String password,
  });
  
  Future<Either<Failure, AuthUser>> signInWithGoogle();
  Future<Either<Failure, AuthUser>> signInWithApple();
  Future<Either<Failure, void>> signOut();
  
  // Email Verification
  Future<Either<Failure, void>> sendEmailVerification();
  Future<Either<Failure, bool>> checkEmailVerification();
  Future<Either<Failure, void>> bypassEmailVerification(); // Para desenvolvimento
  
  // Password
  Future<Either<Failure, void>> resetPassword(String email);
  Future<Either<Failure, void>> changePassword({
    required String currentPassword,
    required String newPassword,
  });
  
  // User Profile
  Future<Either<Failure, UserProfile?>> getUserProfile(String uid);
  Stream<UserProfile?> watchUserProfile(String uid);
  Future<Either<Failure, void>> createUserProfile(UserProfile profile);
  Future<Either<Failure, void>> updateUserProfile(UserProfile profile);
  
  // Group Management
  Future<Either<Failure, Group>> createGroup({
    required String name,
    required String patientName,
  });
  
  Future<Either<Failure, Group?>> getGroupByCode(String code);
  Future<Either<Failure, Group?>> getGroup(String groupId);
  Stream<Group?> watchGroup(String groupId);
  
  Future<Either<Failure, void>> joinGroup(String code);
  Future<Either<Failure, void>> leaveGroup();
  Future<Either<Failure, void>> updateGroupId(String uid, String groupId);

  // Dev Mode
  Future<Either<Failure, void>> setupDevModeData();
}