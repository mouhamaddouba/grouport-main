import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';

import '../../application/control/login_controller.dart';

class PhoneNumberField extends StatelessWidget {
  const PhoneNumberField({super.key, required this.hint});
  final String hint;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(
      tag: ControllerTags.loginControllerTag,
      builder: (loginController) {
        return InternationalPhoneNumberInput(
          autoValidateMode: AutovalidateMode.onUserInteraction,
          hintText: hint,
          initialValue: PhoneNumber(isoCode: 'SY'),
          onInputChanged: (PhoneNumber value) {
            loginController.phoneNumber = value;
          },
        );
      },
    );
  }
}
