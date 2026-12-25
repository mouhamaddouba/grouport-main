import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response, FormData;
import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/utilities/user_controller.dart';

import '../application/service/exception_handle/global_api_errors_handler.dart';
import '../application/service/exception_handle/server_error_exception_handler.dart';
import '../mock/mock_backend.dart';

class ApiRequestsRepository {
  static final Dio _sharedDio = createDio();

  final Dio _dio = _sharedDio;

  Map<String, dynamic> _headers({
    required bool hasAuthentication,
    Map<String, dynamic>? extraHeaders,
  }) {
    final headers = <String, dynamic>{
      'Accept': 'application/json',
      'Accept-Language': Get.locale?.languageCode ?? 'en',
    };
    if (hasAuthentication &&
        Get.isRegistered<UserController>(
          tag: ControllerTags.userControllerTag,
        )) {
      final UserController userController = Get.find(
        tag: ControllerTags.userControllerTag,
      );
      headers['Authorization'] = 'Bearer ${userController.userData?.apiToken}';
    }
    if (extraHeaders != null) headers.addAll(extraHeaders);
    return headers;
  }

  Map<String, dynamic>? _unwrap(
    Response response, {
    required bool hasListResponse,
    Function? onException,
    bool silent = false,
  }) {
    final data = response.data;
    if (data is Map && data['code'] == 200) {
      if (!hasListResponse && data['response'] is Map) {
        return Map<String, dynamic>.from(data['response']);
      }
      return {'response': data['response']};
    }
    final code = data is Map && data['code'] is int ? data['code'] as int : -1;
    if (onException != null) {
      onException.call(code);
    } else if (!silent) {
      handleGlobalApiErrors(code);
    }
    return null;
  }

  Future<Map<String, dynamic>?> getRequest({
    required String apiPath,
    bool hasAuthentication = true,
    bool hasListResponse = false,
    Map<String, dynamic>? extraHeaders,
    Function? onException,
    bool silent = false,
  }) async {
    try {
      final response = await _dio.get(
        ApiConfig.baseUrl + apiPath,
        options: Options(
          headers: _headers(
            hasAuthentication: hasAuthentication,
            extraHeaders: extraHeaders,
          ),
        ),
      );
      return _unwrap(
        response,
        hasListResponse: hasListResponse,
        onException: onException,
        silent: silent,
      );
    } on DioException catch (exception) {
      if (!silent) serverErrorExceptionHandler(exception);
      return null;
    }
  }

  Future<Map<String, dynamic>?> postRequest({
    required String apiPath,
    bool hasAuthentication = true,
    bool hasListResponse = false,
    Function? onException,
    Map<String, dynamic>? extraHeaders,
    Map<String, dynamic>? requestBody,
    Function? onSendProgress,
    FormData? formData,
  }) async {
    try {
      final response = await _dio.post(
        ApiConfig.baseUrl + apiPath,
        options: Options(
          headers: _headers(
            hasAuthentication: hasAuthentication,
            extraHeaders: extraHeaders,
          ),
        ),
        data: formData ?? requestBody,
        onSendProgress: (count, total) => onSendProgress?.call(count, total),
      );
      return _unwrap(
        response,
        hasListResponse: hasListResponse,
        onException: onException,
      );
    } on DioException catch (exception) {
      serverErrorExceptionHandler(exception);
      return null;
    }
  }
}
