import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/general_back_button.dart';
import 'package:grouport/core/widgets/grouport_mark.dart';
import 'package:grouport/features/auth/application/control/login_controller.dart';
import 'package:grouport/features/auth/presentation/widget/user_agreement_text_button.dart';
import 'package:grouport/features/intro_splash/presentation/widget/lane_backdrop.dart';

import '../../../../core/constants/const_controller_tags.dart';
import '../../login_repository.dart';
import '../widget/auth_form_container.dart';
import '../widget/demo_accounts_card.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      body: GetBuilder<LoginController>(
        init: LoginController(),
        tag: ControllerTags.loginControllerTag,
        builder: (loginController) {
          final signUp = loginController.authMode == AuthModes.signUp;
          return Stack(
            children: [
              const Positioned.fill(child: LaneBackdrop()),
              SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          if (Navigator.of(context).canPop())
                            const GeneralBackButton(),
                          const Spacer(),
                          const GrouportMark(size: 40),
                        ],
                      ),
                      const SizedBox(height: 26),
                      FadeSlideIn(
                        child: AnimatedSwitcher(
                          duration: Motion.base,
                          switchInCurve: Motion.calm,
                          transitionBuilder: (child, a) => FadeTransition(
                            opacity: a,
                            child: SlideTransition(
                              position: Tween(
                                begin: const Offset(0, 0.15),
                                end: Offset.zero,
                              ).animate(a),
                              child: child,
                            ),
                          ),
                          child: Text(
                            locale.tr(
                              signUp
                                  ? AppLocales.welcomeSignUp
                                  : AppLocales.welcomeSignIn,
                            ),
                            key: ValueKey(signUp),
                            style: context.text.displaySmall,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      FadeSlideIn(
                        delay: const Duration(milliseconds: 80),
                        child: Text(
                          locale.tr(AppLocales.welcomeSubtitle),
                          style: context.text.bodyLarge?.copyWith(
                            color: p.inkSoft,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const FadeSlideIn(
                        delay: Duration(milliseconds: 160),
                        offset: Offset(0, 24),
                        child: AuthFormContainer(),
                      ),
                      if (ApiConfig.useMockApi) ...[
                        const SizedBox(height: 14),
                        FadeSlideIn(
                          delay: const Duration(milliseconds: 260),
                          child: DemoAccountsCard(controller: loginController),
                        ),
                      ],
                      const SizedBox(height: 8),
                      const UserAgreementTextButton(),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
