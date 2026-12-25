import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/constants/const_colors.dart';

showAcceptAbleDialog({
  required String message,
  required Function agreeFunction,
  Function? onCancel,
  String? subtitle,
  String? cancelMessage,
  String? acceptMessage,
  Widget? optionalWidget,
  bool canBePopped = true,
  bool closeOnAccept = true,
  bool hideImage = false,
  BuildContext? context,
  String? image,
}) {
  return Get.generalDialog(
    barrierLabel: locale.tr('cancel'),
    barrierDismissible: canBePopped,
    pageBuilder: (context, animation, secondaryAnimation) {
      onPressCancel() {
        if (closeOnAccept) {
          Get.back();
        }
        if (onCancel != null) {
          onCancel();
        }
      }

      void onPressAccept() {
        if (closeOnAccept) {
          Get.back();
        }
        agreeFunction();
      }

      Widget dialogContent() {
        return AcceptableDialog(
          message: message,
          subtitle: subtitle,
          context: context,
          acceptMessage: acceptMessage,
          cancelMessage: cancelMessage,
          onPressAccept: onPressAccept,
          onPressCancel: onPressCancel,
          optionalWidget: optionalWidget,
        );
      }

      return WillPopScope(
        onWillPop: () async {
          return canBePopped;
        },
        child: dialogContent(),
      );
    },
  );
}

class AcceptableDialog extends StatelessWidget {
  const AcceptableDialog({
    super.key,
    required this.message,
    required this.onPressAccept,
    this.onPressCancel,
    this.subtitle,
    this.cancelMessage,
    this.acceptMessage,
    this.optionalWidget,
    this.context,
  });
  final String message;
  final VoidCallback onPressAccept;
  final VoidCallback? onPressCancel;
  final String? subtitle;
  final String? cancelMessage;
  final String? acceptMessage;
  final Widget? optionalWidget;
  final bool closeOnAccept = true;
  final bool hideImage = false;
  final BuildContext? context;

  @override
  Widget build(BuildContext context) {
    const Color actionsTextColor = ColorsManager.primaryBlue;
    return Container(
      margin: MediaQuery.of(context).viewInsets,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Material(
              color: ColorsManager.white,
              borderRadius: BorderRadius.circular(15),
              child: SizedBox(
                width: Get.size.width * 0.75,
                child: Column(
                  children: [
                    if (message.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 50.w),
                        child: Text(
                          message,
                          textAlign: TextAlign.center,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                    if (subtitle != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8.0,
                          horizontal: 20,
                        ),
                        child: Text(
                          subtitle!,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    optionalWidget ?? Container(),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: TextButton(
                              onPressed: onPressCancel,
                              child: Text(
                                cancelMessage ?? locale.tr('cancel'),
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(
                                        color:
                                            actionsTextColor.withOpacity(0.6)),
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: onPressAccept,
                            child: Text(
                              acceptMessage ?? locale.tr('accept'),
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(color: actionsTextColor),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
