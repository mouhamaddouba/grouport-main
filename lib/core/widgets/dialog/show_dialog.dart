import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;

import 'app_dialog_content.dart';

/// general themed messages dialog used in the app
showAppDialog(
  String message, {
  bool canBePopped = true,
  bool optionalWidgetFirst = false,
  Function? acceptFunction,
  Widget? optionalWidget,
  String? acceptMessage,
  BuildContext? context,
  String? image,
  String? title,
}) {
  final acceptButtonTitle = acceptMessage ?? locale.tr('accept');

  void onPress() {
    if (acceptFunction == null) {
      if (canBePopped) {
        Get.back();
      }
    } else {
      acceptFunction();
    }
  }

  return Get.dialog(
    WillPopScope(
      onWillPop: () async {
        return canBePopped;
      },
      child: AppDialogContent(
        message: message,
        acceptButtonTitle: acceptButtonTitle,
        title: title,
        image: image,
        onPress: onPress,
        optionalWidget: optionalWidget,
        optionalWidgetFirst: optionalWidgetFirst,
      ),
    ),
    barrierDismissible: canBePopped,
  );
}
