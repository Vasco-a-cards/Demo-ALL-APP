// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$moodDatasourceHash() => r'05dc2ec8ad19145d716b3125fbdf131d02d9cea9';

/// Provider for FirebaseMoodDatasource
///
/// Copied from [moodDatasource].
@ProviderFor(moodDatasource)
final moodDatasourceProvider =
    AutoDisposeProvider<FirebaseMoodDatasource>.internal(
  moodDatasource,
  name: r'moodDatasourceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$moodDatasourceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MoodDatasourceRef = AutoDisposeProviderRef<FirebaseMoodDatasource>;
String _$todayMoodHash() => r'a81eafdbc166eb7ef14063da25ba465256ae928a';

/// Provider to stream today's mood for current user
///
/// Copied from [todayMood].
@ProviderFor(todayMood)
final todayMoodProvider = AutoDisposeStreamProvider<DailyMood?>.internal(
  todayMood,
  name: r'todayMoodProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$todayMoodHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TodayMoodRef = AutoDisposeStreamProviderRef<DailyMood?>;
String _$moodSleepHistoryHash() => r'311505b979a4b06211995ee8cd53199a177d4f9a';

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

/// Provider to stream mood/sleep history for a date range
///
/// Copied from [moodSleepHistory].
@ProviderFor(moodSleepHistory)
const moodSleepHistoryProvider = MoodSleepHistoryFamily();

/// Provider to stream mood/sleep history for a date range
///
/// Copied from [moodSleepHistory].
class MoodSleepHistoryFamily extends Family<AsyncValue<List<DailyMood>>> {
  /// Provider to stream mood/sleep history for a date range
  ///
  /// Copied from [moodSleepHistory].
  const MoodSleepHistoryFamily();

  /// Provider to stream mood/sleep history for a date range
  ///
  /// Copied from [moodSleepHistory].
  MoodSleepHistoryProvider call({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return MoodSleepHistoryProvider(
      startDate: startDate,
      endDate: endDate,
    );
  }

  @override
  MoodSleepHistoryProvider getProviderOverride(
    covariant MoodSleepHistoryProvider provider,
  ) {
    return call(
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
  String? get name => r'moodSleepHistoryProvider';
}

/// Provider to stream mood/sleep history for a date range
///
/// Copied from [moodSleepHistory].
class MoodSleepHistoryProvider
    extends AutoDisposeStreamProvider<List<DailyMood>> {
  /// Provider to stream mood/sleep history for a date range
  ///
  /// Copied from [moodSleepHistory].
  MoodSleepHistoryProvider({
    required DateTime startDate,
    required DateTime endDate,
  }) : this._internal(
          (ref) => moodSleepHistory(
            ref as MoodSleepHistoryRef,
            startDate: startDate,
            endDate: endDate,
          ),
          from: moodSleepHistoryProvider,
          name: r'moodSleepHistoryProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$moodSleepHistoryHash,
          dependencies: MoodSleepHistoryFamily._dependencies,
          allTransitiveDependencies:
              MoodSleepHistoryFamily._allTransitiveDependencies,
          startDate: startDate,
          endDate: endDate,
        );

  MoodSleepHistoryProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.startDate,
    required this.endDate,
  }) : super.internal();

  final DateTime startDate;
  final DateTime endDate;

  @override
  Override overrideWith(
    Stream<List<DailyMood>> Function(MoodSleepHistoryRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: MoodSleepHistoryProvider._internal(
        (ref) => create(ref as MoodSleepHistoryRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        startDate: startDate,
        endDate: endDate,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<List<DailyMood>> createElement() {
    return _MoodSleepHistoryProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MoodSleepHistoryProvider &&
        other.startDate == startDate &&
        other.endDate == endDate;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, startDate.hashCode);
    hash = _SystemHash.combine(hash, endDate.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin MoodSleepHistoryRef on AutoDisposeStreamProviderRef<List<DailyMood>> {
  /// The parameter `startDate` of this provider.
  DateTime get startDate;

  /// The parameter `endDate` of this provider.
  DateTime get endDate;
}

class _MoodSleepHistoryProviderElement
    extends AutoDisposeStreamProviderElement<List<DailyMood>>
    with MoodSleepHistoryRef {
  _MoodSleepHistoryProviderElement(super.provider);

  @override
  DateTime get startDate => (origin as MoodSleepHistoryProvider).startDate;
  @override
  DateTime get endDate => (origin as MoodSleepHistoryProvider).endDate;
}

String _$todayStatsHash() => r'1acf042021a58a65d3330ee4f7db7ea63d1a7bb8';

/// Provider for today's statistics
///
/// Copied from [todayStats].
@ProviderFor(todayStats)
final todayStatsProvider = AutoDisposeStreamProvider<DailyStats>.internal(
  todayStats,
  name: r'todayStatsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$todayStatsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TodayStatsRef = AutoDisposeStreamProviderRef<DailyStats>;
String _$todayMedicationsHash() => r'517302f0869230022b800719af4c15b2d22529ac';

/// Provider for today's medications only
///
/// Copied from [todayMedications].
@ProviderFor(todayMedications)
final todayMedicationsProvider =
    AutoDisposeStreamProvider<List<DisplayableEvent>>.internal(
  todayMedications,
  name: r'todayMedicationsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$todayMedicationsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TodayMedicationsRef
    = AutoDisposeStreamProviderRef<List<DisplayableEvent>>;
String _$todayTasksHash() => r'0e2e56d3ce1766db0189065bfa56d12c3de6c4b6';

/// Provider for today's events and routines
///
/// Copied from [todayTasks].
@ProviderFor(todayTasks)
final todayTasksProvider =
    AutoDisposeStreamProvider<List<DisplayableEvent>>.internal(
  todayTasks,
  name: r'todayTasksProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$todayTasksHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TodayTasksRef = AutoDisposeStreamProviderRef<List<DisplayableEvent>>;
String _$moodSaverHash() => r'f55dac17c021e246ede0d30ed6ed8d0a821a9b09';

/// Provider to save mood
///
/// Copied from [MoodSaver].
@ProviderFor(MoodSaver)
final moodSaverProvider =
    AutoDisposeAsyncNotifierProvider<MoodSaver, void>.internal(
  MoodSaver.new,
  name: r'moodSaverProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$moodSaverHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$MoodSaver = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
