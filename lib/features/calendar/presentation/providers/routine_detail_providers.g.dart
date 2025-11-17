// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routine_detail_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$routineByIdHash() => r'5420d2c76e39986440f98aa9e8c067586913c764';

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

/// Provider for fetching routine by ID
///
/// Copied from [routineById].
@ProviderFor(routineById)
const routineByIdProvider = RoutineByIdFamily();

/// Provider for fetching routine by ID
///
/// Copied from [routineById].
class RoutineByIdFamily extends Family<AsyncValue<Routine?>> {
  /// Provider for fetching routine by ID
  ///
  /// Copied from [routineById].
  const RoutineByIdFamily();

  /// Provider for fetching routine by ID
  ///
  /// Copied from [routineById].
  RoutineByIdProvider call(
    String routineId,
  ) {
    return RoutineByIdProvider(
      routineId,
    );
  }

  @override
  RoutineByIdProvider getProviderOverride(
    covariant RoutineByIdProvider provider,
  ) {
    return call(
      provider.routineId,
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
  String? get name => r'routineByIdProvider';
}

/// Provider for fetching routine by ID
///
/// Copied from [routineById].
class RoutineByIdProvider extends AutoDisposeFutureProvider<Routine?> {
  /// Provider for fetching routine by ID
  ///
  /// Copied from [routineById].
  RoutineByIdProvider(
    String routineId,
  ) : this._internal(
          (ref) => routineById(
            ref as RoutineByIdRef,
            routineId,
          ),
          from: routineByIdProvider,
          name: r'routineByIdProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$routineByIdHash,
          dependencies: RoutineByIdFamily._dependencies,
          allTransitiveDependencies:
              RoutineByIdFamily._allTransitiveDependencies,
          routineId: routineId,
        );

  RoutineByIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.routineId,
  }) : super.internal();

  final String routineId;

  @override
  Override overrideWith(
    FutureOr<Routine?> Function(RoutineByIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: RoutineByIdProvider._internal(
        (ref) => create(ref as RoutineByIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        routineId: routineId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Routine?> createElement() {
    return _RoutineByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RoutineByIdProvider && other.routineId == routineId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, routineId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin RoutineByIdRef on AutoDisposeFutureProviderRef<Routine?> {
  /// The parameter `routineId` of this provider.
  String get routineId;
}

class _RoutineByIdProviderElement
    extends AutoDisposeFutureProviderElement<Routine?> with RoutineByIdRef {
  _RoutineByIdProviderElement(super.provider);

  @override
  String get routineId => (origin as RoutineByIdProvider).routineId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
