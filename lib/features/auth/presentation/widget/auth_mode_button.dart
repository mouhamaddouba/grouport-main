import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/widgets/tab_indicator.dart';

class AuthModeButton extends StatefulWidget {
  const AuthModeButton(
      {super.key, required this.parentStateUpdate, required this.registerMode});
  final Function parentStateUpdate;
  final bool registerMode;

  @override
  State<AuthModeButton> createState() => _AuthModeButtonState();
}

class _AuthModeButtonState extends State<AuthModeButton> {
  final double width = 200.w;
  final double indicatorWidth = 50.w;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: width - (indicatorWidth * 0.15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () => widget.parentStateUpdate(true),
                child: Padding(
                  padding: EdgeInsets.only(bottom: 14.h, top: 31.h),
                  child: Text(
                    locale.tr(AppLocales.signUp),
                    style: Theme.of(context).textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              InkWell(
                onTap: () => widget.parentStateUpdate(false),
                child: Padding(
                  padding: EdgeInsets.only(bottom: 14.h, top: 31.h),
                  child: Text(
                    locale.tr(AppLocales.signIn),
                    style: Theme.of(context).textTheme.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
        TabIndicator(
          width: width,
          indicatorWidth: indicatorWidth,
          alignment: widget.registerMode
              ? AlignmentDirectional.centerStart
              : AlignmentDirectional.centerEnd,
          backgroundColor: Colors.transparent,
        ),
      ],
    );
  }
}
