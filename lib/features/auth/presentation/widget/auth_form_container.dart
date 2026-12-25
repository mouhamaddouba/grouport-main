import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/segmented_switch.dart';

import '../../application/control/login_controller.dart';
import '../../login_repository.dart';
import 'login_button.dart';
import 'phone_number_field.dart';
import 'role_picker.dart';

class AuthFormContainer extends StatelessWidget {
  const AuthFormContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(32),
        boxShadow: softShadow(p, lift: 1.1),
      ),
      child: GetBuilder<LoginController>(
        tag: ControllerTags.loginControllerTag,
        builder: (loginController) {
          final signUp = loginController.authMode == AuthModes.signUp;
          return Form(
            key: loginController.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SegmentedSwitch(
                  labels: [
                    locale.tr(AppLocales.signUp),
                    locale.tr(AppLocales.signIn),
                  ],
                  index: signUp ? 0 : 1,
                  onChanged: (i) => loginController.changeAuthMode(
                    i == 0 ? AuthModes.signUp : AuthModes.signIn,
                  ),
                ),
                AnimatedSize(
                  duration: Motion.slow,
                  curve: Motion.calm,
                  alignment: AlignmentDirectional.topCenter,
                  child: AnimatedSwitcher(
                    duration: Motion.base,
                    child: signUp
                        ? Column(
                            key: const ValueKey('signup-extra'),
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const SizedBox(height: 20),
                              _FieldLabel(locale.tr(AppLocales.iAm)),
                              RolePicker(
                                selected: loginController.userType,
                                onChanged: loginController.changeUserType,
                              ),
                              const SizedBox(height: 16),
                              _FieldLabel(locale.tr(AppLocales.name)),
                              TextFormField(
                                controller: loginController.userNameController,
                                textInputAction: TextInputAction.next,
                                decoration: InputDecoration(
                                  hintText: locale.tr(AppLocales.nameHint),
                                  prefixIcon: Icon(
                                    Icons.person_outline_rounded,
                                    color: p.inkMuted,
                                    size: 21,
                                  ),
                                ),
                                validator: (v) =>
                                    signUp && (v == null || v.trim().length < 2)
                                    ? locale.tr(AppLocales.nameRequired)
                                    : null,
                              ),
                            ],
                          )
                        : const SizedBox(
                            key: ValueKey('signin-extra'),
                            width: double.infinity,
                          ),
                  ),
                ),
                const SizedBox(height: 16),
                _FieldLabel(locale.tr(AppLocales.phoneNumber)),
                PhoneNumberField(hint: locale.tr(AppLocales.phoneNumberHint)),
                const SizedBox(height: 16),
                _FieldLabel(locale.tr(AppLocales.password)),
                Obx(
                  () => TextFormField(
                    controller: loginController.passwordController,
                    obscureText: loginController.obscurePass.value,
                    obscuringCharacter: '•',
                    decoration: InputDecoration(
                      hintText: locale.tr(AppLocales.passwordHint),
                      prefixIcon: Icon(
                        Icons.lock_outline_rounded,
                        color: p.inkMuted,
                        size: 21,
                      ),
                      suffixIcon: IconButton(
                        onPressed: () => loginController.obscurePass.toggle(),
                        icon: AnimatedSwitcher(
                          duration: Motion.quick,
                          child: Icon(
                            loginController.obscurePass.value
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            key: ValueKey(loginController.obscurePass.value),
                            color: p.inkMuted,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                    validator: (v) => v == null || v.length < 6
                        ? locale.tr(AppLocales.passwordShort)
                        : null,
                  ),
                ),
                const SizedBox(height: 22),
                LoginButton(loginController: loginController),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 6, bottom: 8),
      child: Text(text, style: context.text.labelMedium),
    );
  }
}
