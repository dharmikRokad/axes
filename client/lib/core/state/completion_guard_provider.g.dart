// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'completion_guard_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Coordinates per-item in-flight locking and tap debouncing so repeated taps
/// cannot dispatch duplicate completion API calls.

@ProviderFor(CompletionGuardNotifier)
final completionGuardProvider = CompletionGuardNotifierProvider._();

/// Coordinates per-item in-flight locking and tap debouncing so repeated taps
/// cannot dispatch duplicate completion API calls.
final class CompletionGuardNotifierProvider
    extends $NotifierProvider<CompletionGuardNotifier, CompletionGuardState> {
  /// Coordinates per-item in-flight locking and tap debouncing so repeated taps
  /// cannot dispatch duplicate completion API calls.
  CompletionGuardNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'completionGuardProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$completionGuardNotifierHash();

  @$internal
  @override
  CompletionGuardNotifier create() => CompletionGuardNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CompletionGuardState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CompletionGuardState>(value),
    );
  }
}

String _$completionGuardNotifierHash() =>
    r'a8fd8abff4fb5333c159d39025475c2e2f35efe0';

/// Coordinates per-item in-flight locking and tap debouncing so repeated taps
/// cannot dispatch duplicate completion API calls.

abstract class _$CompletionGuardNotifier
    extends $Notifier<CompletionGuardState> {
  CompletionGuardState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CompletionGuardState, CompletionGuardState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CompletionGuardState, CompletionGuardState>,
              CompletionGuardState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
