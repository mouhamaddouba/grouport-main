import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response, FormData;
import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/utilities/user_controller.dart';

import '../application/service/exception_handle/global_api_errors_handler.dart';
import '../application/service/exception_handle/server_error_exception_handler.dart';

class ApiRequestsRepository {
  final Dio _dio = Dio();
  final Map<String, dynamic> defaultHeaders = {'Accept': 'application/json'};

  Future<Map<String, dynamic>?> getRequest({
    required String apiPath,
    bool hasAuthentication = true,
    bool hasListResponse = false,
    Map<String, dynamic>? extraHeaders,
    Function? onException,
  }) async {
    Map<String, dynamic> requestHeaders = defaultHeaders;
    if (hasAuthentication) {
      final UserController userController =
          Get.find(tag: ControllerTags.userControllerTag);
      String? apiToken = userController.userData?.apiToken;
      requestHeaders.addAll({
        'Authorization': 'Bearer $apiToken',
      });
    }
    if (extraHeaders != null) {
      requestHeaders.addAll(extraHeaders);
    }
    Response response = await _dio.get(
      ApiUrls.domainLink + apiPath,
      options: Options(
        headers: requestHeaders,
      ),
    );
    if (response.data['code'] == 200) {
      if (!hasListResponse) {
        return response.data['response'];
      } else {
        return {'response': response.data['response']};
      }
    } else {
      if (onException != null) {
        onException.call(response.data['code']);
      } else {
        handleGlobalApiErrors(response.data['code']);
      }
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
    Map<String, dynamic> requestHeaders = defaultHeaders;
    if (hasAuthentication) {
      final UserController userController =
          Get.find(tag: ControllerTags.userControllerTag);
      String? apiToken = userController.userData?.apiToken;
      requestHeaders.addAll({
        'Authorization': 'Bearer $apiToken',
      });
    }
    if (extraHeaders != null) {
      requestHeaders.addAll(extraHeaders);
    }
    try {
      Response response = await _dio.post(
        ApiUrls.domainLink + apiPath,
        options: Options(
          headers: requestHeaders,
        ),
        data: formData ?? requestBody,
        onSendProgress: (count, total) => onSendProgress?.call(count, total),
      );

      if (response.data['code'] == 200) {
        if (!hasListResponse) {
          return response.data['response'];
        } else {
          return {'response': response.data['response']};
        }
      } else {
        if (onException != null) {
          onException.call(response.data['code']);
        } else {
          handleGlobalApiErrors(response.data['code']);
        }
        return null;
      }
    } catch (exception) {
      exception as DioException;
      serverErrorExceptionHandler(exception);
      return null;
    }
  }
}
