// lib/features/auth/presentation/providers/auth_provider.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/entities/group.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../data/repositories/auth_repository_impl.dart';

// Provider do repositório
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    firebaseAuth: FirebaseAuth.instance,
    firestore: FirebaseFirestore.instance,
  );
});

// Stream do estado de autenticação
final authStateStreamProvider = StreamProvider<AuthUser?>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return authRepository.authStateChanges();
});

// Provider do perfil do usuário
final currentUserProfileProvider = StreamProvider<UserProfile?>((ref) {
  final authState = ref.watch(authStateStreamProvider);

  return authState.when(
    data: (user) {
      if (user == null) {
        return Stream.value(null);
      }

      final authRepository = ref.watch(authRepositoryProvider);
      return authRepository.watchUserProfile(user.uid);
    },
    loading: () => const Stream.empty(),
    error: (_, __) => Stream.value(null),
  );
});

// Provider do grupo do usuário
final currentGroupProvider = StreamProvider<Group?>((ref) {
  final userProfile = ref.watch(currentUserProfileProvider);

  return userProfile.when(
    data: (profile) {
      if (profile == null || profile.groupId == null || profile.groupId!.isEmpty) {
        return Stream.value(null);
      }

      final authRepository = ref.watch(authRepositoryProvider);
      return authRepository.watchGroup(profile.groupId!);
    },
    loading: () => const Stream.empty(),
    error: (_, __) => Stream.value(null),
  );
});

// State Notifier para ações de autenticação
class AuthNotifier extends StateNotifier<AsyncValue<void>> {
  final AuthRepository _repository;
  
  AuthNotifier(this._repository) : super(const AsyncValue.data(null));
  
  Future<void> signUp({
    required String email,
    required String password,
  }) async {
    state = const AsyncValue.loading();
    
    final result = await _repository.signUp(
      email: email,
      password: password,
    );
    
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (_) => const AsyncValue.data(null),
    );
  }
  
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    state = const AsyncValue.loading();
    
    final result = await _repository.signIn(
      email: email,
      password: password,
    );
    
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (_) => const AsyncValue.data(null),
    );
  }
  
  Future<void> signInWithGoogle() async {
    state = const AsyncValue.loading();
    
    final result = await _repository.signInWithGoogle();
    
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (_) => const AsyncValue.data(null),
    );
  }
  
  Future<void> signInWithApple() async {
    state = const AsyncValue.loading();
    
    final result = await _repository.signInWithApple();
    
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (_) => const AsyncValue.data(null),
    );
  }
  
  Future<void> resetPassword(String email) async {
    state = const AsyncValue.loading();
    
    final result = await _repository.resetPassword(email);
    
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (_) => const AsyncValue.data(null),
    );
  }
  
  Future<void> signOut() async {
    state = const AsyncValue.loading();
    
    final result = await _repository.signOut();
    
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (_) => const AsyncValue.data(null),
    );
  }
}

final authNotifierProvider = StateNotifierProvider<AuthNotifier, AsyncValue<void>>((ref) {
  return AuthNotifier(ref.watch(authRepositoryProvider));
});