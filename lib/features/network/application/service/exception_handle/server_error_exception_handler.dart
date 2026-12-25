import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/core/widgets/dialog/show_dialog.dart';

void serverErrorExceptionHandler(DioException dioException) {
  if (kDebugMode) {
    debugPrint('$dioException');
    debugPrint('${dioException.response}');
  }
  final int? statusCode = dioException.response?.statusCode;
  switch (statusCode) {
    case 401:
      final UserController userController = Get.find(
        tag: ControllerTags.userControllerTag,
      );
      userController.signOutUser();
      break;
    case null:
      showAppDialog(
        locale.tr(AppLocales.connectionErrorMessage),
        title: locale.tr(AppLocales.connectionErrorTitle),
      );
      break;
    default:
      showAppDialog(
        locale.tr(AppLocales.unknownErrorMessage, args: ['$statusCode']),
      );
  }
}
