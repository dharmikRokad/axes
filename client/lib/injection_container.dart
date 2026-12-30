import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';

import 'package:axes_client/core/network/dio_client.dart';
import 'package:axes_client/core/storage/secure_storage_service.dart';
import 'package:axes_client/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:axes_client/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:axes_client/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:axes_client/features/auth/domain/repositories/auth_repository.dart';
import 'package:axes_client/features/auth/domain/usecases/auth_usecases.dart';
import 'package:axes_client/features/calendar/data/datasources/calendar_remote_datasource.dart';
import 'package:axes_client/features/calendar/data/repositories/calendar_repository_impl.dart';
import 'package:axes_client/features/calendar/domain/repositories/calendar_repository.dart';
import 'package:axes_client/features/calendar/domain/usecases/get_calendar_feed_usecase.dart';
import 'package:axes_client/features/countdowns/data/datasources/countdown_remote_datasource.dart';
import 'package:axes_client/features/countdowns/data/repositories/countdown_repository_impl.dart';
import 'package:axes_client/features/countdowns/domain/repositories/countdown_repository.dart';
import 'package:axes_client/features/countdowns/domain/usecases/countdown_usecases.dart';
import 'package:axes_client/features/events/data/datasources/event_remote_datasource.dart';
import 'package:axes_client/features/events/data/repositories/event_repository_impl.dart';
import 'package:axes_client/features/events/domain/repositories/event_repository.dart';
import 'package:axes_client/features/events/domain/usecases/event_usecases.dart';
import 'package:axes_client/features/habits/data/datasources/habit_remote_datasource.dart';
import 'package:axes_client/features/habits/data/repositories/habit_repository_impl.dart';
import 'package:axes_client/features/habits/domain/repositories/habit_repository.dart';
import 'package:axes_client/features/habits/domain/usecases/habit_usecases.dart';
import 'package:axes_client/features/lists/data/datasources/list_remote_datasource.dart';
import 'package:axes_client/features/lists/data/repositories/list_repository_impl.dart';
import 'package:axes_client/features/lists/domain/repositories/list_repository.dart';
import 'package:axes_client/features/lists/domain/usecases/list_usecases.dart';
import 'package:axes_client/features/onboarding/data/datasources/onboarding_local_datasource.dart';
import 'package:axes_client/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:axes_client/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:axes_client/features/onboarding/domain/usecases/onboarding_usecases.dart';
import 'package:axes_client/features/settings/data/datasources/settings_local_datasource.dart';
import 'package:axes_client/features/settings/data/datasources/settings_remote_datasource.dart';
import 'package:axes_client/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:axes_client/features/settings/domain/repositories/settings_repository.dart';
import 'package:axes_client/features/settings/domain/usecases/settings_usecases.dart';
import 'package:axes_client/features/today/data/datasources/today_remote_datasource.dart';
import 'package:axes_client/features/today/data/repositories/today_repository_impl.dart';
import 'package:axes_client/features/today/domain/repositories/today_repository.dart';
import 'package:axes_client/features/today/domain/usecases/get_today_summary_usecase.dart';

/// Shared dependency injection container registering abstractions, repositories,
/// datasources, and use cases for all features.
final GetIt sl = GetIt.instance;

/// Initializes application-wide singletons and feature dependencies.
Future<void> initDependencies() async {
  if (sl.isRegistered<DioClient>()) return;

  // Core
  sl.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );
  sl.registerLazySingleton<LocalStorageService>(
    () => SecureStorageService(sl()),
  );
  sl.registerLazySingleton<DioClient>(
    () => DioClient(storage: sl()),
  );
  sl.registerLazySingleton<Dio>(() => sl<DioClient>().dio);

  // Auth
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remote: sl(), local: sl()),
  );
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => GetCurrentUserUseCase(sl()));

  // Onboarding
  sl.registerLazySingleton<OnboardingLocalDataSource>(
    () => OnboardingLocalDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<OnboardingRepository>(
    () => OnboardingRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => GetOnboardingSeenUseCase(sl()));
  sl.registerLazySingleton(() => CompleteOnboardingUseCase(sl()));

  // Settings
  sl.registerLazySingleton<SettingsLocalDataSource>(
    () => SettingsLocalDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<SettingsRemoteDataSource>(
    () => SettingsRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(remote: sl(), local: sl()),
  );
  sl.registerLazySingleton(() => GetCachedPreferencesUseCase(sl()));
  sl.registerLazySingleton(() => SyncProfileUseCase(sl()));
  sl.registerLazySingleton(() => UpdateProfileUseCase(sl()));
  sl.registerLazySingleton(() => UpdatePreferencesUseCase(sl()));

  // Lists
  sl.registerLazySingleton<ListRemoteDataSource>(
    () => ListRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<ListRepository>(() => ListRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetListsUseCase(sl()));
  sl.registerLazySingleton(() => CreateListUseCase(sl()));
  sl.registerLazySingleton(() => UpdateListUseCase(sl()));
  sl.registerLazySingleton(() => DeleteListUseCase(sl()));

  // Events & Tasks
  sl.registerLazySingleton<EventRemoteDataSource>(
    () => EventRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<EventRepository>(() => EventRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetEventsUseCase(sl()));
  sl.registerLazySingleton(() => CreateEventUseCase(sl()));
  sl.registerLazySingleton(() => UpdateEventUseCase(sl()));
  sl.registerLazySingleton(() => DeleteEventUseCase(sl()));
  sl.registerLazySingleton(() => PostponeEventsUseCase(sl()));

  // Habits
  sl.registerLazySingleton<HabitRemoteDataSource>(
    () => HabitRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<HabitRepository>(() => HabitRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetHabitsUseCase(sl()));
  sl.registerLazySingleton(() => GetHabitDetailUseCase(sl()));
  sl.registerLazySingleton(() => CreateHabitUseCase(sl()));
  sl.registerLazySingleton(() => UpdateHabitUseCase(sl()));
  sl.registerLazySingleton(() => DeleteHabitUseCase(sl()));
  sl.registerLazySingleton(() => LogHabitUseCase(sl()));

  // Countdowns
  sl.registerLazySingleton<CountdownRemoteDataSource>(
    () => CountdownRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<CountdownRepository>(
    () => CountdownRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => GetCountdownsUseCase(sl()));
  sl.registerLazySingleton(() => GetCountdownDetailUseCase(sl()));
  sl.registerLazySingleton(() => CreateCountdownUseCase(sl()));
  sl.registerLazySingleton(() => UpdateCountdownUseCase(sl()));
  sl.registerLazySingleton(() => DeleteCountdownUseCase(sl()));

  // Today
  sl.registerLazySingleton<TodayRemoteDataSource>(
    () => TodayRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<TodayRepository>(() => TodayRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetTodaySummaryUseCase(sl()));

  // Calendar
  sl.registerLazySingleton<CalendarRemoteDataSource>(
    () => CalendarRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<CalendarRepository>(
    () => CalendarRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => GetCalendarFeedUseCase(sl()));
}
