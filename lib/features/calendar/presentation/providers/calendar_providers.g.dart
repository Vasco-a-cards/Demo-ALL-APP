// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$eventsForDayHash() => r'2850882273ef66c9eb0c4f6b3cd026654e417887';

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

/// Provider to fetch ALL events for a specific day (medications, events, routines)
///
/// Copied from [eventsForDay].
@ProviderFor(eventsForDay)
const eventsForDayProvider = EventsForDayFamily();

/// Provider to fetch ALL events for a specific day (medications, events, routines)
///
/// Copied from [eventsForDay].
class EventsForDayFamily extends Family<AsyncValue<List<DisplayableEvent>>> {
  /// Provider to fetch ALL events for a specific day (medications, events, routines)
  ///
  /// Copied from [eventsForDay].
  const EventsForDayFamily();

  /// Provider to fetch ALL events for a specific day (medications, events, routines)
  ///
  /// Copied from [eventsForDay].
  EventsForDayProvider call(
    DateTime day,
  ) {
    return EventsForDayProvider(
      day,
    );
  }

  @override
  EventsForDayProvider getProviderOverride(
    covariant EventsForDayProvider provider,
  ) {
    return call(
      provider.day,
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
  String? get name => r'eventsForDayProvider';
}

/// Provider to fetch ALL events for a specific day (medications, events, routines)
///
/// Copied from [eventsForDay].
class EventsForDayProvider
    extends AutoDisposeStreamProvider<List<DisplayableEvent>> {
  /// Provider to fetch ALL events for a specific day (medications, events, routines)
  ///
  /// Copied from [eventsForDay].
  EventsForDayProvider(
    DateTime day,
  ) : this._internal(
          (ref) => eventsForDay(
            ref as EventsForDayRef,
            day,
          ),
          from: eventsForDayProvider,
          name: r'eventsForDayProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$eventsForDayHash,
          dependencies: EventsForDayFamily._dependencies,
          allTransitiveDependencies:
              EventsForDayFamily._allTransitiveDependencies,
          day: day,
        );

  EventsForDayProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.day,
  }) : super.internal();

  final DateTime day;

  @override
  Override overrideWith(
    Stream<List<DisplayableEvent>> Function(EventsForDayRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: EventsForDayProvider._internal(
        (ref) => create(ref as EventsForDayRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        day: day,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<List<DisplayableEvent>> createElement() {
    return _EventsForDayProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is EventsForDayProvider && other.day == day;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, day.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin EventsForDayRef on AutoDisposeStreamProviderRef<List<DisplayableEvent>> {
  /// The parameter `day` of this provider.
  DateTime get day;
}

class _EventsForDayProviderElement
    extends AutoDisposeStreamProviderElement<List<DisplayableEvent>>
    with EventsForDayRef {
  _EventsForDayProviderElement(super.provider);

  @override
  DateTime get day => (origin as EventsForDayProvider).day;
}

String _$filteredEventsForSelectedDayHash() =>
    r'83412079b02078de9a10dd6b339a4463d9e8b709';

/// Provider to get filtered events based on current view type
///
/// Copied from [filteredEventsForSelectedDay].
@ProviderFor(filteredEventsForSelectedDay)
final filteredEventsForSelectedDayProvider =
    AutoDisposeStreamProvider<List<DisplayableEvent>>.internal(
  filteredEventsForSelectedDay,
  name: r'filteredEventsForSelectedDayProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$filteredEventsForSelectedDayHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FilteredEventsForSelectedDayRef
    = AutoDisposeStreamProviderRef<List<DisplayableEvent>>;
String _$calendarFormatStateHash() =>
    r'e5d10f7259e7d811c1f7e532689a112ed9975fee';

/// Provider for the calendar format (week or month view)
///
/// Copied from [CalendarFormatState].
@ProviderFor(CalendarFormatState)
final calendarFormatStateProvider =
    AutoDisposeNotifierProvider<CalendarFormatState, CalendarFormat>.internal(
  CalendarFormatState.new,
  name: r'calendarFormatStateProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$calendarFormatStateHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CalendarFormatState = AutoDisposeNotifier<CalendarFormat>;
String _$focusedDateHash() => r'df652b14f73d6564eb50154e5c05bdad64d39ff6';

/// Provider for the focused date (controlled by swipe gestures)
///
/// Copied from [FocusedDate].
@ProviderFor(FocusedDate)
final focusedDateProvider =
    AutoDisposeNotifierProvider<FocusedDate, DateTime>.internal(
  FocusedDate.new,
  name: r'focusedDateProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$focusedDateHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$FocusedDate = AutoDisposeNotifier<DateTime>;
String _$selectedDateHash() => r'f5e32efae90d3f0f932871289c6390ea5ea130de';

/// Provider for the selected date (tapped by user)
///
/// Copied from [SelectedDate].
@ProviderFor(SelectedDate)
final selectedDateProvider =
    AutoDisposeNotifierProvider<SelectedDate, DateTime>.internal(
  SelectedDate.new,
  name: r'selectedDateProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$selectedDateHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SelectedDate = AutoDisposeNotifier<DateTime>;
String _$calendarViewTypeStateHash() =>
    r'd191416ebf3f444a06821f3f3429851feade2cb3';

/// Provider for the current tab view (Medication or Events)
///
/// Copied from [CalendarViewTypeState].
@ProviderFor(CalendarViewTypeState)
final calendarViewTypeStateProvider = AutoDisposeNotifierProvider<
    CalendarViewTypeState, CalendarViewType>.internal(
  CalendarViewTypeState.new,
  name: r'calendarViewTypeStateProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$calendarViewTypeStateHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CalendarViewTypeState = AutoDisposeNotifier<CalendarViewType>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
