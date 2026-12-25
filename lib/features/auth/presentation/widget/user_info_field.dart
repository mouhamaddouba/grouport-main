import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/constants/const_durations.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';

import '../../login_repository.dart';

enum UserInfoFieldTypes { name, password }

class UserInfoField extends StatelessWidget {
  const UserInfoField({
    Key? key,
    required this.authMode,
    required this.controller,
    required this.userInfoFieldTypes,
  }) : super(key: key);
  final AuthModes authMode;
  final UserInfoFieldTypes userInfoFieldTypes;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedCrossFade(
      firstChild: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Container(
          constraints: BoxConstraints(
            minWidth: 402.w,
            minHeight: 64.h,
          ),
          child: TextFormField(
            controller: controller,
            decoration: InputDecoration(
              hintText: locale.tr(
                userInfoFieldTypes == UserInfoFieldTypes.name
                    ? AppLocales.nameHint
                    : AppLocales.passwordHint,
              ),
            ),
          ),
        ),
      ),
      secondChild: Padding(
        padding: EdgeInsets.symmetric(horizontal: 35.w),
        child: Container(
          constraints: BoxConstraints(
            minWidth: 402.w,
            minHeight: 64.h,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                locale.tr(AppLocales.signInHint),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ),
      crossFadeState: authMode == AuthModes.signUp ||
              userInfoFieldTypes == UserInfoFieldTypes.password
          ? CrossFadeState.showFirst
          : CrossFadeState.showSecond,
      duration: CoreDuration.animationDuration,
    );
  }
}
