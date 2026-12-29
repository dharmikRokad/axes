// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getCalendarFeedUseCase)
final getCalendarFeedUseCaseProvider = GetCalendarFeedUseCaseProvider._();

final class GetCalendarFeedUseCaseProvider
    extends
        $FunctionalProvider<
          GetCalendarFeedUseCase,
          GetCalendarFeedUseCase,
          GetCalendarFeedUseCase
        >
    with $Provider<GetCalendarFeedUseCase> {
  GetCalendarFeedUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getCalendarFeedUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getCalendarFeedUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetCalendarFeedUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetCalendarFeedUseCase create(Ref ref) {
    return getCalendarFeedUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetCalendarFeedUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetCalendarFeedUseCase>(value),
    );
  }
}

String _$getCalendarFeedUseCaseHash() =>
    r'95cace9180153570041cf6037f068093720570de';

@ProviderFor(CalendarViewModeNotifier)
final calendarViewModeProvider = CalendarViewModeNotifierProvider._();

final class CalendarViewModeNotifierProvider
    extends $NotifierProvider<CalendarViewModeNotifier, CalendarViewMode> {
  CalendarViewModeNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calendarViewModeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calendarViewModeNotifierHash();

  @$internal
  @override
  CalendarViewModeNotifier create() => CalendarViewModeNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CalendarViewMode value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CalendarViewMode>(value),
    );
  }
}

String _$calendarViewModeNotifierHash() =>
    r'ba31ed37dab0d36dbf6785383a9c864d903997ed';

abstract class _$CalendarViewModeNotifier extends $Notifier<CalendarViewMode> {
  CalendarViewMode build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CalendarViewMode, CalendarViewMode>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CalendarViewMode, CalendarViewMode>,
              CalendarViewMode,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(CalendarFocusDate)
final calendarFocusDateProvider = CalendarFocusDateProvider._();

final class CalendarFocusDateProvider
    extends $NotifierProvider<CalendarFocusDate, DateTime> {
  CalendarFocusDateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calendarFocusDateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calendarFocusDateHash();

  @$internal
  @override
  CalendarFocusDate create() => CalendarFocusDate();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$calendarFocusDateHash() => r'99cee2b91939cb1b20a2c4b93b8d806ee135800e';

abstract class _$CalendarFocusDate extends $Notifier<DateTime> {
  DateTime build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DateTime, DateTime>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DateTime, DateTime>,
              DateTime,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(CalendarOptionsNotifier)
final calendarOptionsProvider = CalendarOptionsNotifierProvider._();

final class CalendarOptionsNotifierProvider
    extends $NotifierProvider<CalendarOptionsNotifier, CalendarOptionsState> {
  CalendarOptionsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calendarOptionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calendarOptionsNotifierHash();

  @$internal
  @override
  CalendarOptionsNotifier create() => CalendarOptionsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CalendarOptionsState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CalendarOptionsState>(value),
    );
  }
}

String _$calendarOptionsNotifierHash() =>
    r'117dc6611e2d1886aaec5a75bc44af9f6259024e';

abstract class _$CalendarOptionsNotifier
    extends $Notifier<CalendarOptionsState> {
  CalendarOptionsState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CalendarOptionsState, CalendarOptionsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CalendarOptionsState, CalendarOptionsState>,
              CalendarOptionsState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Fetches combined Events, Tasks, Habit reminder slots & Countdowns.

@ProviderFor(CalendarFeedNotifier)
final calendarFeedProvider = CalendarFeedNotifierProvider._();

/// Fetches combined Events, Tasks, Habit reminder slots & Countdowns.
final class CalendarFeedNotifierProvider
    extends $AsyncNotifierProvider<CalendarFeedNotifier, CalendarFeedEntity> {
  /// Fetches combined Events, Tasks, Habit reminder slots & Countdowns.
  CalendarFeedNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calendarFeedProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calendarFeedNotifierHash();

  @$internal
  @override
  CalendarFeedNotifier create() => CalendarFeedNotifier();
}

String _$calendarFeedNotifierHash() =>
    r'317af42b2bb149673e6d707dc46ccebcfcebb459';

/// Fetches combined Events, Tasks, Habit reminder slots & Countdowns.

abstract class _$CalendarFeedNotifier
    extends $AsyncNotifier<CalendarFeedEntity> {
  FutureOr<CalendarFeedEntity> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<CalendarFeedEntity>, CalendarFeedEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CalendarFeedEntity>, CalendarFeedEntity>,
              AsyncValue<CalendarFeedEntity>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
