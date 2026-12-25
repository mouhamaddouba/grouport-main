import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/bottom_sheet_handle.dart';

import '../../application/control/login_controller.dart';

class PhoneNumberField extends StatelessWidget {
  const PhoneNumberField({super.key, required this.hint});
  final String hint;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return GetBuilder<LoginController>(
      tag: ControllerTags.loginControllerTag,
      builder: (loginController) {
        return Directionality(
          textDirection: TextDirection.ltr,
          child: TextFormField(
            controller: loginController.phoneController,
            keyboardType: TextInputType.phone,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]')),
            ],
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: Pressable(
                onTap: () => _pickCountry(loginController),
                child: Container(
                  margin: const EdgeInsets.fromLTRB(8, 7, 10, 7),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: p.surface,
                    borderRadius: BorderRadius.circular(13),
                    border: Border.all(color: p.line),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        loginController.country.isoCode,
                        style: context.text.labelSmall?.copyWith(color: p.lane),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        loginController.country.dialCode,
                        style: context.text.titleSmall,
                      ),
                      Icon(
                        Icons.expand_more_rounded,
                        size: 18,
                        color: p.inkMuted,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            validator: (v) {
              final digits = (v ?? '').replaceAll(RegExp(r'[^0-9]'), '');
              return digits.length < 7
                  ? locale.tr(AppLocales.phoneInvalid)
                  : null;
            },
          ),
        );
      },
    );
  }

  void _pickCountry(LoginController controller) {
    showSoftSheet(
      builder: (context) => SoftSheetBody(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              locale.tr(AppLocales.chooseCountry),
              style: context.text.headlineMedium,
            ),
            const SizedBox(height: 12),
            for (var i = 0; i < CountryDial.all.length; i++)
              FadeSlideIn(
                delay: Motion.stagger(i),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 6),
                  leading: Text(
                    CountryDial.all[i].flag,
                    style: const TextStyle(fontSize: 22),
                  ),
                  title: Text(
                    CountryDial.all[i].isoCode,
                    style: context.text.titleMedium,
                  ),
                  trailing: Text(
                    CountryDial.all[i].dialCode,
                    textDirection: TextDirection.ltr,
                    style: context.text.bodyMedium,
                  ),
                  onTap: () {
                    controller.changeCountry(CountryDial.all[i]);
                    Get.back();
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
