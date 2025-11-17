// lib/features/auth/presentation/providers/group_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/group.dart';
import 'auth_provider.dart';
import 'usecase_providers.dart';

final currentGroupProvider = StreamProvider<Group?>((ref) {
  final authState = ref.watch(authStateStreamProvider);
  
  return authState.when(
    data: (user) {
      if (user == null || user.groupId == null) {
        return Stream.value(null);
      }
      
      final repository = ref.watch(authRepositoryProvider);
      return repository.watchGroup(user.groupId!);
    },
    loading: () => Stream.value(null),
    error: (_, __) => Stream.value(null),
  );
});

class GroupNotifier extends StateNotifier<AsyncValue<Group?>> {
  final Ref _ref;

  GroupNotifier(this._ref) : super(const AsyncValue.data(null));

  Future<void> createGroup({
    required String name,
    required String patientName,
  }) async {
    state = const AsyncValue.loading();

    // Obter dados do utilizador atual
    final authUser = _ref.read(authStateStreamProvider).valueOrNull;
    final userProfile = _ref.read(currentUserProfileProvider).valueOrNull;

    if (authUser == null || userProfile == null) {
      state = AsyncValue.error(
        'Utilizador não autenticado',
        StackTrace.current,
      );
      return;
    }

    // Usar o novo use case que cria grupo E adiciona criador como Super Admin
    final createGroupUseCase = _ref.read(createGroupAndAddCreatorProvider);
    final result = await createGroupUseCase(
      groupName: name,
      patientName: patientName,
      creatorUserId: authUser.uid,
      creatorName: userProfile.name,
      creatorEmail: userProfile.email,
      creatorRole: userProfile.role,
    );

    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (group) => AsyncValue.data(group),
    );
  }
  
  Future<void> fetchGroupByCode(String code) async {
    state = const AsyncValue.loading();
    
    final repository = _ref.read(authRepositoryProvider);
    final result = await repository.getGroupByCode(code);
    
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (group) {
        if (group == null) {
          return AsyncValue.error('Group not found', StackTrace.current);
        }
        return AsyncValue.data(group);
      },
    );
  }
  
  Future<void> joinGroup(String code) async {
    state = const AsyncValue.loading();

    // Obter dados do utilizador atual
    final authUser = _ref.read(authStateStreamProvider).valueOrNull;
    final userProfile = _ref.read(currentUserProfileProvider).valueOrNull;

    if (authUser == null || userProfile == null) {
      state = AsyncValue.error(
        'Utilizador não autenticado',
        StackTrace.current,
      );
      return;
    }

    // Usar o use case ValidateAndUseInvite
    final validateAndUseInviteUseCase = _ref.read(validateAndUseInviteProvider);
    final result = await validateAndUseInviteUseCase(
      code: code,
      userId: authUser.uid,
      userName: userProfile.name,
      userEmail: userProfile.email,
      role: userProfile.role,
    );

    state = await result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (inviteAndMember) async {
        // inviteAndMember é uma tupla (GroupInvite, GroupMember)
        final invite = inviteAndMember.$1;

        // Atualizar UserProfile.groupId
        final repository = _ref.read(authRepositoryProvider);
        final updateResult = await repository.updateGroupId(
          authUser.uid,
          invite.groupId,
        );

        return updateResult.fold(
          (failure) => AsyncValue.error(failure.message, StackTrace.current),
          (_) async {
            // Buscar o grupo para retornar
            final groupResult = await repository.getGroup(invite.groupId);
            return groupResult.fold(
              (failure) => AsyncValue.error(failure.message, StackTrace.current),
              (group) => AsyncValue.data(group),
            );
          },
        );
      },
    );
  }
  
  Future<void> leaveGroup() async {
    state = const AsyncValue.loading();
    
    final repository = _ref.read(authRepositoryProvider);
    final result = await repository.leaveGroup();
    
    state = result.fold(
      (failure) => AsyncValue.error(failure.message, StackTrace.current),
      (_) => const AsyncValue.data(null),
    );
  }
}

final groupNotifierProvider = StateNotifierProvider<GroupNotifier, AsyncValue<Group?>>((ref) {
  return GroupNotifier(ref);
});
