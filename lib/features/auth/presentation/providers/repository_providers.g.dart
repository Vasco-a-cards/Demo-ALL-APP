// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repository_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$firestoreHash() => r'0e25e335c5657f593fc1baf3d9fd026e70bca7fa';

/// Provider para FirebaseFirestore instance
///
/// Útil para testes (pode ser overridden com FakeCloudFirestore)
///
/// Copied from [firestore].
@ProviderFor(firestore)
final firestoreProvider = AutoDisposeProvider<FirebaseFirestore>.internal(
  firestore,
  name: r'firestoreProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$firestoreHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FirestoreRef = AutoDisposeProviderRef<FirebaseFirestore>;
String _$groupMemberRepositoryHash() =>
    r'85f97531d84847e58d68a68bcd3150e80982682f';

/// Provider para GroupMemberRepository
///
/// Responsável por todas as operações de membros do grupo:
/// - CRUD de membros
/// - Gestão de permissões e access levels
/// - Validação de roles (ex: apenas 1 paciente por grupo)
/// - Transferência de Super Admin
///
/// Copied from [groupMemberRepository].
@ProviderFor(groupMemberRepository)
final groupMemberRepositoryProvider =
    AutoDisposeProvider<GroupMemberRepository>.internal(
  groupMemberRepository,
  name: r'groupMemberRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$groupMemberRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GroupMemberRepositoryRef
    = AutoDisposeProviderRef<GroupMemberRepository>;
String _$groupInviteRepositoryHash() =>
    r'2650147fc54f6cca634cff8f3ba71424fcb42c34';

/// Provider para GroupInviteRepository
///
/// Responsável por gestão de convites:
/// - Criação de convites com códigos únicos de 6 dígitos
/// - Validação de convites (ativo, não expirado, não maxed out)
/// - Gestão de usos e expiração
///
/// Copied from [groupInviteRepository].
@ProviderFor(groupInviteRepository)
final groupInviteRepositoryProvider =
    AutoDisposeProvider<GroupInviteRepository>.internal(
  groupInviteRepository,
  name: r'groupInviteRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$groupInviteRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GroupInviteRepositoryRef
    = AutoDisposeProviderRef<GroupInviteRepository>;
String _$activityLogRepositoryHash() =>
    r'00a044f1df5cb6a9c7019b5da4e78d5c4f98512d';

/// Provider para ActivityLogRepository
///
/// Responsável por audit trail do grupo:
/// - Registar todas as ações importantes
/// - Queries por tipo, utilizador, data
/// - Estatísticas e analytics
/// - Export para JSON
///
/// Copied from [activityLogRepository].
@ProviderFor(activityLogRepository)
final activityLogRepositoryProvider =
    AutoDisposeProvider<ActivityLogRepository>.internal(
  activityLogRepository,
  name: r'activityLogRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$activityLogRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ActivityLogRepositoryRef
    = AutoDisposeProviderRef<ActivityLogRepository>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
