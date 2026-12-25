// Grouport demo server.
//
//   cd backend && dart run bin/server.dart          # http://0.0.0.0:8080
//   PORT=9000 dart run bin/server.dart
//
// Point the app at it with
//   flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8080/api
// (10.0.2.2 is the host machine from the Android emulator.)
//
// It runs the same engine as the in-app demo backend, so both answer the
// original Grouport endpoints with the original JSON.

import 'dart:convert';
import 'dart:io';

// The engine is shared with the app, so it is imported by path.
// ignore: avoid_relative_lib_imports
import '../../lib/features/network/mock/mock_engine.dart';

Future<void> main(List<String> args) async {
  final port = int.tryParse(Platform.environment['PORT'] ?? '') ?? 8080;
  final engine = GrouportEngine();
  final server = await HttpServer.bind(InternetAddress.anyIPv4, port);
  stdout.writeln(
    'Grouport demo server on http://${server.address.host}:$port/api',
  );
  stdout.writeln(
    'Demo passenger +963944000111 / driver +963944000222, password 12345678',
  );

  await for (final request in server) {
    _handle(engine, request);
  }
}

Future<void> _handle(GrouportEngine engine, HttpRequest request) async {
  final res = request.response;
  res.headers
    ..set('Access-Control-Allow-Origin', '*')
    ..set(
      'Access-Control-Allow-Headers',
      'Authorization, Content-Type, Accept, Accept-Language',
    )
    ..set('Access-Control-Allow-Methods', 'GET, POST, OPTIONS')
    ..contentType = ContentType.json;

  if (request.method == 'OPTIONS') {
    res.statusCode = 204;
    await res.close();
    return;
  }

  var path = request.uri.path;
  for (final prefix in ['/groport/public/api', '/api']) {
    if (path.startsWith(prefix)) {
      path = path.substring(prefix.length);
      break;
    }
  }

  if (path == '/' || path.isEmpty) {
    res.write(jsonEncode({'name': 'Grouport demo server', 'status': 'ok'}));
    await res.close();
    return;
  }

  final body = <String, dynamic>{...request.uri.queryParameters};
  final raw = await utf8.decodeStream(request);
  if (raw.trim().isNotEmpty) {
    final type = request.headers.contentType?.mimeType ?? '';
    try {
      if (type.contains('json') || raw.trimLeft().startsWith('{')) {
        final decoded = jsonDecode(raw);
        if (decoded is Map) body.addAll(decoded.cast<String, dynamic>());
      } else {
        body.addAll(Uri.splitQueryString(raw));
      }
    } catch (_) {
      // Leave the body empty; the engine answers with a normal error code.
    }
  }

  final auth = request.headers.value('authorization');
  final lang = request.headers.value('accept-language') ?? 'en';
  final reply = engine.handle(
    request.method,
    path,
    body,
    token: auth?.replaceFirst('Bearer ', ''),
    lang: lang.split(RegExp('[-_,;]')).first,
  );

  if (path != '/pull-notifications') {
    stdout.writeln('${request.method} $path -> ${reply.status}');
  }
  res.statusCode = reply.status;
  res.write(jsonEncode(reply.body));
  await res.close();
}
