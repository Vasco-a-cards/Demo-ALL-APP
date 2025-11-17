// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$firebaseAssessmentDatasourceHash() =>
    r'cb60027f3e02bd0080c3fac2d3c3ecf1624f2f09';

/// Firebase Assessment Datasource Provider
///
/// Copied from [firebaseAssessmentDatasource].
@ProviderFor(firebaseAssessmentDatasource)
final firebaseAssessmentDatasourceProvider =
    AutoDisposeProvider<FirebaseAssessmentDatasource>.internal(
  firebaseAssessmentDatasource,
  name: r'firebaseAssessmentDatasourceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$firebaseAssessmentDatasourceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FirebaseAssessmentDatasourceRef
    = AutoDisposeProviderRef<FirebaseAssessmentDatasource>;
String _$firebaseMoodDatasourceHash() =>
    r'd53c3df1d4996ee2a1cc967eb0bd7eadc7caf967';

/// Firebase Mood Datasource Provider (reused from home feature)
///
/// Copied from [firebaseMoodDatasource].
@ProviderFor(firebaseMoodDatasource)
final firebaseMoodDatasourceProvider =
    AutoDisposeProvider<FirebaseMoodDatasource>.internal(
  firebaseMoodDatasource,
  name: r'firebaseMoodDatasourceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$firebaseMoodDatasourceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FirebaseMoodDatasourceRef
    = AutoDisposeProviderRef<FirebaseMoodDatasource>;
String _$healthRepositoryHash() => r'f7096981dc85ab8486d4b4c1c72703809aa37891';

/// Health Repository Provider
///
/// Copied from [healthRepository].
@ProviderFor(healthRepository)
final healthRepositoryProvider = AutoDisposeProvider<HealthRepository>.internal(
  healthRepository,
  name: r'healthRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$healthRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef HealthRepositoryRef = AutoDisposeProviderRef<HealthRepository>;
String _$gds5HistoryHash() => r'c1e8d4aeb53cb934e6144339124ad6d27d721950';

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

/// Stream GDS-5 history for a user
///
/// Copied from [gds5History].
@ProviderFor(gds5History)
const gds5HistoryProvider = Gds5HistoryFamily();

/// Stream GDS-5 history for a user
///
/// Copied from [gds5History].
class Gds5HistoryFamily extends Family<AsyncValue<List<Gds5Assessment>>> {
  /// Stream GDS-5 history for a user
  ///
  /// Copied from [gds5History].
  const Gds5HistoryFamily();

  /// Stream GDS-5 history for a user
  ///
  /// Copied from [gds5History].
  Gds5HistoryProvider call(
    String userId,
  ) {
    return Gds5HistoryProvider(
      userId,
    );
  }

  @override
  Gds5HistoryProvider getProviderOverride(
    covariant Gds5HistoryProvider provider,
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
  String? get name => r'gds5HistoryProvider';
}

/// Stream GDS-5 history for a user
///
/// Copied from [gds5History].
class Gds5HistoryProvider
    extends AutoDisposeStreamProvider<List<Gds5Assessment>> {
  /// Stream GDS-5 history for a user
  ///
  /// Copied from [gds5History].
  Gds5HistoryProvider(
    String userId,
  ) : this._internal(
          (ref) => gds5History(
            ref as Gds5HistoryRef,
            userId,
          ),
          from: gds5HistoryProvider,
          name: r'gds5HistoryProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$gds5HistoryHash,
          dependencies: Gds5HistoryFamily._dependencies,
          allTransitiveDependencies:
              Gds5HistoryFamily._allTransitiveDependencies,
          userId: userId,
        );

  Gds5HistoryProvider._internal(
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
    Stream<List<Gds5Assessment>> Function(Gds5HistoryRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: Gds5HistoryProvider._internal(
        (ref) => create(ref as Gds5HistoryRef),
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
  AutoDisposeStreamProviderElement<List<Gds5Assessment>> createElement() {
    return _Gds5HistoryProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is Gds5HistoryProvider && other.userId == userId;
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
mixin Gds5HistoryRef on AutoDisposeStreamProviderRef<List<Gds5Assessment>> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _Gds5HistoryProviderElement
    extends AutoDisposeStreamProviderElement<List<Gds5Assessment>>
    with Gds5HistoryRef {
  _Gds5HistoryProviderElement(super.provider);

  @override
  String get userId => (origin as Gds5HistoryProvider).userId;
}

String _$latestGds5Hash() => r'0b7a3dedb0a4cd4005d2b12a0da91e4ee05d77d0';

/// Get latest GDS-5 assessment for a user
///
/// Copied from [latestGds5].
@ProviderFor(latestGds5)
const latestGds5Provider = LatestGds5Family();

/// Get latest GDS-5 assessment for a user
///
/// Copied from [latestGds5].
class LatestGds5Family extends Family<AsyncValue<Gds5Assessment?>> {
  /// Get latest GDS-5 assessment for a user
  ///
  /// Copied from [latestGds5].
  const LatestGds5Family();

  /// Get latest GDS-5 assessment for a user
  ///
  /// Copied from [latestGds5].
  LatestGds5Provider call(
    String userId,
  ) {
    return LatestGds5Provider(
      userId,
    );
  }

  @override
  LatestGds5Provider getProviderOverride(
    covariant LatestGds5Provider provider,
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
  String? get name => r'latestGds5Provider';
}

/// Get latest GDS-5 assessment for a user
///
/// Copied from [latestGds5].
class LatestGds5Provider extends AutoDisposeFutureProvider<Gds5Assessment?> {
  /// Get latest GDS-5 assessment for a user
  ///
  /// Copied from [latestGds5].
  LatestGds5Provider(
    String userId,
  ) : this._internal(
          (ref) => latestGds5(
            ref as LatestGds5Ref,
            userId,
          ),
          from: latestGds5Provider,
          name: r'latestGds5Provider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$latestGds5Hash,
          dependencies: LatestGds5Family._dependencies,
          allTransitiveDependencies:
              LatestGds5Family._allTransitiveDependencies,
          userId: userId,
        );

  LatestGds5Provider._internal(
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
    FutureOr<Gds5Assessment?> Function(LatestGds5Ref provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: LatestGds5Provider._internal(
        (ref) => create(ref as LatestGds5Ref),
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
  AutoDisposeFutureProviderElement<Gds5Assessment?> createElement() {
    return _LatestGds5ProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is LatestGds5Provider && other.userId == userId;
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
mixin LatestGds5Ref on AutoDisposeFutureProviderRef<Gds5Assessment?> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _LatestGds5ProviderElement
    extends AutoDisposeFutureProviderElement<Gds5Assessment?>
    with LatestGds5Ref {
  _LatestGds5ProviderElement(super.provider);

  @override
  String get userId => (origin as LatestGds5Provider).userId;
}

String _$adlHistoryHash() => r'4c580dbb84ad0e39cf3f0968340c20e98af5c799';

/// Stream ADL history for a user
///
/// Copied from [adlHistory].
@ProviderFor(adlHistory)
const adlHistoryProvider = AdlHistoryFamily();

/// Stream ADL history for a user
///
/// Copied from [adlHistory].
class AdlHistoryFamily extends Family<AsyncValue<List<AdlAssessment>>> {
  /// Stream ADL history for a user
  ///
  /// Copied from [adlHistory].
  const AdlHistoryFamily();

  /// Stream ADL history for a user
  ///
  /// Copied from [adlHistory].
  AdlHistoryProvider call(
    String userId,
    AdlType type,
  ) {
    return AdlHistoryProvider(
      userId,
      type,
    );
  }

  @override
  AdlHistoryProvider getProviderOverride(
    covariant AdlHistoryProvider provider,
  ) {
    return call(
      provider.userId,
      provider.type,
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
  String? get name => r'adlHistoryProvider';
}

/// Stream ADL history for a user
///
/// Copied from [adlHistory].
class AdlHistoryProvider
    extends AutoDisposeStreamProvider<List<AdlAssessment>> {
  /// Stream ADL history for a user
  ///
  /// Copied from [adlHistory].
  AdlHistoryProvider(
    String userId,
    AdlType type,
  ) : this._internal(
          (ref) => adlHistory(
            ref as AdlHistoryRef,
            userId,
            type,
          ),
          from: adlHistoryProvider,
          name: r'adlHistoryProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$adlHistoryHash,
          dependencies: AdlHistoryFamily._dependencies,
          allTransitiveDependencies:
              AdlHistoryFamily._allTransitiveDependencies,
          userId: userId,
          type: type,
        );

  AdlHistoryProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
    required this.type,
  }) : super.internal();

  final String userId;
  final AdlType type;

  @override
  Override overrideWith(
    Stream<List<AdlAssessment>> Function(AdlHistoryRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AdlHistoryProvider._internal(
        (ref) => create(ref as AdlHistoryRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
        type: type,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<List<AdlAssessment>> createElement() {
    return _AdlHistoryProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AdlHistoryProvider &&
        other.userId == userId &&
        other.type == type;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);
    hash = _SystemHash.combine(hash, type.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AdlHistoryRef on AutoDisposeStreamProviderRef<List<AdlAssessment>> {
  /// The parameter `userId` of this provider.
  String get userId;

  /// The parameter `type` of this provider.
  AdlType get type;
}

class _AdlHistoryProviderElement
    extends AutoDisposeStreamProviderElement<List<AdlAssessment>>
    with AdlHistoryRef {
  _AdlHistoryProviderElement(super.provider);

  @override
  String get userId => (origin as AdlHistoryProvider).userId;
  @override
  AdlType get type => (origin as AdlHistoryProvider).type;
}

String _$latestAdlHash() => r'b87e658f954074de94b079130ce437215b35d334';

/// Get latest ADL assessment for a user
///
/// Copied from [latestAdl].
@ProviderFor(latestAdl)
const latestAdlProvider = LatestAdlFamily();

/// Get latest ADL assessment for a user
///
/// Copied from [latestAdl].
class LatestAdlFamily extends Family<AsyncValue<AdlAssessment?>> {
  /// Get latest ADL assessment for a user
  ///
  /// Copied from [latestAdl].
  const LatestAdlFamily();

  /// Get latest ADL assessment for a user
  ///
  /// Copied from [latestAdl].
  LatestAdlProvider call(
    String userId,
    AdlType type,
  ) {
    return LatestAdlProvider(
      userId,
      type,
    );
  }

  @override
  LatestAdlProvider getProviderOverride(
    covariant LatestAdlProvider provider,
  ) {
    return call(
      provider.userId,
      provider.type,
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
  String? get name => r'latestAdlProvider';
}

/// Get latest ADL assessment for a user
///
/// Copied from [latestAdl].
class LatestAdlProvider extends AutoDisposeFutureProvider<AdlAssessment?> {
  /// Get latest ADL assessment for a user
  ///
  /// Copied from [latestAdl].
  LatestAdlProvider(
    String userId,
    AdlType type,
  ) : this._internal(
          (ref) => latestAdl(
            ref as LatestAdlRef,
            userId,
            type,
          ),
          from: latestAdlProvider,
          name: r'latestAdlProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$latestAdlHash,
          dependencies: LatestAdlFamily._dependencies,
          allTransitiveDependencies: LatestAdlFamily._allTransitiveDependencies,
          userId: userId,
          type: type,
        );

  LatestAdlProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
    required this.type,
  }) : super.internal();

  final String userId;
  final AdlType type;

  @override
  Override overrideWith(
    FutureOr<AdlAssessment?> Function(LatestAdlRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: LatestAdlProvider._internal(
        (ref) => create(ref as LatestAdlRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
        type: type,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<AdlAssessment?> createElement() {
    return _LatestAdlProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is LatestAdlProvider &&
        other.userId == userId &&
        other.type == type;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);
    hash = _SystemHash.combine(hash, type.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin LatestAdlRef on AutoDisposeFutureProviderRef<AdlAssessment?> {
  /// The parameter `userId` of this provider.
  String get userId;

  /// The parameter `type` of this provider.
  AdlType get type;
}

class _LatestAdlProviderElement
    extends AutoDisposeFutureProviderElement<AdlAssessment?> with LatestAdlRef {
  _LatestAdlProviderElement(super.provider);

  @override
  String get userId => (origin as LatestAdlProvider).userId;
  @override
  AdlType get type => (origin as LatestAdlProvider).type;
}

String _$miniCogHistoryHash() => r'15a5c61ef0723e11a40d7e4f6455e392d19d1518';

/// Stream Mini-Cog history for a user
///
/// Copied from [miniCogHistory].
@ProviderFor(miniCogHistory)
const miniCogHistoryProvider = MiniCogHistoryFamily();

/// Stream Mini-Cog history for a user
///
/// Copied from [miniCogHistory].
class MiniCogHistoryFamily extends Family<AsyncValue<List<MiniCogAssessment>>> {
  /// Stream Mini-Cog history for a user
  ///
  /// Copied from [miniCogHistory].
  const MiniCogHistoryFamily();

  /// Stream Mini-Cog history for a user
  ///
  /// Copied from [miniCogHistory].
  MiniCogHistoryProvider call(
    String userId,
  ) {
    return MiniCogHistoryProvider(
      userId,
    );
  }

  @override
  MiniCogHistoryProvider getProviderOverride(
    covariant MiniCogHistoryProvider provider,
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
  String? get name => r'miniCogHistoryProvider';
}

/// Stream Mini-Cog history for a user
///
/// Copied from [miniCogHistory].
class MiniCogHistoryProvider
    extends AutoDisposeStreamProvider<List<MiniCogAssessment>> {
  /// Stream Mini-Cog history for a user
  ///
  /// Copied from [miniCogHistory].
  MiniCogHistoryProvider(
    String userId,
  ) : this._internal(
          (ref) => miniCogHistory(
            ref as MiniCogHistoryRef,
            userId,
          ),
          from: miniCogHistoryProvider,
          name: r'miniCogHistoryProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$miniCogHistoryHash,
          dependencies: MiniCogHistoryFamily._dependencies,
          allTransitiveDependencies:
              MiniCogHistoryFamily._allTransitiveDependencies,
          userId: userId,
        );

  MiniCogHistoryProvider._internal(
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
    Stream<List<MiniCogAssessment>> Function(MiniCogHistoryRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: MiniCogHistoryProvider._internal(
        (ref) => create(ref as MiniCogHistoryRef),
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
  AutoDisposeStreamProviderElement<List<MiniCogAssessment>> createElement() {
    return _MiniCogHistoryProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MiniCogHistoryProvider && other.userId == userId;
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
mixin MiniCogHistoryRef
    on AutoDisposeStreamProviderRef<List<MiniCogAssessment>> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _MiniCogHistoryProviderElement
    extends AutoDisposeStreamProviderElement<List<MiniCogAssessment>>
    with MiniCogHistoryRef {
  _MiniCogHistoryProviderElement(super.provider);

  @override
  String get userId => (origin as MiniCogHistoryProvider).userId;
}

String _$latestMiniCogHash() => r'a04879b4c351a250eea9f62bde5f12e9672aed70';

/// Get latest Mini-Cog assessment for a user
///
/// Copied from [latestMiniCog].
@ProviderFor(latestMiniCog)
const latestMiniCogProvider = LatestMiniCogFamily();

/// Get latest Mini-Cog assessment for a user
///
/// Copied from [latestMiniCog].
class LatestMiniCogFamily extends Family<AsyncValue<MiniCogAssessment?>> {
  /// Get latest Mini-Cog assessment for a user
  ///
  /// Copied from [latestMiniCog].
  const LatestMiniCogFamily();

  /// Get latest Mini-Cog assessment for a user
  ///
  /// Copied from [latestMiniCog].
  LatestMiniCogProvider call(
    String userId,
  ) {
    return LatestMiniCogProvider(
      userId,
    );
  }

  @override
  LatestMiniCogProvider getProviderOverride(
    covariant LatestMiniCogProvider provider,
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
  String? get name => r'latestMiniCogProvider';
}

/// Get latest Mini-Cog assessment for a user
///
/// Copied from [latestMiniCog].
class LatestMiniCogProvider
    extends AutoDisposeFutureProvider<MiniCogAssessment?> {
  /// Get latest Mini-Cog assessment for a user
  ///
  /// Copied from [latestMiniCog].
  LatestMiniCogProvider(
    String userId,
  ) : this._internal(
          (ref) => latestMiniCog(
            ref as LatestMiniCogRef,
            userId,
          ),
          from: latestMiniCogProvider,
          name: r'latestMiniCogProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$latestMiniCogHash,
          dependencies: LatestMiniCogFamily._dependencies,
          allTransitiveDependencies:
              LatestMiniCogFamily._allTransitiveDependencies,
          userId: userId,
        );

  LatestMiniCogProvider._internal(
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
    FutureOr<MiniCogAssessment?> Function(LatestMiniCogRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: LatestMiniCogProvider._internal(
        (ref) => create(ref as LatestMiniCogRef),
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
  AutoDisposeFutureProviderElement<MiniCogAssessment?> createElement() {
    return _LatestMiniCogProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is LatestMiniCogProvider && other.userId == userId;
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
mixin LatestMiniCogRef on AutoDisposeFutureProviderRef<MiniCogAssessment?> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _LatestMiniCogProviderElement
    extends AutoDisposeFutureProviderElement<MiniCogAssessment?>
    with LatestMiniCogRef {
  _LatestMiniCogProviderElement(super.provider);

  @override
  String get userId => (origin as LatestMiniCogProvider).userId;
}

String _$npiqHistoryHash() => r'16531df305565ad849ce18bc96ea1c696142c1b5';

/// Stream NPI-Q history for a user
///
/// Copied from [npiqHistory].
@ProviderFor(npiqHistory)
const npiqHistoryProvider = NpiqHistoryFamily();

/// Stream NPI-Q history for a user
///
/// Copied from [npiqHistory].
class NpiqHistoryFamily extends Family<AsyncValue<List<NpiqAssessment>>> {
  /// Stream NPI-Q history for a user
  ///
  /// Copied from [npiqHistory].
  const NpiqHistoryFamily();

  /// Stream NPI-Q history for a user
  ///
  /// Copied from [npiqHistory].
  NpiqHistoryProvider call(
    String userId,
  ) {
    return NpiqHistoryProvider(
      userId,
    );
  }

  @override
  NpiqHistoryProvider getProviderOverride(
    covariant NpiqHistoryProvider provider,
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
  String? get name => r'npiqHistoryProvider';
}

/// Stream NPI-Q history for a user
///
/// Copied from [npiqHistory].
class NpiqHistoryProvider
    extends AutoDisposeStreamProvider<List<NpiqAssessment>> {
  /// Stream NPI-Q history for a user
  ///
  /// Copied from [npiqHistory].
  NpiqHistoryProvider(
    String userId,
  ) : this._internal(
          (ref) => npiqHistory(
            ref as NpiqHistoryRef,
            userId,
          ),
          from: npiqHistoryProvider,
          name: r'npiqHistoryProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$npiqHistoryHash,
          dependencies: NpiqHistoryFamily._dependencies,
          allTransitiveDependencies:
              NpiqHistoryFamily._allTransitiveDependencies,
          userId: userId,
        );

  NpiqHistoryProvider._internal(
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
    Stream<List<NpiqAssessment>> Function(NpiqHistoryRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: NpiqHistoryProvider._internal(
        (ref) => create(ref as NpiqHistoryRef),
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
  AutoDisposeStreamProviderElement<List<NpiqAssessment>> createElement() {
    return _NpiqHistoryProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is NpiqHistoryProvider && other.userId == userId;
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
mixin NpiqHistoryRef on AutoDisposeStreamProviderRef<List<NpiqAssessment>> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _NpiqHistoryProviderElement
    extends AutoDisposeStreamProviderElement<List<NpiqAssessment>>
    with NpiqHistoryRef {
  _NpiqHistoryProviderElement(super.provider);

  @override
  String get userId => (origin as NpiqHistoryProvider).userId;
}

String _$latestNpiqHash() => r'f449d5e56a4c67224ecf877e92c568a9f59f1688';

/// Get latest NPI-Q assessment for a user
///
/// Copied from [latestNpiq].
@ProviderFor(latestNpiq)
const latestNpiqProvider = LatestNpiqFamily();

/// Get latest NPI-Q assessment for a user
///
/// Copied from [latestNpiq].
class LatestNpiqFamily extends Family<AsyncValue<NpiqAssessment?>> {
  /// Get latest NPI-Q assessment for a user
  ///
  /// Copied from [latestNpiq].
  const LatestNpiqFamily();

  /// Get latest NPI-Q assessment for a user
  ///
  /// Copied from [latestNpiq].
  LatestNpiqProvider call(
    String userId,
  ) {
    return LatestNpiqProvider(
      userId,
    );
  }

  @override
  LatestNpiqProvider getProviderOverride(
    covariant LatestNpiqProvider provider,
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
  String? get name => r'latestNpiqProvider';
}

/// Get latest NPI-Q assessment for a user
///
/// Copied from [latestNpiq].
class LatestNpiqProvider extends AutoDisposeFutureProvider<NpiqAssessment?> {
  /// Get latest NPI-Q assessment for a user
  ///
  /// Copied from [latestNpiq].
  LatestNpiqProvider(
    String userId,
  ) : this._internal(
          (ref) => latestNpiq(
            ref as LatestNpiqRef,
            userId,
          ),
          from: latestNpiqProvider,
          name: r'latestNpiqProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$latestNpiqHash,
          dependencies: LatestNpiqFamily._dependencies,
          allTransitiveDependencies:
              LatestNpiqFamily._allTransitiveDependencies,
          userId: userId,
        );

  LatestNpiqProvider._internal(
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
    FutureOr<NpiqAssessment?> Function(LatestNpiqRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: LatestNpiqProvider._internal(
        (ref) => create(ref as LatestNpiqRef),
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
  AutoDisposeFutureProviderElement<NpiqAssessment?> createElement() {
    return _LatestNpiqProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is LatestNpiqProvider && other.userId == userId;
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
mixin LatestNpiqRef on AutoDisposeFutureProviderRef<NpiqAssessment?> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _LatestNpiqProviderElement
    extends AutoDisposeFutureProviderElement<NpiqAssessment?>
    with LatestNpiqRef {
  _LatestNpiqProviderElement(super.provider);

  @override
  String get userId => (origin as LatestNpiqProvider).userId;
}

String _$healthDashboardHash() => r'53e315e7271b0afadece8c98075d40e55633ba9e';

/// Stream health dashboard for a patient
///
/// Copied from [healthDashboard].
@ProviderFor(healthDashboard)
const healthDashboardProvider = HealthDashboardFamily();

/// Stream health dashboard for a patient
///
/// Copied from [healthDashboard].
class HealthDashboardFamily extends Family<AsyncValue<HealthDashboard?>> {
  /// Stream health dashboard for a patient
  ///
  /// Copied from [healthDashboard].
  const HealthDashboardFamily();

  /// Stream health dashboard for a patient
  ///
  /// Copied from [healthDashboard].
  HealthDashboardProvider call(
    String patientId,
  ) {
    return HealthDashboardProvider(
      patientId,
    );
  }

  @override
  HealthDashboardProvider getProviderOverride(
    covariant HealthDashboardProvider provider,
  ) {
    return call(
      provider.patientId,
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
  String? get name => r'healthDashboardProvider';
}

/// Stream health dashboard for a patient
///
/// Copied from [healthDashboard].
class HealthDashboardProvider
    extends AutoDisposeStreamProvider<HealthDashboard?> {
  /// Stream health dashboard for a patient
  ///
  /// Copied from [healthDashboard].
  HealthDashboardProvider(
    String patientId,
  ) : this._internal(
          (ref) => healthDashboard(
            ref as HealthDashboardRef,
            patientId,
          ),
          from: healthDashboardProvider,
          name: r'healthDashboardProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$healthDashboardHash,
          dependencies: HealthDashboardFamily._dependencies,
          allTransitiveDependencies:
              HealthDashboardFamily._allTransitiveDependencies,
          patientId: patientId,
        );

  HealthDashboardProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.patientId,
  }) : super.internal();

  final String patientId;

  @override
  Override overrideWith(
    Stream<HealthDashboard?> Function(HealthDashboardRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: HealthDashboardProvider._internal(
        (ref) => create(ref as HealthDashboardRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        patientId: patientId,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<HealthDashboard?> createElement() {
    return _HealthDashboardProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is HealthDashboardProvider && other.patientId == patientId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, patientId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin HealthDashboardRef on AutoDisposeStreamProviderRef<HealthDashboard?> {
  /// The parameter `patientId` of this provider.
  String get patientId;
}

class _HealthDashboardProviderElement
    extends AutoDisposeStreamProviderElement<HealthDashboard?>
    with HealthDashboardRef {
  _HealthDashboardProviderElement(super.provider);

  @override
  String get patientId => (origin as HealthDashboardProvider).patientId;
}

String _$latestAssessmentsSummaryHash() =>
    r'119a4c07f656199cd4d7028b1a33fe2c2abcf94f';

/// Get latest assessments summary for a user
///
/// Copied from [latestAssessmentsSummary].
@ProviderFor(latestAssessmentsSummary)
const latestAssessmentsSummaryProvider = LatestAssessmentsSummaryFamily();

/// Get latest assessments summary for a user
///
/// Copied from [latestAssessmentsSummary].
class LatestAssessmentsSummaryFamily
    extends Family<AsyncValue<Map<String, dynamic>>> {
  /// Get latest assessments summary for a user
  ///
  /// Copied from [latestAssessmentsSummary].
  const LatestAssessmentsSummaryFamily();

  /// Get latest assessments summary for a user
  ///
  /// Copied from [latestAssessmentsSummary].
  LatestAssessmentsSummaryProvider call(
    String userId,
  ) {
    return LatestAssessmentsSummaryProvider(
      userId,
    );
  }

  @override
  LatestAssessmentsSummaryProvider getProviderOverride(
    covariant LatestAssessmentsSummaryProvider provider,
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
  String? get name => r'latestAssessmentsSummaryProvider';
}

/// Get latest assessments summary for a user
///
/// Copied from [latestAssessmentsSummary].
class LatestAssessmentsSummaryProvider
    extends AutoDisposeFutureProvider<Map<String, dynamic>> {
  /// Get latest assessments summary for a user
  ///
  /// Copied from [latestAssessmentsSummary].
  LatestAssessmentsSummaryProvider(
    String userId,
  ) : this._internal(
          (ref) => latestAssessmentsSummary(
            ref as LatestAssessmentsSummaryRef,
            userId,
          ),
          from: latestAssessmentsSummaryProvider,
          name: r'latestAssessmentsSummaryProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$latestAssessmentsSummaryHash,
          dependencies: LatestAssessmentsSummaryFamily._dependencies,
          allTransitiveDependencies:
              LatestAssessmentsSummaryFamily._allTransitiveDependencies,
          userId: userId,
        );

  LatestAssessmentsSummaryProvider._internal(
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
    FutureOr<Map<String, dynamic>> Function(
            LatestAssessmentsSummaryRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: LatestAssessmentsSummaryProvider._internal(
        (ref) => create(ref as LatestAssessmentsSummaryRef),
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
  AutoDisposeFutureProviderElement<Map<String, dynamic>> createElement() {
    return _LatestAssessmentsSummaryProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is LatestAssessmentsSummaryProvider && other.userId == userId;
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
mixin LatestAssessmentsSummaryRef
    on AutoDisposeFutureProviderRef<Map<String, dynamic>> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _LatestAssessmentsSummaryProviderElement
    extends AutoDisposeFutureProviderElement<Map<String, dynamic>>
    with LatestAssessmentsSummaryRef {
  _LatestAssessmentsSummaryProviderElement(super.provider);

  @override
  String get userId => (origin as LatestAssessmentsSummaryProvider).userId;
}

String _$moodSleepHistoryProviderHash() =>
    r'95ba3936e3fd6581efb83d3df2a48e4a2164c93b';

/// Stream mood and sleep history for a user
///
/// Copied from [moodSleepHistoryProvider].
@ProviderFor(moodSleepHistoryProvider)
const moodSleepHistoryProviderProvider = MoodSleepHistoryProviderFamily();

/// Stream mood and sleep history for a user
///
/// Copied from [moodSleepHistoryProvider].
class MoodSleepHistoryProviderFamily
    extends Family<AsyncValue<List<DailyMood>>> {
  /// Stream mood and sleep history for a user
  ///
  /// Copied from [moodSleepHistoryProvider].
  const MoodSleepHistoryProviderFamily();

  /// Stream mood and sleep history for a user
  ///
  /// Copied from [moodSleepHistoryProvider].
  MoodSleepHistoryProviderProvider call({
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return MoodSleepHistoryProviderProvider(
      userId: userId,
      startDate: startDate,
      endDate: endDate,
    );
  }

  @override
  MoodSleepHistoryProviderProvider getProviderOverride(
    covariant MoodSleepHistoryProviderProvider provider,
  ) {
    return call(
      userId: provider.userId,
      startDate: provider.startDate,
      endDate: provider.endDate,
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
  String? get name => r'moodSleepHistoryProviderProvider';
}

/// Stream mood and sleep history for a user
///
/// Copied from [moodSleepHistoryProvider].
class MoodSleepHistoryProviderProvider
    extends AutoDisposeStreamProvider<List<DailyMood>> {
  /// Stream mood and sleep history for a user
  ///
  /// Copied from [moodSleepHistoryProvider].
  MoodSleepHistoryProviderProvider({
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
  }) : this._internal(
          (ref) => moodSleepHistoryProvider(
            ref as MoodSleepHistoryProviderRef,
            userId: userId,
            startDate: startDate,
            endDate: endDate,
          ),
          from: moodSleepHistoryProviderProvider,
          name: r'moodSleepHistoryProviderProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$moodSleepHistoryProviderHash,
          dependencies: MoodSleepHistoryProviderFamily._dependencies,
          allTransitiveDependencies:
              MoodSleepHistoryProviderFamily._allTransitiveDependencies,
          userId: userId,
          startDate: startDate,
          endDate: endDate,
        );

  MoodSleepHistoryProviderProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
    required this.startDate,
    required this.endDate,
  }) : super.internal();

  final String userId;
  final DateTime startDate;
  final DateTime endDate;

  @override
  Override overrideWith(
    Stream<List<DailyMood>> Function(MoodSleepHistoryProviderRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: MoodSleepHistoryProviderProvider._internal(
        (ref) => create(ref as MoodSleepHistoryProviderRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
        startDate: startDate,
        endDate: endDate,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<List<DailyMood>> createElement() {
    return _MoodSleepHistoryProviderProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MoodSleepHistoryProviderProvider &&
        other.userId == userId &&
        other.startDate == startDate &&
        other.endDate == endDate;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);
    hash = _SystemHash.combine(hash, startDate.hashCode);
    hash = _SystemHash.combine(hash, endDate.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin MoodSleepHistoryProviderRef
    on AutoDisposeStreamProviderRef<List<DailyMood>> {
  /// The parameter `userId` of this provider.
  String get userId;

  /// The parameter `startDate` of this provider.
  DateTime get startDate;

  /// The parameter `endDate` of this provider.
  DateTime get endDate;
}

class _MoodSleepHistoryProviderProviderElement
    extends AutoDisposeStreamProviderElement<List<DailyMood>>
    with MoodSleepHistoryProviderRef {
  _MoodSleepHistoryProviderProviderElement(super.provider);

  @override
  String get userId => (origin as MoodSleepHistoryProviderProvider).userId;
  @override
  DateTime get startDate =>
      (origin as MoodSleepHistoryProviderProvider).startDate;
  @override
  DateTime get endDate => (origin as MoodSleepHistoryProviderProvider).endDate;
}

String _$gds5SaverHash() => r'24eeb47571448a22ae81d0a6cfabb73b1fb04e94';

/// Save GDS-5 Assessment
///
/// Copied from [Gds5Saver].
@ProviderFor(Gds5Saver)
final gds5SaverProvider =
    AutoDisposeAsyncNotifierProvider<Gds5Saver, void>.internal(
  Gds5Saver.new,
  name: r'gds5SaverProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$gds5SaverHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Gds5Saver = AutoDisposeAsyncNotifier<void>;
String _$adlSaverHash() => r'ee23e81ddf7645a1442705ce82085578470a4e2d';

/// Save ADL Assessment
///
/// Copied from [AdlSaver].
@ProviderFor(AdlSaver)
final adlSaverProvider =
    AutoDisposeAsyncNotifierProvider<AdlSaver, void>.internal(
  AdlSaver.new,
  name: r'adlSaverProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$adlSaverHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AdlSaver = AutoDisposeAsyncNotifier<void>;
String _$miniCogSaverHash() => r'97eced8972c374cc8931967776fb50f04ac23eb1';

/// Save Mini-Cog Assessment
///
/// Copied from [MiniCogSaver].
@ProviderFor(MiniCogSaver)
final miniCogSaverProvider =
    AutoDisposeAsyncNotifierProvider<MiniCogSaver, void>.internal(
  MiniCogSaver.new,
  name: r'miniCogSaverProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$miniCogSaverHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$MiniCogSaver = AutoDisposeAsyncNotifier<void>;
String _$npiqSaverHash() => r'c5a20dfacd63e0a51f8be34a59ac3f00910aaf9b';

/// Save NPI-Q Assessment
///
/// Copied from [NpiqSaver].
@ProviderFor(NpiqSaver)
final npiqSaverProvider =
    AutoDisposeAsyncNotifierProvider<NpiqSaver, void>.internal(
  NpiqSaver.new,
  name: r'npiqSaverProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$npiqSaverHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$NpiqSaver = AutoDisposeAsyncNotifier<void>;
String _$dashboardRefresherHash() =>
    r'ef7d57818f4bfd40579f90993fdb3cfe47320f84';

/// Refresh Health Dashboard
///
/// Copied from [DashboardRefresher].
@ProviderFor(DashboardRefresher)
final dashboardRefresherProvider =
    AutoDisposeAsyncNotifierProvider<DashboardRefresher, void>.internal(
  DashboardRefresher.new,
  name: r'dashboardRefresherProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$dashboardRefresherHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$DashboardRefresher = AutoDisposeAsyncNotifier<void>;
String _$assessmentDeleterHash() => r'921ed74ba3f8c57df75b4e8f0d7e38b004c37cd1';

/// Delete Assessment
///
/// Copied from [AssessmentDeleter].
@ProviderFor(AssessmentDeleter)
final assessmentDeleterProvider =
    AutoDisposeAsyncNotifierProvider<AssessmentDeleter, void>.internal(
  AssessmentDeleter.new,
  name: r'assessmentDeleterProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$assessmentDeleterHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AssessmentDeleter = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
