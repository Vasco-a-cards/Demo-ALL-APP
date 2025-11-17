// lib/features/auth/presentation/providers/members_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/group_member.dart';
import 'auth_provider.dart';
import 'repository_providers.dart';
import 'usecase_providers.dart';

part 'members_provider.g.dart';

// ============================================================================
// STREAM PROVIDERS - Real-time member data
// ============================================================================

/// Provider que retorna stream de todos os membros do grupo atual
///
/// Atualiza automaticamente quando há mudanças no Firestore
@riverpod
Stream<List<GroupMember>> groupMembers(Ref ref) {
  final authUser = ref.watch(authStateStreamProvider).valueOrNull;

  if (authUser == null || authUser.groupId == null) {
    return Stream.value([]);
  }

  final memberRepository = ref.watch(groupMemberRepositoryProvider);
  return memberRepository.watchGroupMembers(authUser.groupId!);
}

/// Provider que retorna o GroupMember do utilizador atual
///
/// Útil para verificar permissions e access level
@riverpod
Stream<GroupMember?> currentUserMember(Ref ref) {
  final authUser = ref.watch(authStateStreamProvider).valueOrNull;

  if (authUser == null || authUser.groupId == null) {
    return Stream.value(null);
  }

  final memberRepository = ref.watch(groupMemberRepositoryProvider);
  return memberRepository.watchMember(authUser.groupId!, authUser.uid);
}

/// Provider que retorna um membro específico por userId
///
/// Usado para telas de detalhes de membro
@riverpod
Stream<GroupMember?> memberByUserId(Ref ref, String userId) {
  final authUser = ref.watch(authStateStreamProvider).valueOrNull;

  if (authUser == null || authUser.groupId == null) {
    return Stream.value(null);
  }

  final memberRepository = ref.watch(groupMemberRepositoryProvider);
  return memberRepository.watchMember(authUser.groupId!, userId);
}

// ============================================================================
// FUTURE PROVIDERS - One-time data fetches
// ============================================================================

/// Provider que busca lista de Admins do grupo
@riverpod
Future<List<GroupMember>> groupAdmins(Ref ref) async {
  final authUser = ref.watch(authStateStreamProvider).valueOrNull;

  if (authUser == null || authUser.groupId == null) {
    return [];
  }

  final memberRepository = ref.watch(groupMemberRepositoryProvider);
  final result = await memberRepository.getAdmins(authUser.groupId!);

  return result.fold(
    (failure) => [],
    (admins) => admins,
  );
}

/// Provider que busca contagem de membros
@riverpod
Future<int> memberCount(Ref ref) async {
  final authUser = ref.watch(authStateStreamProvider).valueOrNull;

  if (authUser == null || authUser.groupId == null) {
    return 0;
  }

  final memberRepository = ref.watch(groupMemberRepositoryProvider);
  final result = await memberRepository.getMemberCount(authUser.groupId!);

  return result.fold(
    (failure) => 0,
    (count) => count,
  );
}

// ============================================================================
// STATE NOTIFIER PROVIDERS - Member actions
// ============================================================================

/// State para gerir ações de membros (promover, remover, etc.)
class MemberActionsState {
  final bool isLoading;
  final String? error;
  final String? successMessage;

  const MemberActionsState({
    this.isLoading = false,
    this.error,
    this.successMessage,
  });

  MemberActionsState copyWith({
    bool? isLoading,
    String? error,
    String? successMessage,
  }) {
    return MemberActionsState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      successMessage: successMessage,
    );
  }
}

/// Notifier para gerir ações sobre membros
class MemberActionsNotifier extends StateNotifier<MemberActionsState> {
  final Ref _ref;

  MemberActionsNotifier(this._ref) : super(const MemberActionsState());

