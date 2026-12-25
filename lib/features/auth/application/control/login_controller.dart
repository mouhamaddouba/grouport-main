import 'package:get/get.dart';
import 'package:grouport/core/ui.dart';

import '../../login_repository.dart';
import '../../presentation/screen/phone_verification_screen.dart';

class CountryDial {
  const CountryDial(this.isoCode, this.dialCode, this.flag);
  final String isoCode;
  final String dialCode;
  final String flag;

  static const List<CountryDial> all = [
    CountryDial('SY', '+963', '🇸🇾'),
    CountryDial('TR', '+90', '🇹🇷'),
    CountryDial('AE', '+971', '🇦🇪'),
    CountryDial('DE', '+49', '🇩🇪'),
    CountryDial('SA', '+966', '🇸🇦'),
    CountryDial('JO', '+962', '🇯🇴'),
    CountryDial('LB', '+961', '🇱🇧'),
    CountryDial('EG', '+20', '🇪🇬'),
  ];
}

class LoginController extends GetxController {
  LoginRepository loginRepository = LoginRepository();

  late final TextEditingController userNameController;
  late final TextEditingController passwordController;
  late final TextEditingController phoneController;
  CountryDial country = CountryDial.all.first;

  RxBool obscurePass = true.obs;
  RxBool loadingData = false.obs;

  AuthModes authMode = AuthModes.signUp;
  UserType userType = UserType.customer;

  final formKey = GlobalKey<FormState>();

  /// Full international number, e.g. +963944000111.
  String get phoneNumber {
    var digits = phoneController.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.startsWith('0')) digits = digits.substring(1);
    return '${country.dialCode}$digits';
  }

  Future<void> loginUser() async {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();

    loadingData.value = true;
    final bool didLogin = await loginRepository.loginUser(
      userPhoneNumber: phoneNumber,
      password: passwordController.text,
      userName: userNameController.text.trim(),
      authMode: authMode,
      userType: userType,
    );
    loadingData.value = false;
    if (didLogin) {
      Get.to(() => const PhoneVerificationScreen());
    }
  }

  void changeAuthMode(AuthModes mode) {
    authMode = mode;
    update();
  }

  void changeUserType(UserType selectedType) {
    userType = selectedType;
    update();
  }

  void changeCountry(CountryDial dial) {
    country = dial;
    update();
  }

  /// Fills the form with one of the demo accounts.
  void useDemoAccount(UserType type) {
    authMode = AuthModes.signIn;
    country = CountryDial.all.first;
    phoneController.text = type == UserType.driver
        ? '944 000 222'
        : '944 000 111';
    passwordController.text = '12345678';
    update();
  }

  @override
  void onInit() {
    userNameController = TextEditingController();
    passwordController = TextEditingController();
    phoneController = TextEditingController();
    super.onInit();
  }

  @override
  void onClose() {
    userNameController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}
