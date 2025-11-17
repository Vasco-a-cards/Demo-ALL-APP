// lib/features/auth/presentation/providers/onboarding_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user_profile.dart';
import 'auth_provider.dart';

class OnboardingState {
  final Gender? gender;
  final String? name;
  final DateTime? dateOfBirth;
  final String? address;
  final String? phoneNumber;
  final int currentStep;
  
  const OnboardingState({
    this.gender,
    this.name,
    this.dateOfBirth,
    this.address,
    this.phoneNumber,
    this.currentStep = 0,
  });
  
  OnboardingState copyWith({
    Gender? gender,
    String? name,
    DateTime? dateOfBirth,
    String? address,
    String? phoneNumber,
    int? currentStep,
  }) {
    return OnboardingState(
      gender: gender ?? this.gender,
      name: name ?? this.name,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      address: address ?? this.address,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      currentStep: currentStep ?? this.currentStep,
    );
  }
  
  bool get isComplete =>
      gender != null &&
      name != null &&
      dateOfBirth != null &&
      address != null &&
      phoneNumber != null;
}

class OnboardingNotifier extends StateNotifier<OnboardingState> {
  final Ref _ref;
  
  OnboardingNotifier(this._ref) : super(const OnboardingState());
  
  void setGender(Gender gender) {
    state = state.copyWith(gender: gender, currentStep: 1);
  }
  
  void setProfileInfo({
    required String name,
    required DateTime dateOfBirth,
    required String address,
    required String phoneNumber,
  }) {
    state = state.copyWith(
      name: name,
      dateOfBirth: dateOfBirth,
      address: address,
      phoneNumber: phoneNumber,
      currentStep: 2,
    );
  }
  
  Future<void> completeProfile() async {
    if (!state.isComplete) return;
    
    final authState = _ref.read(authStateStreamProvider);
    final user = authState.value;
    
    if (user == null) return;
    
    final profile = UserProfile(
      uid: user.uid,
      email: user.email,
      name: state.name!,
      gender: state.gender!,
      dateOfBirth: state.dateOfBirth!,
      address: state.address!,
      phoneNumber: state.phoneNumber!,
      isProfileComplete: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    
    final repository = _ref.read(authRepositoryProvider);
    await repository.createUserProfile(profile);
  }
  
  void reset() {
    state = const OnboardingState();
  }
}

final onboardingProvider = StateNotifierProvider<OnboardingNotifier, OnboardingState>((ref) {
  return OnboardingNotifier(ref);
});