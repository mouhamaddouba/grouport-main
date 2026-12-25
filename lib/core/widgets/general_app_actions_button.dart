import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GeneralAppActionsButton extends StatelessWidget {
  GeneralAppActionsButton({
    Key? key,
    this.title,
    this.iconPath,
    required this.onTap,
    this.width,
    this.height,
    this.color,
    this.titleColor,
    this.showShadow = false,
    this.isOutLine = false,
  }) : super(key: key) {
    assert(title != null || iconPath != null);
  }
  final String? title;
  final String? iconPath;
  final VoidCallback onTap;
  final double? width;
  final double? height;
  final Color? color;
  final Color? titleColor;
  final bool showShadow;
  final bool isOutLine;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 610.w,
      height: height,
      decoration: BoxDecoration(
          border: isOutLine
              ? Border.all(
                  color: color ?? Theme.of(context).focusColor,
                  width: 3,
                )
              : null,
          color: isOutLine
              ? Theme.of(context).cardColor
              : color ?? Theme.of(context).focusColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: showShadow
              ? const [
                  BoxShadow(
                    offset: Offset(0, 6),
                    blurRadius: 20,
                  )
                ]
              : []),
      child: Material(
        borderRadius: BorderRadius.circular(12),
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: 20.h,
              ),
              child: title != null
                  ? Text(
                      title!,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: isOutLine
                                ? color ?? Theme.of(context).focusColor
                                : titleColor ??
                                    Theme.of(context).scaffoldBackgroundColor,
                          ),
                    )
                  : SvgPicture.asset(iconPath!, width: 24),
            ),
          ),
        ),
      ),
    );
  }
}
