// lib/features/auth/data/repositories/auth_repository_impl.dart

import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:flutter/foundation.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/entities/group.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;
  final GoogleSignIn _googleSignIn;
  
  // Configuração para desenvolvimento
  static const bool _isDevelopment = kDebugMode;
  static const bool _skipEmailVerification = _isDevelopment;
  
  AuthRepositoryImpl({
    required FirebaseAuth firebaseAuth,
    required FirebaseFirestore firestore,
    GoogleSignIn? googleSignIn,
  }) : _firebaseAuth = firebaseAuth,
       _firestore = firestore,
       _googleSignIn = googleSignIn ?? GoogleSignIn.instance;
       
  // Collections
  CollectionReference get _usersCollection => _firestore.collection('users');
  CollectionReference get _groupsCollection => _firestore.collection('groups');
  
  // Helper para converter Firebase User para AuthUser
  Future<AuthUser> _mapFirebaseUser(User user) async {
    // Buscar groupId do Firestore
    String? groupId;
    try {
      final doc = await _usersCollection.doc(user.uid).get();
      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>?;
        groupId = data?['groupId'] as String?;
      }
    } catch (_) {
      // Ignora erro ao buscar groupId
    }
    
    return AuthUser(
      uid: user.uid,
      email: user.email ?? '',
      emailVerified: user.emailVerified || _skipEmailVerification,
      displayName: user.displayName,
      photoUrl: user.photoURL,
      phoneNumber: user.phoneNumber,
      groupId: groupId,
      createdAt: user.metadata.creationTime,
      lastSignIn: user.metadata.lastSignInTime,
      isDevMode: _isDevelopment,
    );
  }
  
  @override
  Stream<AuthUser?> authStateChanges() {
    return _firebaseAuth.authStateChanges().asyncMap((user) async {
      if (user == null) return null;
      return await _mapFirebaseUser(user);
    });
  }
  
  @override
  Future<AuthUser?> getCurrentUser() async {
    final user = _firebaseAuth.currentUser;
    if (user == null) return null;
    return await _mapFirebaseUser(user);
  }
  
  @override
  Future<Either<Failure, AuthUser>> signUp({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      if (credential.user == null) {
        return Left(ServerFailure('Failed to create user'));
      }
      
      // Enviar email de verificação (apenas em produção)
      if (!_skipEmailVerification) {
        await credential.user!.sendEmailVerification();
      }

      // Criar documento do usuário no Firestore
      await _usersCollection.doc(credential.user!.uid).set({
        'uid': credential.user!.uid,
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
        'isProfileComplete': false,
      });

      // Setup dev mode data automaticamente
      if (_isDevelopment) {
        debugPrint('🔧 Setting up dev mode data...');
        await setupDevModeData();
      }

      final authUser = await _mapFirebaseUser(credential.user!);
      return Right(authUser);
    } on FirebaseAuthException catch (e) {
      return Left(_handleAuthException(e));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, AuthUser>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      if (credential.user == null) {
        return Left(ServerFailure('Failed to sign in'));
      }
      
      final authUser = await _mapFirebaseUser(credential.user!);
      return Right(authUser);
    } on FirebaseAuthException catch (e) {
      return Left(_handleAuthException(e));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, AuthUser>> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.authenticate();
      
      if (googleUser == null) {
        return Left(ServerFailure('Google sign in cancelled'));
      }
      
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      
      final credential = GoogleAuthProvider.credential(
        //accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      
      final userCredential = await _firebaseAuth.signInWithCredential(credential);
      
      if (userCredential.user == null) {
        return Left(ServerFailure('Failed to sign in with Google'));
      }
      
      // Verificar se é primeiro login
      if (userCredential.additionalUserInfo?.isNewUser ?? false) {
        await _createUserDocument(userCredential.user!);
      }
      
      final authUser = await _mapFirebaseUser(userCredential.user!);
      return Right(authUser);
    } on FirebaseAuthException catch (e) {
      return Left(_handleAuthException(e));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, AuthUser>> signInWithApple() async {
    try {
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      
      final oauthCredential = OAuthProvider("apple.com").credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );
      
      final userCredential = await _firebaseAuth.signInWithCredential(oauthCredential);
      
      if (userCredential.user == null) {
        return Left(ServerFailure('Failed to sign in with Apple'));
      }
      
      // Verificar se é primeiro login
      if (userCredential.additionalUserInfo?.isNewUser ?? false) {
        await _createUserDocument(userCredential.user!);
      }
      
      final authUser = await _mapFirebaseUser(userCredential.user!);
      return Right(authUser);
    } on FirebaseAuthException catch (e) {
      return Left(_handleAuthException(e));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await Future.wait([
        _firebaseAuth.signOut(),
        _googleSignIn.signOut(),
      ]);
      return Right(null);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, void>> sendEmailVerification() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        return Left(PermissionFailure('User not logged in'));
      }
      
      if (user.emailVerified) {
        return Right(null);
      }
      
      await user.sendEmailVerification();
      return Right(null);
    } on FirebaseAuthException catch (e) {
      return Left(_handleAuthException(e));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, bool>> checkEmailVerification() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        return Left(PermissionFailure('User not logged in'));
      }
      
      // Em desenvolvimento, sempre retorna verificado
      if (_skipEmailVerification) {
        return Right(true);
      }
      
      await user.reload();
      final refreshedUser = _firebaseAuth.currentUser;
      
      return Right(refreshedUser?.emailVerified ?? false);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, void>> bypassEmailVerification() async {
    try {
      if (!_isDevelopment) {
        return Left(PermissionFailure('Only available in development mode'));
      }
      
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        return Left(PermissionFailure('User not logged in'));
      }
      
      // Atualizar flag no Firestore
      await _usersCollection.doc(user.uid).update({
        'emailVerifiedBypass': true,
        'bypassedAt': FieldValue.serverTimestamp(),
      });
      
      return Right(null);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, void>> resetPassword(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return Right(null);
    } on FirebaseAuthException catch (e) {
      return Left(_handleAuthException(e));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, void>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        return Left(PermissionFailure('User not logged in'));
      }
      
      // Re-autenticar o usuário
      final credential = EmailAuthProvider.credential(
        email: user.email!,
        password: currentPassword,
      );
      
      await user.reauthenticateWithCredential(credential);
      await user.updatePassword(newPassword);
      
      return Right(null);
    } on FirebaseAuthException catch (e) {
      return Left(_handleAuthException(e));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, UserProfile?>> getUserProfile(String uid) async {
    try {
      final doc = await _usersCollection.doc(uid).get();
      
      if (!doc.exists) {
        return Right(null);
      }
      
      final data = doc.data() as Map<String, dynamic>;
      return Right(UserProfile.fromJson({
        'id': doc.id,
        ...data,
      }));
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get profile', e.code));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Stream<UserProfile?> watchUserProfile(String uid) {
    debugPrint('📡 Starting to watch user profile for uid: $uid');
    return _usersCollection.doc(uid).snapshots().map((snapshot) {
      debugPrint('📡 Profile snapshot received - exists: ${snapshot.exists}');
      if (!snapshot.exists) {
        debugPrint('📡 Profile document does not exist');
        return null;
      }

      final data = snapshot.data() as Map<String, dynamic>;
      debugPrint('📡 Profile data: $data');
      try {
        final profile = UserProfile.fromJson({
          'id': snapshot.id,
          ...data,
        });
        debugPrint('✅ Profile loaded: ${profile.name}, hasGroup: ${profile.hasGroup}');
        return profile;
      } catch (e, stack) {
        debugPrint('❌ Error parsing profile: $e');
        debugPrint('Stack: $stack');
        rethrow;
      }
    }).handleError((error) {
      debugPrint('❌ Error watching user profile: $error');
      return null;
    });
  }
  
  @override
  Future<Either<Failure, void>> createUserProfile(UserProfile profile) async {
    try {
      await _usersCollection.doc(profile.uid).set(profile.toJson());
      return Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to create profile', e.code));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, void>> updateUserProfile(UserProfile profile) async {
    try {
      await _usersCollection.doc(profile.uid).update({
        ...profile.toJson(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      return Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to update profile', e.code));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, Group>> createGroup({
    required String name,
    required String patientName,
  }) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        return Left(PermissionFailure('User not logged in'));
      }
      
      // Gerar código único de 6 dígitos
      final code = _generateGroupCode();
      
      final group = Group(
        name: name,
        code: code,
        ownerId: user.uid,
        superAdminId: user.uid,
        memberIds: [user.uid],
        adminIds: [user.uid],
        settings: {
          'patientName': patientName,
        },
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      
      // Criar grupo no Firestore
      final docRef = await _groupsCollection.add(group.toJson());
      
      // Atualizar usuário com groupId
      await _updateUserGroupId(user.uid, docRef.id);
      
      return Right(group.copyWith(id: docRef.id));
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to create group', e.code));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, Group?>> getGroupByCode(String code) async {
    try {
      final querySnapshot = await _groupsCollection
          .where('code', isEqualTo: code)
          .limit(1)
          .get();
      
      if (querySnapshot.docs.isEmpty) {
        return Right(null);
      }
      
      final doc = querySnapshot.docs.first;
      return Right(Group.fromJson({
        'id': doc.id,
        ...doc.data() as Map<String, dynamic>,
      }));
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get group', e.code));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, Group?>> getGroup(String groupId) async {
    try {
      final doc = await _groupsCollection.doc(groupId).get();
      
      if (!doc.exists) {
        return Right(null);
      }
      
      return Right(Group.fromJson({
        'id': doc.id,
        ...doc.data() as Map<String, dynamic>,
      }));
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to get group', e.code));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Stream<Group?> watchGroup(String groupId) {
    return _groupsCollection.doc(groupId).snapshots().map((snapshot) {
      if (!snapshot.exists) return null;
      
      return Group.fromJson({
        'id': snapshot.id,
        ...snapshot.data() as Map<String, dynamic>,
      });
    });
  }
  
  @override
  Future<Either<Failure, void>> joinGroup(String code) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        return Left(PermissionFailure('User not logged in'));
      }
      
      // Buscar grupo pelo código
      final groupResult = await getGroupByCode(code);
      
      return groupResult.fold(
        (failure) => Left(failure),
        (group) async {
          if (group == null) {
            return Left(NotFoundFailure('Group not found'));
          }
          
          // Adicionar usuário ao grupo
          await _groupsCollection.doc(group.id).update({
            'memberIds': FieldValue.arrayUnion([user.uid]),
            'updatedAt': FieldValue.serverTimestamp(),
          });
          
          // Atualizar usuário com groupId
          await _updateUserGroupId(user.uid, group.id!);
          
          return Right(null);
        },
      );
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to join group', e.code));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, void>> leaveGroup() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        return Left(PermissionFailure('User not logged in'));
      }
      
      // Buscar groupId do usuário
      final profileResult = await getUserProfile(user.uid);
      
      return profileResult.fold(
        (failure) => Left(failure),
        (profile) async {
          if (profile == null || profile.groupId == null) {
            return Left(NotFoundFailure('User not in a group'));
          }
          
          // Remover usuário do grupo
          await _groupsCollection.doc(profile.groupId).update({
            'memberIds': FieldValue.arrayRemove([user.uid]),
            'adminIds': FieldValue.arrayRemove([user.uid]),
            'updatedAt': FieldValue.serverTimestamp(),
          });
          
          // Remover groupId do usuário
          await _usersCollection.doc(user.uid).update({
            'groupId': FieldValue.delete(),
            'updatedAt': FieldValue.serverTimestamp(),
          });
          
          return Right(null);
        },
      );
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to leave group', e.code));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, void>> updateGroupId(String uid, String groupId) async {
    try {
      await _updateUserGroupId(uid, groupId);
      return Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to update group', e.code));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> setupDevModeData() async {
    try {
      if (!_isDevelopment) {
        return Left(PermissionFailure('Only available in development mode'));
      }

      final user = _firebaseAuth.currentUser;
      if (user == null) {
        return Left(PermissionFailure('User not logged in'));
      }

      // 1. Criar perfil completo do usuário
      final profile = UserProfile(
        uid: user.uid,
        email: user.email ?? 'dev@test.com',
        name: 'Dev User',
        gender: Gender.other,
        dateOfBirth: DateTime(1990, 1, 1),
        address: 'Test Address, 123',
        phoneNumber: '+351 912 345 678',
        role: UserRole.caregiver,
        isProfileComplete: true,
        canConfirmMedication: true,
        notificationsEnabled: true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await _usersCollection.doc(user.uid).set(
        profile.toJson(),
        SetOptions(merge: true),
      );

      // 2. Criar grupo de teste
      final groupCode = 'DEV${_generateGroupCode().substring(0, 3)}';
      final group = Group(
        name: 'Test Group',
        code: groupCode,
        ownerId: user.uid,
        superAdminId: user.uid,
        memberIds: [user.uid],
        adminIds: [user.uid],
        settings: {
          'patientName': 'Test Patient',
          'isDevGroup': true,
        },
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      final groupDoc = await _groupsCollection.add(group.toJson());

      // 3. Criar GroupMember para o utilizador como Super Admin
      final groupMember = {
        'groupId': groupDoc.id,
        'userId': user.uid,
        'userName': 'Dev User',
        'userEmail': user.email ?? 'dev@test.com',
        'role': 'caregiver',
        'accessLevel': 'superAdmin',
        'permissions': <String>[], // Super Admin tem todas as permissões
        'joinedAt': FieldValue.serverTimestamp(),
        'lastActive': FieldValue.serverTimestamp(),
        'isActive': true,
      };

      await _groupsCollection
          .doc(groupDoc.id)
          .collection('members')
          .doc(user.uid)
          .set(groupMember);

      // 4. Atualizar usuário com groupId
      await _updateUserGroupId(user.uid, groupDoc.id);

      debugPrint('✅ Dev mode data setup complete!');
      debugPrint('Group code: $groupCode');
      debugPrint('Group ID: ${groupDoc.id}');
      debugPrint('User is Super Admin with all permissions');

      return Right(null);
    } on FirebaseException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to setup dev data', e.code));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  // Métodos auxiliares privados
  Future<void> _createUserDocument(User user) async {
    await _usersCollection.doc(user.uid).set({
      'uid': user.uid,
      'email': user.email,
      'displayName': user.displayName,
      'photoUrl': user.photoURL,
      'createdAt': FieldValue.serverTimestamp(),
      'isProfileComplete': false,
    }, SetOptions(merge: true));
  }
  
  Future<void> _updateUserGroupId(String uid, String groupId) async {
    await _usersCollection.doc(uid).update({
      'groupId': groupId,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
  
  String _generateGroupCode() {
    final random = Random();
    return List.generate(6, (_) => random.nextInt(10)).join();
  }
  
  Failure _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'weak-password':
        return ValidationFailure('The password provided is too weak');
      case 'email-already-in-use':
        return ValidationFailure('An account already exists for that email');
      case 'invalid-email':
        return ValidationFailure('Invalid email address');
      case 'user-disabled':
        return PermissionFailure('This account has been disabled');
      case 'user-not-found':
        return NotFoundFailure('No user found with this email');
      case 'wrong-password':
        return ValidationFailure('Incorrect password');
      case 'too-many-requests':
        return ServerFailure('Too many attempts. Please try again later');
      case 'network-request-failed':
        return NetworkFailure('Network error. Please check your connection');
      default:
        return ServerFailure(e.message ?? 'Authentication failed', e.code);
    }
  }
}