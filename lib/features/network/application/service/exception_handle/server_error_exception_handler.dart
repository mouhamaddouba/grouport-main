import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/core/widgets/dialog/show_dialog.dart';

void serverErrorExceptionHandler(DioException dioException) {
  if (kDebugMode) {
    print(dioException);
    print(dioException.response);
  }
  int? statusCode = dioException.response?.statusCode;
  switch (statusCode) {
    case 401:
      final UserController userController = Get.find(
        tag: ControllerTags.userControllerTag,
      );
      userController.signOutUser();

      break;
    default:
      showAppDialog(
        'un known error code $statusCode',
      );
  }
}
