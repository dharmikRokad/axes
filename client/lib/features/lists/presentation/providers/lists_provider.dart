import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:axes_client/core/error/failures.dart';
import 'package:axes_client/core/usecases/usecase.dart';
import 'package:axes_client/features/auth/presentation/providers/auth_provider.dart';
import 'package:axes_client/features/lists/domain/entities/calendar_list_entity.dart';
import 'package:axes_client/features/lists/domain/usecases/list_usecases.dart';
import 'package:axes_client/injection_container.dart';

part 'lists_provider.g.dart';

@Riverpod(keepAlive: true)
GetListsUseCase getListsUseCase(Ref ref) => sl<GetListsUseCase>();

@Riverpod(keepAlive: true)
CreateListUseCase createListUseCase(Ref ref) => sl<CreateListUseCase>();

@Riverpod(keepAlive: true)
UpdateListUseCase updateListUseCase(Ref ref) => sl<UpdateListUseCase>();

@Riverpod(keepAlive: true)
DeleteListUseCase deleteListUseCase(Ref ref) => sl<DeleteListUseCase>();

/// Manages the user's Lists (Inbox + custom calendars/categories).
@Riverpod(keepAlive: true)
class ListsNotifier extends _$ListsNotifier {
  @override
  Future<List<CalendarListEntity>> build() async {
    final userId = ref.watch(authProvider.select((s) => s.value?.id));
    if (userId == null) return const [];

    final result = await ref.read(getListsUseCaseProvider)(const NoParams());
    return result.fold(
      (failure) => throw failure,
      (lists) => lists,
    );
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    final result = await ref.read(getListsUseCaseProvider)(const NoParams());
    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      AsyncData.new,
    );
  }

  Future<Failure?> createList({
    required String name,
    required String color,
    required String icon,
    required ListViewType viewType,
    bool showInCalendar = true,
  }) async {
    final result = await ref.read(createListUseCaseProvider)(
      CreateListParams(
        name: name,
        color: color,
        icon: icon,
        viewType: viewType,
        showInCalendar: showInCalendar,
      ),
    );
    if (!ref.mounted) return null;

    return result.fold(
      (failure) => failure,
      (created) {
        final current = state.value ?? const [];
        state = AsyncData([...current, created]);
        return null;
      },
    );
  }

  Future<Failure?> updateList({
    required String id,
    String? name,
    String? color,
    String? icon,
    ListViewType? viewType,
    bool? showInCalendar,
  }) async {
    final result = await ref.read(updateListUseCaseProvider)(
      UpdateListParams(
        id: id,
        name: name,
        color: color,
        icon: icon,
        viewType: viewType,
        showInCalendar: showInCalendar,
      ),
    );
    if (!ref.mounted) return null;

    return result.fold(
      (failure) => failure,
      (updated) {
        final current = state.value ?? const [];
        state = AsyncData([
          for (final item in current) item.id == id ? updated : item,
        ]);
        return null;
      },
    );
  }

  Future<Failure?> deleteList(String id) async {
    final result = await ref.read(deleteListUseCaseProvider)(id);
    if (!ref.mounted) return null;

    return result.fold(
      (failure) => failure,
      (_) {
        final current = state.value ?? const [];
        state = AsyncData(current.where((l) => l.id != id).toList());
        return null;
      },
    );
  }
}

/// Selected list IDs filter used by Calendar view (empty = follow list.showInCalendar).
@Riverpod(keepAlive: true)
class SelectedListFilterNotifier extends _$SelectedListFilterNotifier {
  @override
  Set<String> build() => const {};

  void toggle(String listId, List<CalendarListEntity> allLists) {
    final effective = state.isEmpty
        ? allLists.where((l) => l.showInCalendar).map((l) => l.id).toSet()
        : Set<String>.from(state);

    if (effective.contains(listId)) {
      effective.remove(listId);
    } else {
      effective.add(listId);
    }
    state = effective;
  }

  void clear() => state = const {};
}
