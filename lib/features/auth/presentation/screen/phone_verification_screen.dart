import 'dart:async';

import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/core/widgets/secondary_appbar.dart';
import 'package:grouport/features/home_screen/presentation/screen/home_screen.dart';

import '../widget/otp_boxes.dart';

class PhoneVerificationScreen extends StatefulWidget {
  const PhoneVerificationScreen({super.key});

  @override
  State<PhoneVerificationScreen> createState() =>
      _PhoneVerificationScreenState();
}

class _PhoneVerificationScreenState extends State<PhoneVerificationScreen> {
  final TextEditingController codeController = TextEditingController();
  Timer? _timer;
  int _seconds = 45;
  bool _verified = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      if (_seconds == 0) {
        t.cancel();
      } else {
        setState(() => _seconds--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    codeController.dispose();
    super.dispose();
  }

  Future<void> _complete(String value) async {
    if (value.length < 4 || _verified) return;
    HapticFeedback.mediumImpact();
    setState(() => _verified = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    Get.offAll(() => const HomeScreen());
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final UserController userController = Get.find(
      tag: ControllerTags.userControllerTag,
    );
    final phone = userController.userData?.phone ?? '';
    return Scaffold(
      body: SecondaryAppBar(
        title: locale.tr(AppLocales.phoneVerification),
        subtitle: locale.tr(
          AppLocales.codeSentTo,
          args: ['\u2066$phone\u2069'],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 36),
              FadeSlideIn(
                delay: const Duration(milliseconds: 120),
                child: OtpBoxes(
                  controller: codeController,
                  length: 4,
                  verified: _verified,
                  onCompleted: _complete,
                ),
              ),
              const SizedBox(height: 22),
              AnimatedSwitcher(
                duration: Motion.base,
                child: _verified
                    ? Row(
                        key: const ValueKey('ok'),
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.verified_rounded, color: p.sage, size: 20),
                          const SizedBox(width: 6),
                          Text(
                            locale.tr(AppLocales.verified),
                            style: context.text.titleSmall?.copyWith(
                              color: p.sage,
                            ),
                          ),
                        ],
                      )
                    : Text(
                        _seconds > 0
                            ? locale.tr(
                                AppLocales.resendIn,
                                args: [
                                  '0:${_seconds.toString().padLeft(2, '0')}',
                                ],
                              )
                            : locale.tr(AppLocales.resendCode),
                        key: ValueKey(_seconds > 0),
                        style: context.text.bodyMedium,
                      ),
              ),
              if (ApiConfig.useMockApi) ...[
                const SizedBox(height: 18),
                Text(
                  locale.tr(AppLocales.demoOtpHint),
                  style: context.text.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ],
              const Spacer(),
              GeneralAppActionsButton(
                title: locale.tr(AppLocales.next),
                loading: _verified,
                onTap: () => _complete(codeController.text),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
