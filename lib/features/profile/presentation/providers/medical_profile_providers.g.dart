// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medical_profile_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$firebaseMedicalProfileDatasourceHash() =>
    r'1632605e625485877f1b2d8a0526460b2268428c';

/// Firebase Medical Profile Datasource Provider
///
/// Copied from [firebaseMedicalProfileDatasource].
@ProviderFor(firebaseMedicalProfileDatasource)
final firebaseMedicalProfileDatasourceProvider =
    AutoDisposeProvider<FirebaseMedicalProfileDatasource>.internal(
  firebaseMedicalProfileDatasource,
  name: r'firebaseMedicalProfileDatasourceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$firebaseMedicalProfileDatasourceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FirebaseMedicalProfileDatasourceRef
    = AutoDisposeProviderRef<FirebaseMedicalProfileDatasource>;
String _$medicalProfileRepositoryHash() =>
    r'eaca41162aef60f2006414d179b2aaa831e057f7';

/// Medical Profile Repository Provider
///
/// Copied from [medicalProfileRepository].
@ProviderFor(medicalProfileRepository)
final medicalProfileRepositoryProvider =
    AutoDisposeProvider<MedicalProfileRepository>.internal(
  medicalProfileRepository,
  name: r'medicalProfileRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$medicalProfileRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MedicalProfileRepositoryRef
    = AutoDisposeProviderRef<MedicalProfileRepository>;
String _$medicalConditionsHash() => r'1014863c074b30e6dadade930758be338d07c621';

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

/// Stream medical conditions for a patient
///
/// Copied from [medicalConditions].
@ProviderFor(medicalConditions)
const medicalConditionsProvider = MedicalConditionsFamily();

/// Stream medical conditions for a patient
///
/// Copied from [medicalConditions].
class MedicalConditionsFamily
    extends Family<AsyncValue<List<MedicalCondition>>> {
  /// Stream medical conditions for a patient
  ///
  /// Copied from [medicalConditions].
  const MedicalConditionsFamily();

  /// Stream medical conditions for a patient
  ///
  /// Copied from [medicalConditions].
  MedicalConditionsProvider call(
    String patientId,
  ) {
    return MedicalConditionsProvider(
      patientId,
    );
  }

  @override
  MedicalConditionsProvider getProviderOverride(
    covariant MedicalConditionsProvider provider,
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
  String? get name => r'medicalConditionsProvider';
}

/// Stream medical conditions for a patient
///
/// Copied from [medicalConditions].
class MedicalConditionsProvider
    extends AutoDisposeStreamProvider<List<MedicalCondition>> {
  /// Stream medical conditions for a patient
  ///
  /// Copied from [medicalConditions].
  MedicalConditionsProvider(
    String patientId,
  ) : this._internal(
          (ref) => medicalConditions(
            ref as MedicalConditionsRef,
            patientId,
          ),
          from: medicalConditionsProvider,
          name: r'medicalConditionsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$medicalConditionsHash,
          dependencies: MedicalConditionsFamily._dependencies,
          allTransitiveDependencies:
              MedicalConditionsFamily._allTransitiveDependencies,
          patientId: patientId,
        );

  MedicalConditionsProvider._internal(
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
    Stream<List<MedicalCondition>> Function(MedicalConditionsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: MedicalConditionsProvider._internal(
        (ref) => create(ref as MedicalConditionsRef),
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
  AutoDisposeStreamProviderElement<List<MedicalCondition>> createElement() {
    return _MedicalConditionsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MedicalConditionsProvider && other.patientId == patientId;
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
mixin MedicalConditionsRef
    on AutoDisposeStreamProviderRef<List<MedicalCondition>> {
  /// The parameter `patientId` of this provider.
  String get patientId;
}

class _MedicalConditionsProviderElement
    extends AutoDisposeStreamProviderElement<List<MedicalCondition>>
    with MedicalConditionsRef {
  _MedicalConditionsProviderElement(super.provider);

  @override
  String get patientId => (origin as MedicalConditionsProvider).patientId;
}

String _$groupMedicalConditionsHash() =>
    r'341d8c419ebdf988efd70e9dbbd802a14ca889c3';

/// Stream medical conditions for a group
///
/// Copied from [groupMedicalConditions].
@ProviderFor(groupMedicalConditions)
const groupMedicalConditionsProvider = GroupMedicalConditionsFamily();

/// Stream medical conditions for a group
///
/// Copied from [groupMedicalConditions].
class GroupMedicalConditionsFamily
    extends Family<AsyncValue<List<MedicalCondition>>> {
  /// Stream medical conditions for a group
  ///
  /// Copied from [groupMedicalConditions].
  const GroupMedicalConditionsFamily();

  /// Stream medical conditions for a group
  ///
  /// Copied from [groupMedicalConditions].
  GroupMedicalConditionsProvider call(
    String groupId,
  ) {
    return GroupMedicalConditionsProvider(
      groupId,
    );
  }

  @override
  GroupMedicalConditionsProvider getProviderOverride(
    covariant GroupMedicalConditionsProvider provider,
  ) {
    return call(
      provider.groupId,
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
  String? get name => r'groupMedicalConditionsProvider';
}

/// Stream medical conditions for a group
///
/// Copied from [groupMedicalConditions].
class GroupMedicalConditionsProvider
    extends AutoDisposeStreamProvider<List<MedicalCondition>> {
  /// Stream medical conditions for a group
  ///
  /// Copied from [groupMedicalConditions].
  GroupMedicalConditionsProvider(
    String groupId,
  ) : this._internal(
          (ref) => groupMedicalConditions(
            ref as GroupMedicalConditionsRef,
            groupId,
          ),
          from: groupMedicalConditionsProvider,
          name: r'groupMedicalConditionsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$groupMedicalConditionsHash,
          dependencies: GroupMedicalConditionsFamily._dependencies,
          allTransitiveDependencies:
              GroupMedicalConditionsFamily._allTransitiveDependencies,
          groupId: groupId,
        );

  GroupMedicalConditionsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.groupId,
  }) : super.internal();

  final String groupId;

  @override
  Override overrideWith(
    Stream<List<MedicalCondition>> Function(GroupMedicalConditionsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GroupMedicalConditionsProvider._internal(
        (ref) => create(ref as GroupMedicalConditionsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        groupId: groupId,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<List<MedicalCondition>> createElement() {
    return _GroupMedicalConditionsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GroupMedicalConditionsProvider && other.groupId == groupId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, groupId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GroupMedicalConditionsRef
    on AutoDisposeStreamProviderRef<List<MedicalCondition>> {
  /// The parameter `groupId` of this provider.
  String get groupId;
}

class _GroupMedicalConditionsProviderElement
    extends AutoDisposeStreamProviderElement<List<MedicalCondition>>
    with GroupMedicalConditionsRef {
  _GroupMedicalConditionsProviderElement(super.provider);

  @override
  String get groupId => (origin as GroupMedicalConditionsProvider).groupId;
}

String _$medicalConditionByIdHash() =>
    r'4e3a5d4973451c44362c8c6226f08652042cbce8';

/// Get single medical condition by ID
///
/// Copied from [medicalConditionById].
@ProviderFor(medicalConditionById)
const medicalConditionByIdProvider = MedicalConditionByIdFamily();

/// Get single medical condition by ID
///
/// Copied from [medicalConditionById].
class MedicalConditionByIdFamily extends Family<AsyncValue<MedicalCondition?>> {
  /// Get single medical condition by ID
  ///
  /// Copied from [medicalConditionById].
  const MedicalConditionByIdFamily();

  /// Get single medical condition by ID
  ///
  /// Copied from [medicalConditionById].
  MedicalConditionByIdProvider call(
    String conditionId,
  ) {
    return MedicalConditionByIdProvider(
      conditionId,
    );
  }

  @override
  MedicalConditionByIdProvider getProviderOverride(
    covariant MedicalConditionByIdProvider provider,
  ) {
    return call(
      provider.conditionId,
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
  String? get name => r'medicalConditionByIdProvider';
}

/// Get single medical condition by ID
///
/// Copied from [medicalConditionById].
class MedicalConditionByIdProvider
    extends AutoDisposeFutureProvider<MedicalCondition?> {
  /// Get single medical condition by ID
  ///
  /// Copied from [medicalConditionById].
  MedicalConditionByIdProvider(
    String conditionId,
  ) : this._internal(
          (ref) => medicalConditionById(
            ref as MedicalConditionByIdRef,
            conditionId,
          ),
          from: medicalConditionByIdProvider,
          name: r'medicalConditionByIdProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$medicalConditionByIdHash,
          dependencies: MedicalConditionByIdFamily._dependencies,
          allTransitiveDependencies:
              MedicalConditionByIdFamily._allTransitiveDependencies,
          conditionId: conditionId,
        );

  MedicalConditionByIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.conditionId,
  }) : super.internal();

  final String conditionId;

  @override
  Override overrideWith(
    FutureOr<MedicalCondition?> Function(MedicalConditionByIdRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: MedicalConditionByIdProvider._internal(
        (ref) => create(ref as MedicalConditionByIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        conditionId: conditionId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<MedicalCondition?> createElement() {
    return _MedicalConditionByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MedicalConditionByIdProvider &&
        other.conditionId == conditionId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, conditionId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin MedicalConditionByIdRef
    on AutoDisposeFutureProviderRef<MedicalCondition?> {
  /// The parameter `conditionId` of this provider.
  String get conditionId;
}

class _MedicalConditionByIdProviderElement
    extends AutoDisposeFutureProviderElement<MedicalCondition?>
    with MedicalConditionByIdRef {
  _MedicalConditionByIdProviderElement(super.provider);

  @override
  String get conditionId =>
      (origin as MedicalConditionByIdProvider).conditionId;
}

String _$allergiesHash() => r'ebd96592d09f2fa0f83e7c15ef8f28632f3e2573';

/// Stream allergies for a patient
///
/// Copied from [allergies].
@ProviderFor(allergies)
const allergiesProvider = AllergiesFamily();

/// Stream allergies for a patient
///
/// Copied from [allergies].
class AllergiesFamily extends Family<AsyncValue<List<Allergy>>> {
  /// Stream allergies for a patient
  ///
  /// Copied from [allergies].
  const AllergiesFamily();

  /// Stream allergies for a patient
  ///
  /// Copied from [allergies].
  AllergiesProvider call(
    String patientId,
  ) {
    return AllergiesProvider(
      patientId,
    );
  }

  @override
  AllergiesProvider getProviderOverride(
    covariant AllergiesProvider provider,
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
  String? get name => r'allergiesProvider';
}

/// Stream allergies for a patient
///
/// Copied from [allergies].
class AllergiesProvider extends AutoDisposeStreamProvider<List<Allergy>> {
  /// Stream allergies for a patient
  ///
  /// Copied from [allergies].
  AllergiesProvider(
    String patientId,
  ) : this._internal(
          (ref) => allergies(
            ref as AllergiesRef,
            patientId,
          ),
          from: allergiesProvider,
          name: r'allergiesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$allergiesHash,
          dependencies: AllergiesFamily._dependencies,
          allTransitiveDependencies: AllergiesFamily._allTransitiveDependencies,
          patientId: patientId,
        );

  AllergiesProvider._internal(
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
    Stream<List<Allergy>> Function(AllergiesRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AllergiesProvider._internal(
        (ref) => create(ref as AllergiesRef),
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
  AutoDisposeStreamProviderElement<List<Allergy>> createElement() {
    return _AllergiesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AllergiesProvider && other.patientId == patientId;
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
mixin AllergiesRef on AutoDisposeStreamProviderRef<List<Allergy>> {
  /// The parameter `patientId` of this provider.
  String get patientId;
}

class _AllergiesProviderElement
    extends AutoDisposeStreamProviderElement<List<Allergy>> with AllergiesRef {
  _AllergiesProviderElement(super.provider);

  @override
  String get patientId => (origin as AllergiesProvider).patientId;
}

String _$groupAllergiesHash() => r'2707aa7de48f5a50529f18fb6d42271b2b6aba43';

/// Stream allergies for a group
///
/// Copied from [groupAllergies].
@ProviderFor(groupAllergies)
const groupAllergiesProvider = GroupAllergiesFamily();

/// Stream allergies for a group
///
/// Copied from [groupAllergies].
class GroupAllergiesFamily extends Family<AsyncValue<List<Allergy>>> {
  /// Stream allergies for a group
  ///
  /// Copied from [groupAllergies].
  const GroupAllergiesFamily();

  /// Stream allergies for a group
  ///
  /// Copied from [groupAllergies].
  GroupAllergiesProvider call(
    String groupId,
  ) {
    return GroupAllergiesProvider(
      groupId,
    );
  }

  @override
  GroupAllergiesProvider getProviderOverride(
    covariant GroupAllergiesProvider provider,
  ) {
    return call(
      provider.groupId,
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
  String? get name => r'groupAllergiesProvider';
}

/// Stream allergies for a group
///
/// Copied from [groupAllergies].
class GroupAllergiesProvider extends AutoDisposeStreamProvider<List<Allergy>> {
  /// Stream allergies for a group
  ///
  /// Copied from [groupAllergies].
  GroupAllergiesProvider(
    String groupId,
  ) : this._internal(
          (ref) => groupAllergies(
            ref as GroupAllergiesRef,
            groupId,
          ),
          from: groupAllergiesProvider,
          name: r'groupAllergiesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$groupAllergiesHash,
          dependencies: GroupAllergiesFamily._dependencies,
          allTransitiveDependencies:
              GroupAllergiesFamily._allTransitiveDependencies,
          groupId: groupId,
        );

  GroupAllergiesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.groupId,
  }) : super.internal();

  final String groupId;

  @override
  Override overrideWith(
    Stream<List<Allergy>> Function(GroupAllergiesRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GroupAllergiesProvider._internal(
        (ref) => create(ref as GroupAllergiesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        groupId: groupId,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<List<Allergy>> createElement() {
    return _GroupAllergiesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GroupAllergiesProvider && other.groupId == groupId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, groupId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GroupAllergiesRef on AutoDisposeStreamProviderRef<List<Allergy>> {
  /// The parameter `groupId` of this provider.
  String get groupId;
}

class _GroupAllergiesProviderElement
    extends AutoDisposeStreamProviderElement<List<Allergy>>
    with GroupAllergiesRef {
  _GroupAllergiesProviderElement(super.provider);

  @override
  String get groupId => (origin as GroupAllergiesProvider).groupId;
}

String _$criticalAllergiesHash() => r'420d18e884ae14fbb6c05b82d4f1ddcd383b9bf4';

/// Stream critical/life-threatening allergies for a patient
///
/// Copied from [criticalAllergies].
@ProviderFor(criticalAllergies)
const criticalAllergiesProvider = CriticalAllergiesFamily();

/// Stream critical/life-threatening allergies for a patient
///
/// Copied from [criticalAllergies].
class CriticalAllergiesFamily extends Family<AsyncValue<List<Allergy>>> {
  /// Stream critical/life-threatening allergies for a patient
  ///
  /// Copied from [criticalAllergies].
  const CriticalAllergiesFamily();

  /// Stream critical/life-threatening allergies for a patient
  ///
  /// Copied from [criticalAllergies].
  CriticalAllergiesProvider call(
    String patientId,
  ) {
    return CriticalAllergiesProvider(
      patientId,
    );
  }

  @override
  CriticalAllergiesProvider getProviderOverride(
    covariant CriticalAllergiesProvider provider,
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
  String? get name => r'criticalAllergiesProvider';
}

/// Stream critical/life-threatening allergies for a patient
///
/// Copied from [criticalAllergies].
class CriticalAllergiesProvider
    extends AutoDisposeStreamProvider<List<Allergy>> {
  /// Stream critical/life-threatening allergies for a patient
  ///
  /// Copied from [criticalAllergies].
  CriticalAllergiesProvider(
    String patientId,
  ) : this._internal(
          (ref) => criticalAllergies(
            ref as CriticalAllergiesRef,
            patientId,
          ),
          from: criticalAllergiesProvider,
          name: r'criticalAllergiesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$criticalAllergiesHash,
          dependencies: CriticalAllergiesFamily._dependencies,
          allTransitiveDependencies:
              CriticalAllergiesFamily._allTransitiveDependencies,
          patientId: patientId,
        );

  CriticalAllergiesProvider._internal(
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
    Stream<List<Allergy>> Function(CriticalAllergiesRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CriticalAllergiesProvider._internal(
        (ref) => create(ref as CriticalAllergiesRef),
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
  AutoDisposeStreamProviderElement<List<Allergy>> createElement() {
    return _CriticalAllergiesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CriticalAllergiesProvider && other.patientId == patientId;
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
mixin CriticalAllergiesRef on AutoDisposeStreamProviderRef<List<Allergy>> {
  /// The parameter `patientId` of this provider.
  String get patientId;
}

class _CriticalAllergiesProviderElement
    extends AutoDisposeStreamProviderElement<List<Allergy>>
    with CriticalAllergiesRef {
  _CriticalAllergiesProviderElement(super.provider);

  @override
  String get patientId => (origin as CriticalAllergiesProvider).patientId;
}

String _$allergyByIdHash() => r'e78d79e81feb627abc5983da68eb5cab294e7696';

/// Get single allergy by ID
///
/// Copied from [allergyById].
@ProviderFor(allergyById)
const allergyByIdProvider = AllergyByIdFamily();

/// Get single allergy by ID
///
/// Copied from [allergyById].
class AllergyByIdFamily extends Family<AsyncValue<Allergy?>> {
  /// Get single allergy by ID
  ///
  /// Copied from [allergyById].
  const AllergyByIdFamily();

  /// Get single allergy by ID
  ///
  /// Copied from [allergyById].
  AllergyByIdProvider call(
    String allergyId,
  ) {
    return AllergyByIdProvider(
      allergyId,
    );
  }

  @override
  AllergyByIdProvider getProviderOverride(
    covariant AllergyByIdProvider provider,
  ) {
    return call(
      provider.allergyId,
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
  String? get name => r'allergyByIdProvider';
}

/// Get single allergy by ID
///
/// Copied from [allergyById].
class AllergyByIdProvider extends AutoDisposeFutureProvider<Allergy?> {
  /// Get single allergy by ID
  ///
  /// Copied from [allergyById].
  AllergyByIdProvider(
    String allergyId,
  ) : this._internal(
          (ref) => allergyById(
            ref as AllergyByIdRef,
            allergyId,
          ),
          from: allergyByIdProvider,
          name: r'allergyByIdProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$allergyByIdHash,
          dependencies: AllergyByIdFamily._dependencies,
          allTransitiveDependencies:
              AllergyByIdFamily._allTransitiveDependencies,
          allergyId: allergyId,
        );

  AllergyByIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.allergyId,
  }) : super.internal();

  final String allergyId;

  @override
  Override overrideWith(
    FutureOr<Allergy?> Function(AllergyByIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AllergyByIdProvider._internal(
        (ref) => create(ref as AllergyByIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        allergyId: allergyId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Allergy?> createElement() {
    return _AllergyByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AllergyByIdProvider && other.allergyId == allergyId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, allergyId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AllergyByIdRef on AutoDisposeFutureProviderRef<Allergy?> {
  /// The parameter `allergyId` of this provider.
  String get allergyId;
}

class _AllergyByIdProviderElement
    extends AutoDisposeFutureProviderElement<Allergy?> with AllergyByIdRef {
  _AllergyByIdProviderElement(super.provider);

  @override
  String get allergyId => (origin as AllergyByIdProvider).allergyId;
}

String _$emergencyContactsHash() => r'b21b6abdca95a197fdf27eb7d8bda3b931f21e1b';

/// Stream emergency contacts for a patient
///
/// Copied from [emergencyContacts].
@ProviderFor(emergencyContacts)
const emergencyContactsProvider = EmergencyContactsFamily();

/// Stream emergency contacts for a patient
///
/// Copied from [emergencyContacts].
class EmergencyContactsFamily
    extends Family<AsyncValue<List<EmergencyContact>>> {
  /// Stream emergency contacts for a patient
  ///
  /// Copied from [emergencyContacts].
  const EmergencyContactsFamily();

  /// Stream emergency contacts for a patient
  ///
  /// Copied from [emergencyContacts].
  EmergencyContactsProvider call(
    String patientId,
  ) {
    return EmergencyContactsProvider(
      patientId,
    );
  }

  @override
  EmergencyContactsProvider getProviderOverride(
    covariant EmergencyContactsProvider provider,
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
  String? get name => r'emergencyContactsProvider';
}

/// Stream emergency contacts for a patient
///
/// Copied from [emergencyContacts].
class EmergencyContactsProvider
    extends AutoDisposeStreamProvider<List<EmergencyContact>> {
  /// Stream emergency contacts for a patient
  ///
  /// Copied from [emergencyContacts].
  EmergencyContactsProvider(
    String patientId,
  ) : this._internal(
          (ref) => emergencyContacts(
            ref as EmergencyContactsRef,
            patientId,
          ),
          from: emergencyContactsProvider,
          name: r'emergencyContactsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$emergencyContactsHash,
          dependencies: EmergencyContactsFamily._dependencies,
          allTransitiveDependencies:
              EmergencyContactsFamily._allTransitiveDependencies,
          patientId: patientId,
        );

  EmergencyContactsProvider._internal(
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
    Stream<List<EmergencyContact>> Function(EmergencyContactsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: EmergencyContactsProvider._internal(
        (ref) => create(ref as EmergencyContactsRef),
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
  AutoDisposeStreamProviderElement<List<EmergencyContact>> createElement() {
    return _EmergencyContactsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is EmergencyContactsProvider && other.patientId == patientId;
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
mixin EmergencyContactsRef
    on AutoDisposeStreamProviderRef<List<EmergencyContact>> {
  /// The parameter `patientId` of this provider.
  String get patientId;
}

class _EmergencyContactsProviderElement
    extends AutoDisposeStreamProviderElement<List<EmergencyContact>>
    with EmergencyContactsRef {
  _EmergencyContactsProviderElement(super.provider);

  @override
  String get patientId => (origin as EmergencyContactsProvider).patientId;
}

String _$groupEmergencyContactsHash() =>
    r'30dc8170fea84649be775329fe53702eb795ae24';

/// Stream emergency contacts for a group
///
/// Copied from [groupEmergencyContacts].
@ProviderFor(groupEmergencyContacts)
const groupEmergencyContactsProvider = GroupEmergencyContactsFamily();

/// Stream emergency contacts for a group
///
/// Copied from [groupEmergencyContacts].
class GroupEmergencyContactsFamily
    extends Family<AsyncValue<List<EmergencyContact>>> {
  /// Stream emergency contacts for a group
  ///
  /// Copied from [groupEmergencyContacts].
  const GroupEmergencyContactsFamily();

  /// Stream emergency contacts for a group
  ///
  /// Copied from [groupEmergencyContacts].
  GroupEmergencyContactsProvider call(
    String groupId,
  ) {
    return GroupEmergencyContactsProvider(
      groupId,
    );
  }

  @override
  GroupEmergencyContactsProvider getProviderOverride(
    covariant GroupEmergencyContactsProvider provider,
  ) {
    return call(
      provider.groupId,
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
  String? get name => r'groupEmergencyContactsProvider';
}

/// Stream emergency contacts for a group
///
/// Copied from [groupEmergencyContacts].
class GroupEmergencyContactsProvider
    extends AutoDisposeStreamProvider<List<EmergencyContact>> {
  /// Stream emergency contacts for a group
  ///
  /// Copied from [groupEmergencyContacts].
  GroupEmergencyContactsProvider(
    String groupId,
  ) : this._internal(
          (ref) => groupEmergencyContacts(
            ref as GroupEmergencyContactsRef,
            groupId,
          ),
          from: groupEmergencyContactsProvider,
          name: r'groupEmergencyContactsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$groupEmergencyContactsHash,
          dependencies: GroupEmergencyContactsFamily._dependencies,
          allTransitiveDependencies:
              GroupEmergencyContactsFamily._allTransitiveDependencies,
          groupId: groupId,
        );

  GroupEmergencyContactsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.groupId,
  }) : super.internal();

  final String groupId;

  @override
  Override overrideWith(
    Stream<List<EmergencyContact>> Function(GroupEmergencyContactsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GroupEmergencyContactsProvider._internal(
        (ref) => create(ref as GroupEmergencyContactsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        groupId: groupId,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<List<EmergencyContact>> createElement() {
    return _GroupEmergencyContactsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GroupEmergencyContactsProvider && other.groupId == groupId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, groupId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GroupEmergencyContactsRef
    on AutoDisposeStreamProviderRef<List<EmergencyContact>> {
  /// The parameter `groupId` of this provider.
  String get groupId;
}

class _GroupEmergencyContactsProviderElement
    extends AutoDisposeStreamProviderElement<List<EmergencyContact>>
    with GroupEmergencyContactsRef {
  _GroupEmergencyContactsProviderElement(super.provider);

  @override
  String get groupId => (origin as GroupEmergencyContactsProvider).groupId;
}

String _$primaryContactHash() => r'35b6e877bf2661c144e8cd47a4eb6a640e487e3d';

/// Stream primary emergency contact for a patient
///
/// Copied from [primaryContact].
@ProviderFor(primaryContact)
const primaryContactProvider = PrimaryContactFamily();

/// Stream primary emergency contact for a patient
///
/// Copied from [primaryContact].
class PrimaryContactFamily extends Family<AsyncValue<EmergencyContact?>> {
  /// Stream primary emergency contact for a patient
  ///
  /// Copied from [primaryContact].
  const PrimaryContactFamily();

  /// Stream primary emergency contact for a patient
  ///
  /// Copied from [primaryContact].
  PrimaryContactProvider call(
    String patientId,
  ) {
    return PrimaryContactProvider(
      patientId,
    );
  }

  @override
  PrimaryContactProvider getProviderOverride(
    covariant PrimaryContactProvider provider,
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
  String? get name => r'primaryContactProvider';
}

/// Stream primary emergency contact for a patient
///
/// Copied from [primaryContact].
class PrimaryContactProvider
    extends AutoDisposeStreamProvider<EmergencyContact?> {
  /// Stream primary emergency contact for a patient
  ///
  /// Copied from [primaryContact].
  PrimaryContactProvider(
    String patientId,
  ) : this._internal(
          (ref) => primaryContact(
            ref as PrimaryContactRef,
            patientId,
          ),
          from: primaryContactProvider,
          name: r'primaryContactProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$primaryContactHash,
          dependencies: PrimaryContactFamily._dependencies,
          allTransitiveDependencies:
              PrimaryContactFamily._allTransitiveDependencies,
          patientId: patientId,
        );

  PrimaryContactProvider._internal(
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
    Stream<EmergencyContact?> Function(PrimaryContactRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: PrimaryContactProvider._internal(
        (ref) => create(ref as PrimaryContactRef),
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
  AutoDisposeStreamProviderElement<EmergencyContact?> createElement() {
    return _PrimaryContactProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PrimaryContactProvider && other.patientId == patientId;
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
mixin PrimaryContactRef on AutoDisposeStreamProviderRef<EmergencyContact?> {
  /// The parameter `patientId` of this provider.
  String get patientId;
}

class _PrimaryContactProviderElement
    extends AutoDisposeStreamProviderElement<EmergencyContact?>
    with PrimaryContactRef {
  _PrimaryContactProviderElement(super.provider);

  @override
  String get patientId => (origin as PrimaryContactProvider).patientId;
}

String _$emergencyContactByIdHash() =>
    r'95a1382d8634795833a0c8c2a1254333b055b1f3';

/// Get single emergency contact by ID
///
/// Copied from [emergencyContactById].
@ProviderFor(emergencyContactById)
const emergencyContactByIdProvider = EmergencyContactByIdFamily();

/// Get single emergency contact by ID
///
/// Copied from [emergencyContactById].
class EmergencyContactByIdFamily extends Family<AsyncValue<EmergencyContact?>> {
  /// Get single emergency contact by ID
  ///
  /// Copied from [emergencyContactById].
  const EmergencyContactByIdFamily();

  /// Get single emergency contact by ID
  ///
  /// Copied from [emergencyContactById].
  EmergencyContactByIdProvider call(
    String contactId,
  ) {
    return EmergencyContactByIdProvider(
      contactId,
    );
  }

  @override
  EmergencyContactByIdProvider getProviderOverride(
    covariant EmergencyContactByIdProvider provider,
  ) {
    return call(
      provider.contactId,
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
  String? get name => r'emergencyContactByIdProvider';
}

/// Get single emergency contact by ID
///
/// Copied from [emergencyContactById].
class EmergencyContactByIdProvider
    extends AutoDisposeFutureProvider<EmergencyContact?> {
  /// Get single emergency contact by ID
  ///
  /// Copied from [emergencyContactById].
  EmergencyContactByIdProvider(
    String contactId,
  ) : this._internal(
          (ref) => emergencyContactById(
            ref as EmergencyContactByIdRef,
            contactId,
          ),
          from: emergencyContactByIdProvider,
          name: r'emergencyContactByIdProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$emergencyContactByIdHash,
          dependencies: EmergencyContactByIdFamily._dependencies,
          allTransitiveDependencies:
              EmergencyContactByIdFamily._allTransitiveDependencies,
          contactId: contactId,
        );

  EmergencyContactByIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.contactId,
  }) : super.internal();

  final String contactId;

  @override
  Override overrideWith(
    FutureOr<EmergencyContact?> Function(EmergencyContactByIdRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: EmergencyContactByIdProvider._internal(
        (ref) => create(ref as EmergencyContactByIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        contactId: contactId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<EmergencyContact?> createElement() {
    return _EmergencyContactByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is EmergencyContactByIdProvider &&
        other.contactId == contactId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, contactId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin EmergencyContactByIdRef
    on AutoDisposeFutureProviderRef<EmergencyContact?> {
  /// The parameter `contactId` of this provider.
  String get contactId;
}

class _EmergencyContactByIdProviderElement
    extends AutoDisposeFutureProviderElement<EmergencyContact?>
    with EmergencyContactByIdRef {
  _EmergencyContactByIdProviderElement(super.provider);

  @override
  String get contactId => (origin as EmergencyContactByIdProvider).contactId;
}

String _$medicalProfileSummaryHash() =>
    r'40b1ff28598972fcf891a44f841e9e0f4fde4936';

/// Get complete medical profile summary for a patient
///
/// Copied from [medicalProfileSummary].
@ProviderFor(medicalProfileSummary)
const medicalProfileSummaryProvider = MedicalProfileSummaryFamily();

/// Get complete medical profile summary for a patient
///
/// Copied from [medicalProfileSummary].
class MedicalProfileSummaryFamily
    extends Family<AsyncValue<Map<String, dynamic>>> {
  /// Get complete medical profile summary for a patient
  ///
  /// Copied from [medicalProfileSummary].
  const MedicalProfileSummaryFamily();

  /// Get complete medical profile summary for a patient
  ///
  /// Copied from [medicalProfileSummary].
  MedicalProfileSummaryProvider call(
    String patientId,
  ) {
    return MedicalProfileSummaryProvider(
      patientId,
    );
  }

  @override
  MedicalProfileSummaryProvider getProviderOverride(
    covariant MedicalProfileSummaryProvider provider,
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
  String? get name => r'medicalProfileSummaryProvider';
}

/// Get complete medical profile summary for a patient
///
/// Copied from [medicalProfileSummary].
class MedicalProfileSummaryProvider
    extends AutoDisposeFutureProvider<Map<String, dynamic>> {
  /// Get complete medical profile summary for a patient
  ///
  /// Copied from [medicalProfileSummary].
  MedicalProfileSummaryProvider(
    String patientId,
  ) : this._internal(
          (ref) => medicalProfileSummary(
            ref as MedicalProfileSummaryRef,
            patientId,
          ),
          from: medicalProfileSummaryProvider,
          name: r'medicalProfileSummaryProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$medicalProfileSummaryHash,
          dependencies: MedicalProfileSummaryFamily._dependencies,
          allTransitiveDependencies:
              MedicalProfileSummaryFamily._allTransitiveDependencies,
          patientId: patientId,
        );

  MedicalProfileSummaryProvider._internal(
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
    FutureOr<Map<String, dynamic>> Function(MedicalProfileSummaryRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: MedicalProfileSummaryProvider._internal(
        (ref) => create(ref as MedicalProfileSummaryRef),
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
  AutoDisposeFutureProviderElement<Map<String, dynamic>> createElement() {
    return _MedicalProfileSummaryProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MedicalProfileSummaryProvider &&
        other.patientId == patientId;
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
mixin MedicalProfileSummaryRef
    on AutoDisposeFutureProviderRef<Map<String, dynamic>> {
  /// The parameter `patientId` of this provider.
  String get patientId;
}

class _MedicalProfileSummaryProviderElement
    extends AutoDisposeFutureProviderElement<Map<String, dynamic>>
    with MedicalProfileSummaryRef {
  _MedicalProfileSummaryProviderElement(super.provider);

  @override
  String get patientId => (origin as MedicalProfileSummaryProvider).patientId;
}

String _$criticalItemsCountsHash() =>
    r'1c5d300289a57f22b30281262a27c497ee3bed57';

/// Get critical items counts
///
/// Copied from [criticalItemsCounts].
@ProviderFor(criticalItemsCounts)
const criticalItemsCountsProvider = CriticalItemsCountsFamily();

/// Get critical items counts
///
/// Copied from [criticalItemsCounts].
class CriticalItemsCountsFamily extends Family<AsyncValue<Map<String, int>>> {
  /// Get critical items counts
  ///
  /// Copied from [criticalItemsCounts].
  const CriticalItemsCountsFamily();

  /// Get critical items counts
  ///
  /// Copied from [criticalItemsCounts].
  CriticalItemsCountsProvider call(
    String patientId,
  ) {
    return CriticalItemsCountsProvider(
      patientId,
    );
  }

  @override
  CriticalItemsCountsProvider getProviderOverride(
    covariant CriticalItemsCountsProvider provider,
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
  String? get name => r'criticalItemsCountsProvider';
}

/// Get critical items counts
///
/// Copied from [criticalItemsCounts].
class CriticalItemsCountsProvider
    extends AutoDisposeFutureProvider<Map<String, int>> {
  /// Get critical items counts
  ///
  /// Copied from [criticalItemsCounts].
  CriticalItemsCountsProvider(
    String patientId,
  ) : this._internal(
          (ref) => criticalItemsCounts(
            ref as CriticalItemsCountsRef,
            patientId,
          ),
          from: criticalItemsCountsProvider,
          name: r'criticalItemsCountsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$criticalItemsCountsHash,
          dependencies: CriticalItemsCountsFamily._dependencies,
          allTransitiveDependencies:
              CriticalItemsCountsFamily._allTransitiveDependencies,
          patientId: patientId,
        );

  CriticalItemsCountsProvider._internal(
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
    FutureOr<Map<String, int>> Function(CriticalItemsCountsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CriticalItemsCountsProvider._internal(
        (ref) => create(ref as CriticalItemsCountsRef),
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
  AutoDisposeFutureProviderElement<Map<String, int>> createElement() {
    return _CriticalItemsCountsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CriticalItemsCountsProvider && other.patientId == patientId;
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
mixin CriticalItemsCountsRef on AutoDisposeFutureProviderRef<Map<String, int>> {
  /// The parameter `patientId` of this provider.
  String get patientId;
}

class _CriticalItemsCountsProviderElement
    extends AutoDisposeFutureProviderElement<Map<String, int>>
    with CriticalItemsCountsRef {
  _CriticalItemsCountsProviderElement(super.provider);

  @override
  String get patientId => (origin as CriticalItemsCountsProvider).patientId;
}

String _$medicalProfileNotifierHash() =>
    r'9e34b68bf8773f4714381709d64fe4c155161045';

/// Medical Profile Notifier for CRUD operations
///
/// Copied from [MedicalProfileNotifier].
@ProviderFor(MedicalProfileNotifier)
final medicalProfileNotifierProvider =
    AutoDisposeAsyncNotifierProvider<MedicalProfileNotifier, void>.internal(
  MedicalProfileNotifier.new,
  name: r'medicalProfileNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$medicalProfileNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$MedicalProfileNotifier = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
