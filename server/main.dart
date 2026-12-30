import 'dart:io';

import 'package:dart_frog/dart_frog.dart';

/// Custom server entrypoint binding IPv4 (`0.0.0.0`) for container hosts.
Future<HttpServer> run(Handler handler, InternetAddress ip, int port) {
  return serve(handler, InternetAddress.anyIPv4, port);
}
