// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'occurrence_detail_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$occurrenceDetailHash() => r'd5ea2aefd889d8f388af353adf7b4976663a863c';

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

/// Provides a real-time stream of a medication occurrence
///
/// This uses Firestore's snapshots() for efficient real-time updates
/// instead of polling, which reduces network usage and improves responsiveness
///
/// Copied from [occurrenceDetail].
@ProviderFor(occurrenceDetail)
const occurrenceDetailProvider = OccurrenceDetailFamily();

/// Provides a real-time stream of a medication occurrence
///
/// This uses Firestore's snapshots() for efficient real-time updates
/// instead of polling, which reduces network usage and improves responsiveness
///
/// Copied from [occurrenceDetail].
class OccurrenceDetailFamily extends Family<AsyncValue<MedicationOccurrence?>> {
  /// Provides a real-time stream of a medication occurrence
  ///
  /// This uses Firestore's snapshots() for efficient real-time updates
  /// instead of polling, which reduces network usage and improves responsiveness
  ///
  /// Copied from [occurrenceDetail].
  const OccurrenceDetailFamily();

  /// Provides a real-time stream of a medication occurrence
  ///
  /// This uses Firestore's snapshots() for efficient real-time updates
  /// instead of polling, which reduces network usage and improves responsiveness
  ///
  /// Copied from [occurrenceDetail].
  OccurrenceDetailProvider call(
    String occurrenceId,
  ) {
    return OccurrenceDetailProvider(
      occurrenceId,
    );
  }

  @override
  OccurrenceDetailProvider getProviderOverride(
    covariant OccurrenceDetailProvider provider,
  ) {
    return call(
      provider.occurrenceId,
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
  String? get name => r'occurrenceDetailProvider';
}

/// Provides a real-time stream of a medication occurrence
///
/// This uses Firestore's snapshots() for efficient real-time updates
/// instead of polling, which reduces network usage and improves responsiveness
///
/// Copied from [occurrenceDetail].
class OccurrenceDetailProvider
    extends AutoDisposeStreamProvider<MedicationOccurrence?> {
  /// Provides a real-time stream of a medication occurrence
  ///
  /// This uses Firestore's snapshots() for efficient real-time updates
  /// instead of polling, which reduces network usage and improves responsiveness
  ///
  /// Copied from [occurrenceDetail].
  OccurrenceDetailProvider(
    String occurrenceId,
  ) : this._internal(
          (ref) => occurrenceDetail(
            ref as OccurrenceDetailRef,
            occurrenceId,
          ),
          from: occurrenceDetailProvider,
          name: r'occurrenceDetailProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$occurrenceDetailHash,
          dependencies: OccurrenceDetailFamily._dependencies,
          allTransitiveDependencies:
              OccurrenceDetailFamily._allTransitiveDependencies,
          occurrenceId: occurrenceId,
        );

  OccurrenceDetailProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.occurrenceId,
  }) : super.internal();

  final String occurrenceId;

  @override
  Override overrideWith(
    Stream<MedicationOccurrence?> Function(OccurrenceDetailRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: OccurrenceDetailProvider._internal(
        (ref) => create(ref as OccurrenceDetailRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        occurrenceId: occurrenceId,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<MedicationOccurrence?> createElement() {
    return _OccurrenceDetailProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is OccurrenceDetailProvider &&
        other.occurrenceId == occurrenceId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, occurrenceId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin OccurrenceDetailRef
    on AutoDisposeStreamProviderRef<MedicationOccurrence?> {
  /// The parameter `occurrenceId` of this provider.
  String get occurrenceId;
}

class _OccurrenceDetailProviderElement
    extends AutoDisposeStreamProviderElement<MedicationOccurrence?>
    with OccurrenceDetailRef {
  _OccurrenceDetailProviderElement(super.provider);

  @override
  String get occurrenceId => (origin as OccurrenceDetailProvider).occurrenceId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
