import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:grouport/core/constants/const_assets.dart';

class AppDialogContent extends StatelessWidget {
  const AppDialogContent({
    super.key,
    required this.message,
    required this.acceptButtonTitle,
    this.title,
    this.image,
    this.onPress,
    this.optionalWidget,
    this.optionalWidgetFirst = false,
  });
  final String message;
  final String? title;
  final String? image;
  final VoidCallback? onPress;
  final String acceptButtonTitle;
  final Widget? optionalWidget;
  final bool optionalWidgetFirst;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.all(18.0),
          child: Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.7,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 32.h),
                    child: optionalWidgetFirst
                        ? optionalWidget ?? Container()
                        : SvgPicture.asset(
                            image ?? CoreIconAssets.logo,
                            width: 200.w,
                          ),
                  ),
                  if (title != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8.0,
                        horizontal: 20,
                      ),
                      child: Text(
                        title!,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                  if (message.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8.0,
                        horizontal: 20,
                      ),
                      child: Text(
                        message,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  if (!optionalWidgetFirst) optionalWidget ?? Container(),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: onPress,
                          child: Text(
                            acceptButtonTitle,
                            style: Theme.of(context).textTheme.labelLarge,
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
    );
  }
}
