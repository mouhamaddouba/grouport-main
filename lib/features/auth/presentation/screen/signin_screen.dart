import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:grouport/features/auth/application/control/login_controller.dart';
import 'package:grouport/core/widgets/loading_icon.dart';
import 'package:grouport/features/auth/presentation/widget/screen_background.dart';
import 'package:grouport/features/auth/presentation/widget/user_agreement_text_button.dart';
import '../../../../core/constants/const_controller_tags.dart';
import '../widget/auth_form_container.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<LoginController>(
        init: LoginController(),
        tag: ControllerTags.loginControllerTag,
        builder: (loginController) => Stack(
          children: [
            SignInScreenBackground(loadingState: loginController.loadingData),
            SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(padding: EdgeInsets.only(bottom: 40.h)),
                    Obx(
                      () => LoadingIcon(
                        isLoading: loginController.loadingData.value,
                        size: 125.w,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          left: 16.w, right: 16.w, top: 70.h, bottom: 16.h),
                      child: const AuthFormContainer(),
                    ),
                    const UserAgreementTextButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
