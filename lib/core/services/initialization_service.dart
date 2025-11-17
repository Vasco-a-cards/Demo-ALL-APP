// lib/core/services/initialization_service.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:app/core/errors/failures.dart';
import 'package:app/features/auth/data/repositories/auth_repository_impl.dart';
import '../config/environment.dart';

class InitializationService {
  static Future<void> initialize() async {
    try {
      // Inicializar Firebase
      await Firebase.initializeApp();
      
      // Configurar emulators em desenvolvimento
      if (Environment.isDevelopment && !kIsWeb) {
        await _configureEmulators();
        await _initializeDevUser();
      }
      
      Environment.log('App initialized successfully');
      Environment.log('Development mode: ${Environment.isDevelopment}');
      
    } catch (e) {
      Environment.log('Failed to initialize app: $e');
      rethrow;
    }
  }


  static Future<void> _initializeDevUser() async {
    if (!Environment.isDevelopment) return;

    const devEmail = 'dev@test.com';
    const devPassword = 'password123';

    Environment.log('DEV MODE: Checking for dev user...');

    final authRepository = AuthRepositoryImpl(
      firebaseAuth: FirebaseAuth.instance,
      firestore: FirebaseFirestore.instance,
    );

    // 1. Tentar fazer signIn
    final signInResult = await authRepository.signIn(
      email: devEmail,
      password: devPassword,
    );

    await signInResult.fold(
      // 2. Se o signIn falhar...
      (failure) async {
        if (failure is NotFoundFailure) {
          Environment.log('Dev user not found. Creating a new one...');
          final signUpResult = await authRepository.signUp(
            email: devEmail,
            password: devPassword,
          );

          signUpResult.fold(
            (signUpFailure) => Environment.log('❌ Failed to create dev user: $signUpFailure'),
            (_) => Environment.log('✅ Dev user, profile, and group created successfully!'),
          );
        } else {
          Environment.log('❌ Failed to sign in dev user: $failure');
        }
      },
      // 3. Se o signIn for bem-sucedido, verificar os dados
      (authUser) async {
        Environment.log('✅ Dev user signed in successfully. Verifying data...');

        final profileResult = await authRepository.getUserProfile(authUser.uid);
        
        profileResult.fold(
          (failure) {
            Environment.log('❌ Could not get dev user profile: $failure');
          },
          (profile) {
            // Se o perfil não existir, for incompleto, ou não tiver grupo,
            // executa a função de setup para corrigir o ambiente.
            if (profile == null || !profile.isProfileComplete || !profile.hasGroup) {
              Environment.log('Incomplete data found for dev user. Running setup...');
              authRepository.setupDevModeData();
              Environment.log('✅ Dev data setup complete.');
            } else {
              Environment.log('✅ Dev user data is complete and valid.');
            }
          },
        );
      },
    );
  }



  
  static Future<void> _configureEmulators() async {
    try {
      // Configurar emulators locais para desenvolvimento
      final host = defaultTargetPlatform == TargetPlatform.android ? '10.0.2.2' : 'localhost';

      // Auth emulator
      await FirebaseAuth.instance.useAuthEmulator(host, 9099);

      // Firestore emulator
      FirebaseFirestore.instance.useFirestoreEmulator(host, 8080);

      // Functions emulator
      FirebaseFunctions.instance.useFunctionsEmulator(host, 5001);

      Environment.log('Firebase emulators configured (Auth, Firestore, Functions)');
    } catch (e) {
      Environment.log('Failed to configure emulators: $e');
    }
  }
}