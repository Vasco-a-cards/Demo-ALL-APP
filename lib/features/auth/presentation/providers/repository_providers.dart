// lib/features/auth/presentation/providers/repository_providers.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/activity_log_repository_impl.dart';
import '../../data/repositories/group_invite_repository_impl.dart';
import '../../data/repositories/group_member_repository_impl.dart';
import '../../domain/repositories/activity_log_repository.dart';
import '../../domain/repositories/group_invite_repository.dart';
import '../../domain/repositories/group_member_repository.dart';

part 'repository_providers.g.dart';

// ============================================================================
// FIRESTORE INSTANCE
// ============================================================================

/// Provider para FirebaseFirestore instance
///
/// Útil para testes (pode ser overridden com FakeCloudFirestore)
@riverpod
FirebaseFirestore firestore(Ref ref) {
  return FirebaseFirestore.instance;
}

// ============================================================================
// REPOSITORY PROVIDERS
// ============================================================================

/// Provider para GroupMemberRepository
///
/// Responsável por todas as operações de membros do grupo:
/// - CRUD de membros
/// - Gestão de permissões e access levels
/// - Validação de roles (ex: apenas 1 paciente por grupo)
/// - Transferência de Super Admin
@riverpod
GroupMemberRepository groupMemberRepository(Ref ref) {
  final firestore = ref.watch(firestoreProvider);
  return GroupMemberRepositoryImpl(firestore: firestore);
}

/// Provider para GroupInviteRepository
///
/// Responsável por gestão de convites:
/// - Criação de convites com códigos únicos de 6 dígitos
/// - Validação de convites (ativo, não expirado, não maxed out)
/// - Gestão de usos e expiração
@riverpod
GroupInviteRepository groupInviteRepository(Ref ref) {
  final firestore = ref.watch(firestoreProvider);
  return GroupInviteRepositoryImpl(firestore: firestore);
}

/// Provider para ActivityLogRepository
///
/// Responsável por audit trail do grupo:
/// - Registar todas as ações importantes
/// - Queries por tipo, utilizador, data
/// - Estatísticas e analytics
/// - Export para JSON
@riverpod
ActivityLogRepository activityLogRepository(Ref ref) {
  final firestore = ref.watch(firestoreProvider);
  return ActivityLogRepositoryImpl(firestore: firestore);
}
