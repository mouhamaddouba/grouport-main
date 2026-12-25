import 'package:get/get.dart';
import 'package:grouport/core/ui.dart';
import 'package:easy_localization/easy_localization.dart' as locale;

import 'app_dialog_content.dart';
import 'soft_dialog.dart';

/// general themed messages dialog used in the app
Future<dynamic> showAppDialog(
  String message, {
  bool canBePopped = true,
  bool optionalWidgetFirst = false,
  Function? acceptFunction,
  Widget? optionalWidget,
  String? acceptMessage,
  BuildContext? context,
  String? image,
  String? title,
  IconData? icon,
}) {
  final acceptButtonTitle = acceptMessage ?? locale.tr('ok');

  void onPress() {
    if (acceptFunction == null) {
      if (canBePopped) Get.back();
    } else {
      acceptFunction();
    }
  }

  return showSoftDialog(
    PopScope(
      canPop: canBePopped,
      child: AppDialogContent(
        message: locale.tr(message),
        acceptButtonTitle: acceptButtonTitle,
        title: title,
        image: image,
        icon: icon,
        onPress: onPress,
        optionalWidget: optionalWidget,
        optionalWidgetFirst: optionalWidgetFirst,
      ),
    ),
    barrierDismissible: canBePopped,
  );
}
