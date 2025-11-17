// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'members_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$groupMembersHash() => r'cbaad11df256f98fb335d32509a3c3cb5ef4542e';

/// Provider que retorna stream de todos os membros do grupo atual
///
/// Atualiza automaticamente quando há mudanças no Firestore
///
/// Copied from [groupMembers].
@ProviderFor(groupMembers)
final groupMembersProvider =
    AutoDisposeStreamProvider<List<GroupMember>>.internal(
  groupMembers,
  name: r'groupMembersProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$groupMembersHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GroupMembersRef = AutoDisposeStreamProviderRef<List<GroupMember>>;
String _$currentUserMemberHash() => r'21465fb3a3dfd03331681f272fc0837d064abdb1';

/// Provider que retorna o GroupMember do utilizador atual
///
/// Útil para verificar permissions e access level
///
/// Copied from [currentUserMember].
@ProviderFor(currentUserMember)
final currentUserMemberProvider =
    AutoDisposeStreamProvider<GroupMember?>.internal(
  currentUserMember,
  name: r'currentUserMemberProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentUserMemberHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CurrentUserMemberRef = AutoDisposeStreamProviderRef<GroupMember?>;
String _$memberByUserIdHash() => r'2d53bd8e07384b1c41ab270d7800967d8731ff52';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// Provider que retorna um membro específico por userId
///
/// Usado para telas de detalhes de membro
///
/// Copied from [memberByUserId].
@ProviderFor(memberByUserId)
const memberByUserIdProvider = MemberByUserIdFamily();

/// Provider que retorna um membro específico por userId
///
/// Usado para telas de detalhes de membro
///
/// Copied from [memberByUserId].
class MemberByUserIdFamily extends Family<AsyncValue<GroupMember?>> {
  /// Provider que retorna um membro específico por userId
  ///
  /// Usado para telas de detalhes de membro
  ///
  /// Copied from [memberByUserId].
  const MemberByUserIdFamily();

  /// Provider que retorna um membro específico por userId
  ///
  /// Usado para telas de detalhes de membro
  ///
  /// Copied from [memberByUserId].
  MemberByUserIdProvider call(
    String userId,
  ) {
    return MemberByUserIdProvider(
      userId,
    );
  }

  @override
  MemberByUserIdProvider getProviderOverride(
    covariant MemberByUserIdProvider provider,
  ) {
    return call(
      provider.userId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'memberByUserIdProvider';
}

/// Provider que retorna um membro específico por userId
///
/// Usado para telas de detalhes de membro
///
/// Copied from [memberByUserId].
class MemberByUserIdProvider extends AutoDisposeStreamProvider<GroupMember?> {
  /// Provider que retorna um membro específico por userId
  ///
  /// Usado para telas de detalhes de membro
  ///
  /// Copied from [memberByUserId].
  MemberByUserIdProvider(
    String userId,
  ) : this._internal(
          (ref) => memberByUserId(
            ref as MemberByUserIdRef,
            userId,
          ),
          from: memberByUserIdProvider,
          name: r'memberByUserIdProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$memberByUserIdHash,
          dependencies: MemberByUserIdFamily._dependencies,
          allTransitiveDependencies:
              MemberByUserIdFamily._allTransitiveDependencies,
          userId: userId,
        );

  MemberByUserIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
  }) : super.internal();

  final String userId;

  @override
  Override overrideWith(
    Stream<GroupMember?> Function(MemberByUserIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: MemberByUserIdProvider._internal(
        (ref) => create(ref as MemberByUserIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<GroupMember?> createElement() {
    return _MemberByUserIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MemberByUserIdProvider && other.userId == userId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin MemberByUserIdRef on AutoDisposeStreamProviderRef<GroupMember?> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _MemberByUserIdProviderElement
    extends AutoDisposeStreamProviderElement<GroupMember?>
    with MemberByUserIdRef {
  _MemberByUserIdProviderElement(super.provider);

  @override
  String get userId => (origin as MemberByUserIdProvider).userId;
}

String _$groupAdminsHash() => r'058522b230686378e9a05b3bae408604e3e46cca';

/// Provider que busca lista de Admins do grupo
///
/// Copied from [groupAdmins].
@ProviderFor(groupAdmins)
final groupAdminsProvider =
    AutoDisposeFutureProvider<List<GroupMember>>.internal(
  groupAdmins,
  name: r'groupAdminsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$groupAdminsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GroupAdminsRef = AutoDisposeFutureProviderRef<List<GroupMember>>;
String _$memberCountHash() => r'5fab762d215af8834a15efc3101c24c7ea81bd9a';

/// Provider que busca contagem de membros
///
/// Copied from [memberCount].
@ProviderFor(memberCount)
final memberCountProvider = AutoDisposeFutureProvider<int>.internal(
  memberCount,
  name: r'memberCountProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$memberCountHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MemberCountRef = AutoDisposeFutureProviderRef<int>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
