// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getCachedPreferencesUseCase)
final getCachedPreferencesUseCaseProvider =
    GetCachedPreferencesUseCaseProvider._();

final class GetCachedPreferencesUseCaseProvider
    extends
        $FunctionalProvider<
          GetCachedPreferencesUseCase,
          GetCachedPreferencesUseCase,
          GetCachedPreferencesUseCase
        >
    with $Provider<GetCachedPreferencesUseCase> {
  GetCachedPreferencesUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getCachedPreferencesUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getCachedPreferencesUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetCachedPreferencesUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetCachedPreferencesUseCase create(Ref ref) {
    return getCachedPreferencesUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetCachedPreferencesUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetCachedPreferencesUseCase>(value),
    );
  }
}

String _$getCachedPreferencesUseCaseHash() =>
    r'1e6c065d069608a23f623b74056120706febaf99';

@ProviderFor(updatePreferencesUseCase)
final updatePreferencesUseCaseProvider = UpdatePreferencesUseCaseProvider._();

final class UpdatePreferencesUseCaseProvider
    extends
        $FunctionalProvider<
          UpdatePreferencesUseCase,
          UpdatePreferencesUseCase,
          UpdatePreferencesUseCase
        >
    with $Provider<UpdatePreferencesUseCase> {
  UpdatePreferencesUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updatePreferencesUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updatePreferencesUseCaseHash();

  @$internal
  @override
  $ProviderElement<UpdatePreferencesUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UpdatePreferencesUseCase create(Ref ref) {
    return updatePreferencesUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UpdatePreferencesUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UpdatePreferencesUseCase>(value),
    );
  }
}

String _$updatePreferencesUseCaseHash() =>
    r'f4494f5e5ff601947520f7182f7fac6d40f1c808';

@ProviderFor(updateProfileUseCase)
final updateProfileUseCaseProvider = UpdateProfileUseCaseProvider._();

final class UpdateProfileUseCaseProvider
    extends
        $FunctionalProvider<
          UpdateProfileUseCase,
          UpdateProfileUseCase,
          UpdateProfileUseCase
        >
    with $Provider<UpdateProfileUseCase> {
  UpdateProfileUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updateProfileUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updateProfileUseCaseHash();

  @$internal
  @override
  $ProviderElement<UpdateProfileUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UpdateProfileUseCase create(Ref ref) {
    return updateProfileUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UpdateProfileUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UpdateProfileUseCase>(value),
    );
  }
}

String _$updateProfileUseCaseHash() =>
    r'89092252da548d4e2cbe4a94f66315e46fce2bef';

@ProviderFor(syncProfileUseCase)
final syncProfileUseCaseProvider = SyncProfileUseCaseProvider._();

final class SyncProfileUseCaseProvider
    extends
        $FunctionalProvider<
          SyncProfileUseCase,
          SyncProfileUseCase,
          SyncProfileUseCase
        >
    with $Provider<SyncProfileUseCase> {
  SyncProfileUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncProfileUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncProfileUseCaseHash();

  @$internal
  @override
  $ProviderElement<SyncProfileUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SyncProfileUseCase create(Ref ref) {
    return syncProfileUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SyncProfileUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SyncProfileUseCase>(value),
    );
  }
}

String _$syncProfileUseCaseHash() =>
    r'4f5621bd9223c7d985ca4ccdadc38247304e57fb';

/// Manages user appearance, display, and date/time preferences.

@ProviderFor(SettingsNotifier)
final settingsProvider = SettingsNotifierProvider._();

/// Manages user appearance, display, and date/time preferences.
final class SettingsNotifierProvider
    extends $AsyncNotifierProvider<SettingsNotifier, UserPreferencesEntity> {
  /// Manages user appearance, display, and date/time preferences.
  SettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settingsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settingsNotifierHash();

  @$internal
  @override
  SettingsNotifier create() => SettingsNotifier();
}

String _$settingsNotifierHash() => r'013e27b77bd17d91cfbf85631e3552f0a32a7e99';

/// Manages user appearance, display, and date/time preferences.

abstract class _$SettingsNotifier
    extends $AsyncNotifier<UserPreferencesEntity> {
  FutureOr<UserPreferencesEntity> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<UserPreferencesEntity>, UserPreferencesEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<UserPreferencesEntity>,
                UserPreferencesEntity
              >,
              AsyncValue<UserPreferencesEntity>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
