import 'package:axes_server/middleware/auth_middleware.dart';
import 'package:dart_frog/dart_frog.dart';

/// Protects `/countdowns/*` routes with JWT authentication.
Handler middleware(Handler handler) => handler.use(requireAuth);
