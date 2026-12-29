import 'package:dio/dio.dart';

import 'package:axes_client/core/extensions/datetime_extensions.dart';
import 'package:axes_client/core/network/dio_error_mapper.dart';
import 'package:axes_client/features/habits/data/models/habit_model.dart';
import 'package:axes_client/features/habits/domain/repositories/habit_repository.dart';

abstract interface class HabitRemoteDataSource {
  Future<List<HabitModel>> getHabits({
    DateTime? date,
    bool includeArchived = false,
  });

  Future<HabitModel> getHabitDetail(String id);
  Future<HabitModel> createHabit(CreateHabitParams params);
  Future<HabitModel> updateHabit(UpdateHabitParams params);
  Future<void> deleteHabit(String id);

  Future<({HabitLogModel log, int currentStreak})> logHabit({
    required String habitId,
    required String dateKey,
    double? value,
    double? incrementBy,
    bool? completed,
    String? note,
  });
}

class HabitRemoteDataSourceImpl implements HabitRemoteDataSource {
  HabitRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<HabitModel>> getHabits({
    DateTime? date,
    bool includeArchived = false,
  }) async {
    try {
      final response = await _dio.get<List<dynamic>>(
        '/habits',
        queryParameters: {
          if (date != null) 'date': date.dateKey,
          if (includeArchived) 'includeArchived': 'true',
        },
      );
      return (response.data ?? const [])
          .whereType<Map<dynamic, dynamic>>()
          .map(Map<String, dynamic>.from)
          .map(HabitModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<HabitModel> getHabitDetail(String id) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/habits/$id');
      return HabitModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<HabitModel> createHabit(CreateHabitParams params) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/habits',
        data: {
          'name': params.name.trim(),
          'startDate': params.startDate.toUtc().toIso8601String(),
          'description': params.description,
          'icon': params.icon,
          'color': params.color,
          'section': params.section,
          'frequencyType': params.frequencyType.name,
          'weekDays': params.weekDays,
          'intervalDays': params.intervalDays,
          'weeklyTarget': params.weeklyTarget,
          if (params.goalDays != null) 'goalDays': params.goalDays,
          'goal': HabitGoalModel.fromEntity(params.goal).toJson(),
          'reminders': params.reminders,
          'constantReminder': params.constantReminder,
          'autoPopupLog': params.autoPopupLog,
          'showInCalendar': params.showInCalendar,
        },
      );
      return HabitModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<HabitModel> updateHabit(UpdateHabitParams params) async {
    try {
      final response = await _dio.patch<Map<String, dynamic>>(
        '/habits/${params.id}',
        data: {
          if (params.name != null) 'name': params.name!.trim(),
          if (params.description != null) 'description': params.description,
          if (params.icon != null) 'icon': params.icon,
          if (params.color != null) 'color': params.color,
          if (params.section != null) 'section': params.section,
          if (params.frequencyType != null)
            'frequencyType': params.frequencyType!.name,
          if (params.weekDays != null) 'weekDays': params.weekDays,
          if (params.intervalDays != null) 'intervalDays': params.intervalDays,
          if (params.weeklyTarget != null) 'weeklyTarget': params.weeklyTarget,
          if (params.clearGoalDays)
            'goalDays': null
          else if (params.goalDays != null)
            'goalDays': params.goalDays,
          if (params.startDate != null)
            'startDate': params.startDate!.toUtc().toIso8601String(),
          if (params.goal != null)
            'goal': HabitGoalModel.fromEntity(params.goal!).toJson(),
          if (params.reminders != null) 'reminders': params.reminders,
          if (params.constantReminder != null)
            'constantReminder': params.constantReminder,
          if (params.autoPopupLog != null) 'autoPopupLog': params.autoPopupLog,
          if (params.showInCalendar != null)
            'showInCalendar': params.showInCalendar,
          if (params.archived != null) 'archived': params.archived,
        },
      );
      return HabitModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<void> deleteHabit(String id) async {
    try {
      await _dio.delete<void>('/habits/$id');
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  @override
  Future<({HabitLogModel log, int currentStreak})> logHabit({
    required String habitId,
    required String dateKey,
    double? value,
    double? incrementBy,
    bool? completed,
    String? note,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/habits/$habitId/logs',
        data: {
          'dateKey': dateKey,
          'value': ?value,
          'incrementBy': ?incrementBy,
          'completed': ?completed,
          'note': ?note,
        },
      );
      final data = response.data!;
      final log = HabitLogModel.fromJson(
        Map<String, dynamic>.from(data['log'] as Map),
      );
      final streak = (data['currentStreak'] as num?)?.toInt() ?? 0;
      return (log: log, currentStreak: streak);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }
}
