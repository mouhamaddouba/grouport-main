import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';

import '../../login_repository.dart';
import '../../presentation/screen/phone_verification_screen.dart';

class LoginController extends GetxController {
  LoginRepository loginRepository = LoginRepository();

  late final TextEditingController userNameController;
  late final TextEditingController passwordController;
  PhoneNumber phoneNumber = PhoneNumber(isoCode: 'SY');

  RxBool obscurePass = true.obs;
  RxBool loadingData = false.obs;

  AuthModes authMode = AuthModes.signUp;
  UserType userType = UserType.customer;

  final formKey = GlobalKey<FormState>();

  Future<void> loginUser() async {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }

    loadingData.value = true;
    bool didLogin = await loginRepository.loginUser(
      userPhoneNumber: phoneNumber.phoneNumber!,
      password: passwordController.text,
      userName: userNameController.text,
      authMode: authMode,
      userType: userType,
    );
    if (didLogin) {
      Get.to(() => const PhoneVerificationScreen());
    }
    loadingData.value = false;
  }

  changeUserType(UserType selectedType) {
    userType = selectedType;
    update();
  }

  @override
  void onInit() {
    userNameController = TextEditingController();
    passwordController = TextEditingController();
    super.onInit();
  }

  @override
  void onClose() {
    userNameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
