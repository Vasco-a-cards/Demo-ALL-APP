// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medication_detail_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$medicationByIdHash() => r'5f94eea06a6a8ade958052a1dd8d29743dd87c6b';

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

/// Provider to fetch a single medication by ID
///
/// Copied from [medicationById].
@ProviderFor(medicationById)
const medicationByIdProvider = MedicationByIdFamily();

/// Provider to fetch a single medication by ID
///
/// Copied from [medicationById].
class MedicationByIdFamily extends Family<AsyncValue<Medication?>> {
  /// Provider to fetch a single medication by ID
  ///
  /// Copied from [medicationById].
  const MedicationByIdFamily();

  /// Provider to fetch a single medication by ID
  ///
  /// Copied from [medicationById].
  MedicationByIdProvider call(
    String medicationId,
  ) {
    return MedicationByIdProvider(
      medicationId,
    );
  }

  @override
  MedicationByIdProvider getProviderOverride(
    covariant MedicationByIdProvider provider,
  ) {
    return call(
      provider.medicationId,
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
  String? get name => r'medicationByIdProvider';
}

/// Provider to fetch a single medication by ID
///
/// Copied from [medicationById].
class MedicationByIdProvider extends AutoDisposeFutureProvider<Medication?> {
  /// Provider to fetch a single medication by ID
  ///
  /// Copied from [medicationById].
  MedicationByIdProvider(
    String medicationId,
  ) : this._internal(
          (ref) => medicationById(
            ref as MedicationByIdRef,
            medicationId,
          ),
          from: medicationByIdProvider,
          name: r'medicationByIdProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$medicationByIdHash,
          dependencies: MedicationByIdFamily._dependencies,
          allTransitiveDependencies:
              MedicationByIdFamily._allTransitiveDependencies,
          medicationId: medicationId,
        );

  MedicationByIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.medicationId,
  }) : super.internal();

  final String medicationId;

  @override
  Override overrideWith(
    FutureOr<Medication?> Function(MedicationByIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: MedicationByIdProvider._internal(
        (ref) => create(ref as MedicationByIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        medicationId: medicationId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Medication?> createElement() {
    return _MedicationByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MedicationByIdProvider &&
        other.medicationId == medicationId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, medicationId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin MedicationByIdRef on AutoDisposeFutureProviderRef<Medication?> {
  /// The parameter `medicationId` of this provider.
  String get medicationId;
}

class _MedicationByIdProviderElement
    extends AutoDisposeFutureProviderElement<Medication?>
    with MedicationByIdRef {
  _MedicationByIdProviderElement(super.provider);

  @override
  String get medicationId => (origin as MedicationByIdProvider).medicationId;
}

String _$recentOccurrencesHash() => r'e431c3c1f71c69de4cc2b6420bd5d00ddffab0ec';

/// Provider to fetch recent occurrences for a medication
///
/// Copied from [recentOccurrences].
@ProviderFor(recentOccurrences)
const recentOccurrencesProvider = RecentOccurrencesFamily();

/// Provider to fetch recent occurrences for a medication
///
/// Copied from [recentOccurrences].
class RecentOccurrencesFamily
    extends Family<AsyncValue<List<MedicationOccurrence>>> {
  /// Provider to fetch recent occurrences for a medication
  ///
  /// Copied from [recentOccurrences].
  const RecentOccurrencesFamily();

  /// Provider to fetch recent occurrences for a medication
  ///
  /// Copied from [recentOccurrences].
  RecentOccurrencesProvider call(
    String medicationId,
  ) {
    return RecentOccurrencesProvider(
      medicationId,
    );
  }

  @override
  RecentOccurrencesProvider getProviderOverride(
    covariant RecentOccurrencesProvider provider,
  ) {
    return call(
      provider.medicationId,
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
  String? get name => r'recentOccurrencesProvider';
}

/// Provider to fetch recent occurrences for a medication
///
/// Copied from [recentOccurrences].
class RecentOccurrencesProvider
    extends AutoDisposeStreamProvider<List<MedicationOccurrence>> {
  /// Provider to fetch recent occurrences for a medication
  ///
  /// Copied from [recentOccurrences].
  RecentOccurrencesProvider(
    String medicationId,
  ) : this._internal(
          (ref) => recentOccurrences(
            ref as RecentOccurrencesRef,
            medicationId,
          ),
          from: recentOccurrencesProvider,
          name: r'recentOccurrencesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$recentOccurrencesHash,
          dependencies: RecentOccurrencesFamily._dependencies,
          allTransitiveDependencies:
              RecentOccurrencesFamily._allTransitiveDependencies,
          medicationId: medicationId,
        );

  RecentOccurrencesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.medicationId,
  }) : super.internal();

  final String medicationId;

  @override
  Override overrideWith(
    Stream<List<MedicationOccurrence>> Function(RecentOccurrencesRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: RecentOccurrencesProvider._internal(
        (ref) => create(ref as RecentOccurrencesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        medicationId: medicationId,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<List<MedicationOccurrence>> createElement() {
    return _RecentOccurrencesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RecentOccurrencesProvider &&
        other.medicationId == medicationId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, medicationId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin RecentOccurrencesRef
    on AutoDisposeStreamProviderRef<List<MedicationOccurrence>> {
  /// The parameter `medicationId` of this provider.
  String get medicationId;
}

class _RecentOccurrencesProviderElement
    extends AutoDisposeStreamProviderElement<List<MedicationOccurrence>>
    with RecentOccurrencesRef {
  _RecentOccurrencesProviderElement(super.provider);

  @override
  String get medicationId => (origin as RecentOccurrencesProvider).medicationId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
