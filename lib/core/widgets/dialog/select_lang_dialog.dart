import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/bottom_sheet_handle.dart';

import '../../constants/const_locales.dart';

/// Language picker sheet.
Future selectLangDialog() {
  return showSoftSheet(builder: (context) => const _LanguageSheet());
}

class _LanguageSheet extends StatelessWidget {
  const _LanguageSheet();

  static const _options = [
    (kArabicLocale, 'العربية', 'Arabic'),
    (kEnglishLocale, 'English', 'English'),
    (kGermanLocale, 'Deutsch', 'German'),
  ];

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final current = context.locale.languageCode;
    return SoftSheetBody(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            locale.tr(AppLocales.selectLanguage),
            style: context.text.headlineMedium,
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < _options.length; i++)
            FadeSlideIn(
              delay: Motion.stagger(i),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Pressable(
                  onTap: () async {
                    final l = _options[i].$1;
                    await context.setLocale(l);
                    await Get.updateLocale(l);
                    Get.back();
                  },
                  child: AnimatedContainer(
                    duration: Motion.base,
                    curve: Motion.calm,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: current == _options[i].$1.languageCode
                          ? p.laneSoft
                          : p.surfaceSoft,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: current == _options[i].$1.languageCode
                            ? p.lane.withValues(alpha: 0.4)
                            : p.line,
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(_options[i].$2, style: context.text.titleMedium),
                        const Spacer(),
                        AnimatedScale(
                          duration: Motion.base,
                          curve: Motion.calm,
                          scale: current == _options[i].$1.languageCode ? 1 : 0,
                          child: Icon(
                            Icons.check_circle_rounded,
                            color: p.lane,
                            size: 22,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
