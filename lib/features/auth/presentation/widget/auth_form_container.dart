import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_colors.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';

import '../../application/control/login_controller.dart';
import '../../login_repository.dart';
import 'auth_mode_button.dart';
import 'login_button.dart';
import 'phone_number_field.dart';
import 'user_info_field.dart';

class AuthFormContainer extends StatelessWidget {
  const AuthFormContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: const [
          BoxShadow(
            color: ColorsManager.greyShadow,
            blurRadius: 15,
            offset: Offset(4, 5),
            spreadRadius: 0,
          )
        ],
        borderRadius: BorderRadius.circular(8),
      ),
      child: GetBuilder<LoginController>(
        tag: ControllerTags.loginControllerTag,
        builder: (loginController) {
          return Form(
            key: loginController.formKey,
            child: Column(
              children: [
                AuthModeButton(
                  registerMode: loginController.authMode == AuthModes.signUp,
                  parentStateUpdate: (isRegister) {
                    loginController.authMode =
                        isRegister ? AuthModes.signUp : AuthModes.signIn;
                    loginController.update();
                  },
                ),
                const Divider(thickness: 0.7),
                UserInfoField(
                  authMode: loginController.authMode,
                  controller: loginController.userNameController,
                  userInfoFieldTypes: UserInfoFieldTypes.name,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  child: UserInfoField(
                    authMode: loginController.authMode,
                    controller: loginController.passwordController,
                    userInfoFieldTypes: UserInfoFieldTypes.password,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 28),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: DropdownButton<UserType>(
                        underline: Container(height: 0),
                        isExpanded: true,
                        value: loginController.userType,
                        items: UserType.values
                            .map(
                              (e) => DropdownMenuItem(
                                value: e,
                                child: Text(e.name),
                              ),
                            )
                            .toList(),
                        onChanged: (value) => loginController.changeUserType(
                          value ?? UserType.customer,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: PhoneNumberField(
                    hint: locale.tr(AppLocales.phoneNumberHint),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    right: 24.w,
                    left: 24.w,
                    top: 30.h,
                    bottom: 40.h,
                  ),
                  child: LoginButton(loginController: loginController),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
