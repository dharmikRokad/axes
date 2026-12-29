import 'dart:io';

import 'package:axes_server/middleware/auth_middleware.dart';
import 'package:axes_server/models/calendar_list.dart';
import 'package:axes_server/repositories/list_repository.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Handles `GET /lists` and `POST /lists`.
Future<Response> onRequest(RequestContext context) async {
  final authUser = context.read<AuthenticatedUser>();
  final listRepo = context.read<ListRepository>();

  if (context.request.method == HttpMethod.get) {
    await listRepo.ensureInboxList(authUser.id);
    final lists = await listRepo.getLists(authUser.id);
    final counts = await listRepo.getIncompleteItemCounts(authUser.id);

    final body = lists.map((list) {
      final json = list.toJson();
      json['incompleteCount'] = counts[list.id] ?? 0;
      return json;
    }).toList();

    return Response.json(body: body);
  }

  if (context.request.method == HttpMethod.post) {
    final body = await readJsonMap(context);
    if (body == null) {
      return jsonError(HttpStatus.badRequest, 'Invalid JSON body');
    }

    final name = (body['name'] as String?)?.trim();
    if (name == null || name.isEmpty) {
      return jsonError(HttpStatus.badRequest, 'List name is required');
    }

    final viewTypeStr = body['viewType'] as String?;
    final viewType = ListViewType.values.firstWhere(
      (v) => v.name == viewTypeStr,
      orElse: () => ListViewType.list,
    );

    final created = await listRepo.createList(
      ownerId: authUser.id,
      name: name,
      color: (body['color'] as String?) ?? '#3B82F6',
      icon: (body['icon'] as String?) ?? 'list',
      viewType: viewType,
      showInCalendar: (body['showInCalendar'] as bool?) ?? true,
      sortOrder: (body['sortOrder'] as num?)?.toInt(),
    );

    final json = created.toJson();
    json['incompleteCount'] = 0;
    return Response.json(statusCode: HttpStatus.created, body: json);
  }

  return methodNotAllowed();
}
