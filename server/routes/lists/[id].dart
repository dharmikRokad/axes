import 'dart:io';

import 'package:axes_server/middleware/auth_middleware.dart';
import 'package:axes_server/models/calendar_list.dart';
import 'package:axes_server/repositories/list_repository.dart';
import 'package:axes_server/utils/request_helpers.dart';
import 'package:dart_frog/dart_frog.dart';

/// Handles `GET /lists/:id`, `PATCH /lists/:id`, and `DELETE /lists/:id`.
Future<Response> onRequest(RequestContext context, String id) async {
  final authUser = context.read<AuthenticatedUser>();
  final listRepo = context.read<ListRepository>();

  if (context.request.method == HttpMethod.get) {
    final list = await listRepo.getListById(id, authUser.id);
    if (list == null) {
      return jsonError(HttpStatus.notFound, 'List not found');
    }
    return Response.json(body: list.toJson());
  }

  if (context.request.method == HttpMethod.patch) {
    final body = await readJsonMap(context);
    if (body == null) {
      return jsonError(HttpStatus.badRequest, 'Invalid JSON body');
    }

    ListViewType? viewType;
    if (body.containsKey('viewType')) {
      final raw = body['viewType'] as String?;
      viewType = ListViewType.values.cast<ListViewType?>().firstWhere(
            (v) => v?.name == raw,
            orElse: () => null,
          );
      if (viewType == null) {
        return jsonError(HttpStatus.badRequest, 'Invalid viewType');
      }
    }

    final updated = await listRepo.updateList(
      id,
      authUser.id,
      name: body['name'] as String?,
      color: body['color'] as String?,
      icon: body['icon'] as String?,
      viewType: viewType,
      showInCalendar: body['showInCalendar'] as bool?,
      sortOrder: (body['sortOrder'] as num?)?.toInt(),
    );
    if (updated == null) {
      return jsonError(HttpStatus.notFound, 'List not found');
    }
    return Response.json(body: updated.toJson());
  }

  if (context.request.method == HttpMethod.delete) {
    try {
      final deleted = await listRepo.deleteList(id, authUser.id);
      if (!deleted) {
        return jsonError(HttpStatus.notFound, 'List not found');
      }
      return Response(statusCode: HttpStatus.noContent);
    } on FormatException catch (e) {
      return jsonError(HttpStatus.badRequest, e.message);
    }
  }

  return methodNotAllowed();
}
