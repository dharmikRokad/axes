// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'today_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getTodaySummaryUseCase)
final getTodaySummaryUseCaseProvider = GetTodaySummaryUseCaseProvider._();

final class GetTodaySummaryUseCaseProvider
    extends
        $FunctionalProvider<
          GetTodaySummaryUseCase,
          GetTodaySummaryUseCase,
          GetTodaySummaryUseCase
        >
    with $Provider<GetTodaySummaryUseCase> {
  GetTodaySummaryUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getTodaySummaryUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getTodaySummaryUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetTodaySummaryUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetTodaySummaryUseCase create(Ref ref) {
    return getTodaySummaryUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetTodaySummaryUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetTodaySummaryUseCase>(value),
    );
  }
}

String _$getTodaySummaryUseCaseHash() =>
    r'45c178a084b20e776b42cdb51462d3b6d0db3b5d';

/// Holds the active day shown on the Today smart list.

@ProviderFor(TodaySelectedDate)
final todaySelectedDateProvider = TodaySelectedDateProvider._();

/// Holds the active day shown on the Today smart list.
final class TodaySelectedDateProvider
    extends $NotifierProvider<TodaySelectedDate, DateTime> {
  /// Holds the active day shown on the Today smart list.
  TodaySelectedDateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todaySelectedDateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todaySelectedDateHash();

  @$internal
  @override
  TodaySelectedDate create() => TodaySelectedDate();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$todaySelectedDateHash() => r'4553b5a0d0d736a945c8824742186dbc011388cb';

/// Holds the active day shown on the Today smart list.

abstract class _$TodaySelectedDate extends $Notifier<DateTime> {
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

/// Fetches aggregated Overdue, Events, Tasks, Habits, Countdowns & Completed.

@ProviderFor(TodaySummaryNotifier)
final todaySummaryProvider = TodaySummaryNotifierProvider._();

/// Fetches aggregated Overdue, Events, Tasks, Habits, Countdowns & Completed.
final class TodaySummaryNotifierProvider
    extends $AsyncNotifierProvider<TodaySummaryNotifier, TodaySummaryEntity> {
  /// Fetches aggregated Overdue, Events, Tasks, Habits, Countdowns & Completed.
  TodaySummaryNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todaySummaryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todaySummaryNotifierHash();

  @$internal
  @override
  TodaySummaryNotifier create() => TodaySummaryNotifier();
}

String _$todaySummaryNotifierHash() =>
    r'07a66b7c10080d6492f05da137b799811fb75fa9';

/// Fetches aggregated Overdue, Events, Tasks, Habits, Countdowns & Completed.

abstract class _$TodaySummaryNotifier
    extends $AsyncNotifier<TodaySummaryEntity> {
  FutureOr<TodaySummaryEntity> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<TodaySummaryEntity>, TodaySummaryEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<TodaySummaryEntity>, TodaySummaryEntity>,
              AsyncValue<TodaySummaryEntity>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