  /// Promover membro a Admin
  Future<void> promoteToAdmin({
    required String groupId,
    required String targetUserId,
    required String targetUserName,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final currentUser = _ref.read(authStateStreamProvider).valueOrNull;
    final currentMember = _ref.read(currentUserMemberProvider).valueOrNull;

    if (currentUser == null || currentMember == null) {
      state = state.copyWith(
        isLoading: false,
        error: 'Utilizador não autenticado',
      );
      return;
    }

    final promoteUseCase = _ref.read(promoteMemberToAdminProvider);
    final result = await promoteUseCase(
      groupId: groupId,
      targetUserId: targetUserId,
      promotedBy: currentUser.uid,
      promotedByName: currentMember.userName,
    );

    state = result.fold(
      (failure) => state.copyWith(
        isLoading: false,
        error: failure.message,
      ),
      (_) => state.copyWith(
        isLoading: false,
        successMessage: '$targetUserName promoted to Admin',
      ),
    );
  }

  /// Remover membro do grupo
  Future<void> removeMember({
    required String groupId,
    required String targetUserId,
    required String targetUserName,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final currentUser = _ref.read(authStateStreamProvider).valueOrNull;
    final currentMember = _ref.read(currentUserMemberProvider).valueOrNull;

    if (currentUser == null || currentMember == null) {
      state = state.copyWith(
        isLoading: false,
        error: 'Utilizador não autenticado',
      );
      return;
    }

    final removeUseCase = _ref.read(removeMemberFromGroupProvider);
    final result = await removeUseCase(
      groupId: groupId,
      targetUserId: targetUserId,
      removedBy: currentUser.uid,
      removedByName: currentMember.userName,
    );

    state = result.fold(
      (failure) => state.copyWith(
        isLoading: false,
        error: failure.message,
      ),
      (_) => state.copyWith(
        isLoading: false,
        successMessage: '$targetUserName removed from group',
      ),
    );
  }

  /// Transferir Super Admin
  Future<void> transferSuperAdmin({
    required String groupId,
    required String newSuperAdminId,
    required String newSuperAdminName,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final currentUser = _ref.read(authStateStreamProvider).valueOrNull;
    final currentMember = _ref.read(currentUserMemberProvider).valueOrNull;

    if (currentUser == null || currentMember == null) {
      state = state.copyWith(
        isLoading: false,
        error: 'Utilizador não autenticado',
      );
      return;
    }

    final transferUseCase = _ref.read(transferSuperAdminProvider);
    final result = await transferUseCase(
      groupId: groupId,
      currentSuperAdminId: currentUser.uid,
      newSuperAdminId: newSuperAdminId,
      currentSuperAdminName: currentMember.userName,
    );

    state = result.fold(
      (failure) => state.copyWith(
        isLoading: false,
        error: failure.message,
      ),
      (_) => state.copyWith(
        isLoading: false,
        successMessage: 'Ownership transferred to $newSuperAdminName',
      ),
    );
  }

  /// Atualizar permissões de membro
  Future<void> updatePermissions({
    required String groupId,
    required String targetUserId,
    required String targetUserName,
    required List<Permission> newPermissions,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final currentUser = _ref.read(authStateStreamProvider).valueOrNull;
    final currentMember = _ref.read(currentUserMemberProvider).valueOrNull;

    if (currentUser == null || currentMember == null) {
      state = state.copyWith(
        isLoading: false,
        error: 'Utilizador não autenticado',
      );
      return;
    }

    final updateUseCase = _ref.read(updateMemberPermissionsProvider);
    final result = await updateUseCase(
      groupId: groupId,
      targetUserId: targetUserId,
      newPermissions: newPermissions,
      updatedBy: currentUser.uid,
      updatedByName: currentMember.userName,
    );

    state = result.fold(
      (failure) => state.copyWith(
        isLoading: false,
        error: failure.message,
      ),
      (_) => state.copyWith(
        isLoading: false,
        successMessage: 'Permissions updated for $targetUserName',
      ),
    );
  }

  /// Limpar mensagens
  void clearMessages() {
    state = state.copyWith(error: null, successMessage: null);
  }
}

final memberActionsProvider =
    StateNotifierProvider<MemberActionsNotifier, MemberActionsState>((ref) {
  return MemberActionsNotifier(ref);
});
