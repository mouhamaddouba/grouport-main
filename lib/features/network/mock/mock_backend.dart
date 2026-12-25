import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:grouport/core/constants/const_api_url.dart';

import 'mock_engine.dart';

/// Holds the in-app demo backend.
class MockBackend {
  MockBackend._();

  static GrouportEngine engine = GrouportEngine();

  /// Simulated network latency; tests set it to zero.
  static Duration Function() latency = () =>
      Duration(milliseconds: 380 + math.Random().nextInt(320));

  static void reset({DateTime Function()? clock}) {
    engine = GrouportEngine(clock: clock);
  }
}

/// Answers every request with [MockBackend.engine] instead of the network.
class MockApiInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    var path = options.path;
    if (path.startsWith(ApiConfig.baseUrl)) {
      path = path.substring(ApiConfig.baseUrl.length);
    } else {
      final uri = Uri.tryParse(path);
      if (uri != null && uri.hasScheme) path = uri.path;
      final i = path.indexOf('/api/');
      if (i >= 0) path = path.substring(i + 4);
    }

    final data = options.data;
    final body = <String, dynamic>{};
    if (data is Map) {
      body.addAll(data.map((k, v) => MapEntry('$k', v)));
    } else if (data is FormData) {
      for (final f in data.fields) {
        body[f.key] = f.value;
      }
    }
    body.addAll(options.queryParameters);

    final delay = MockBackend.latency();
    if (delay > Duration.zero) await Future<void>.delayed(delay);

    final auth = options.headers['Authorization']?.toString();
    final lang = options.headers['Accept-Language']?.toString() ?? 'en';
    final reply = MockBackend.engine.handle(
      options.method,
      path,
      body,
      token: auth?.replaceFirst('Bearer ', ''),
      lang: lang.split(RegExp('[-_,;]')).first,
    );
    if (kDebugMode && path != ApiUrls.pullNotificationsLink) {
      debugPrint('[mock api] ${options.method} $path -> ${reply.status}');
    }

    final response = Response<dynamic>(
      requestOptions: options,
      statusCode: reply.status,
      data: reply.body,
    );
    if (reply.status >= 200 && reply.status < 300) {
      handler.resolve(response);
    } else {
      handler.reject(
        DioException(
          requestOptions: options,
          response: response,
          type: DioExceptionType.badResponse,
        ),
      );
    }
  }
}

Dio createDio() {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );
  if (ApiConfig.usesInAppMock) dio.interceptors.add(MockApiInterceptor());
  return dio;
}
