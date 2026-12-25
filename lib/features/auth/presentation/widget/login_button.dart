import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';

import '../../application/control/login_controller.dart';
import '../../login_repository.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({super.key, required this.loginController});
  final LoginController loginController;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Hero(
        tag: 'signInButton',
        child: GeneralAppActionsButton(
          title: locale.tr(
            loginController.authMode == AuthModes.signUp
                ? AppLocales.createAccount
                : AppLocales.signIn,
          ),
          trailingIcon: Icons.arrow_forward_rounded,
          loading: loginController.loadingData.value,
          onTap: () => loginController.loginUser(),
        ),
      );
    });
  }
}
