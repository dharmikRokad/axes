// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lists_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getListsUseCase)
final getListsUseCaseProvider = GetListsUseCaseProvider._();

final class GetListsUseCaseProvider
    extends
        $FunctionalProvider<GetListsUseCase, GetListsUseCase, GetListsUseCase>
    with $Provider<GetListsUseCase> {
  GetListsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getListsUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getListsUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetListsUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetListsUseCase create(Ref ref) {
    return getListsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetListsUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetListsUseCase>(value),
    );
  }
}

String _$getListsUseCaseHash() => r'598a794f512c2a1013a750c597395678c89fa060';

@ProviderFor(createListUseCase)
final createListUseCaseProvider = CreateListUseCaseProvider._();

final class CreateListUseCaseProvider
    extends
        $FunctionalProvider<
          CreateListUseCase,
          CreateListUseCase,
          CreateListUseCase
        >
    with $Provider<CreateListUseCase> {
  CreateListUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createListUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createListUseCaseHash();

  @$internal
  @override
  $ProviderElement<CreateListUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CreateListUseCase create(Ref ref) {
    return createListUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CreateListUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CreateListUseCase>(value),
    );
  }
}

String _$createListUseCaseHash() => r'c9a3a289fee8994de108cf9d824fe7275d9a4b41';

@ProviderFor(updateListUseCase)
final updateListUseCaseProvider = UpdateListUseCaseProvider._();

final class UpdateListUseCaseProvider
    extends
        $FunctionalProvider<
          UpdateListUseCase,
          UpdateListUseCase,
          UpdateListUseCase
        >
    with $Provider<UpdateListUseCase> {
  UpdateListUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updateListUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updateListUseCaseHash();

  @$internal
  @override
  $ProviderElement<UpdateListUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UpdateListUseCase create(Ref ref) {
    return updateListUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UpdateListUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UpdateListUseCase>(value),
    );
  }
}

String _$updateListUseCaseHash() => r'5b76fbc6da68b25abe3b8a3b37ede3d3671cd0f0';

@ProviderFor(deleteListUseCase)
final deleteListUseCaseProvider = DeleteListUseCaseProvider._();

final class DeleteListUseCaseProvider
    extends
        $FunctionalProvider<
          DeleteListUseCase,
          DeleteListUseCase,
          DeleteListUseCase
        >
    with $Provider<DeleteListUseCase> {
  DeleteListUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteListUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteListUseCaseHash();

  @$internal
  @override
  $ProviderElement<DeleteListUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeleteListUseCase create(Ref ref) {
    return deleteListUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeleteListUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeleteListUseCase>(value),
    );
  }
}

String _$deleteListUseCaseHash() => r'26c881ef9b852ba275390683bbf3d35f34175ffd';

/// Manages the user's Lists (Inbox + custom calendars/categories).

@ProviderFor(ListsNotifier)
final listsProvider = ListsNotifierProvider._();

/// Manages the user's Lists (Inbox + custom calendars/categories).
final class ListsNotifierProvider
    extends $AsyncNotifierProvider<ListsNotifier, List<CalendarListEntity>> {
  /// Manages the user's Lists (Inbox + custom calendars/categories).
  ListsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'listsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$listsNotifierHash();

  @$internal
  @override
  ListsNotifier create() => ListsNotifier();
}

String _$listsNotifierHash() => r'cd1b3203622d22420524e544b083524fe30dfc28';

/// Manages the user's Lists (Inbox + custom calendars/categories).

abstract class _$ListsNotifier
    extends $AsyncNotifier<List<CalendarListEntity>> {
  FutureOr<List<CalendarListEntity>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<CalendarListEntity>>,
              List<CalendarListEntity>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<CalendarListEntity>>,
                List<CalendarListEntity>
              >,
              AsyncValue<List<CalendarListEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Selected list IDs filter used by Calendar view (empty = follow list.showInCalendar).

@ProviderFor(SelectedListFilterNotifier)
final selectedListFilterProvider = SelectedListFilterNotifierProvider._();

/// Selected list IDs filter used by Calendar view (empty = follow list.showInCalendar).
final class SelectedListFilterNotifierProvider
    extends $NotifierProvider<SelectedListFilterNotifier, Set<String>> {
  /// Selected list IDs filter used by Calendar view (empty = follow list.showInCalendar).
  SelectedListFilterNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedListFilterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedListFilterNotifierHash();

  @$internal
  @override
  SelectedListFilterNotifier create() => SelectedListFilterNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<String>>(value),
    );
  }
}

String _$selectedListFilterNotifierHash() =>
    r'6e30fbd0d5db5be1509aa76cdabbd44cdf1ee8fa';

/// Selected list IDs filter used by Calendar view (empty = follow list.showInCalendar).

abstract class _$SelectedListFilterNotifier extends $Notifier<Set<String>> {
  Set<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Set<String>, Set<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Set<String>, Set<String>>,
              Set<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
