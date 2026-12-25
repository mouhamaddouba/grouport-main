import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grouport/core/constants/const_colors.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/core/widgets/secondary_appbar.dart';
import 'package:grouport/features/home_screen/presentation/screen/home_screen.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class PhoneVerificationScreen extends StatelessWidget {
  const PhoneVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SecondaryAppBar(
        title: locale.tr(AppLocales.phoneVerification),
        subtitle: locale.tr(AppLocales.enterVerificationCode),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: 80.h, left: 40.w, right: 40.w),
              child: PinCodeTextField(
                appContext: context,
                length: 4,
                autoFocus: true,
                textStyle: Theme.of(context).textTheme.headlineLarge,
                animationType: AnimationType.scale,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.underline,
                  fieldWidth: 50.w,
                  activeFillColor: Colors.yellow,
                  inactiveColor: ColorsManager.semiGrey,
                ),
                keyboardType: TextInputType.number,
                animationDuration: const Duration(milliseconds: 300),
                controller: TextEditingController(),
                obscureText: true,
                obscuringCharacter: '◉',
                hintStyle: Theme.of(context).textTheme.headlineLarge,
                onCompleted: (value) {
                  Get.offAll(() => const HomeScreen());
                },
              ),
            ),
            const Spacer(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 35.w, vertical: 35.h),
              child: GeneralAppActionsButton(
                  title: locale.tr(AppLocales.next), onTap: () {}),
            ),
          ],
        ),
      ),
    );
  }
}
