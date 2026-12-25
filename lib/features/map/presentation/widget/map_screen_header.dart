import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/core/widgets/app_drawer_button.dart';

class MapScreenHeader extends StatelessWidget {
  const MapScreenHeader({super.key});

  String _greetingKey() {
    final h = DateTime.now().hour;
    if (h < 12) return AppLocales.goodMorning;
    if (h < 18) return AppLocales.goodAfternoon;
    return AppLocales.goodEvening;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
        child: GetBuilder<UserController>(
          tag: ControllerTags.userControllerTag,
          builder: (userController) {
            final user = userController.userData;
            final first = (user?.name ?? '').split(' ').first;
            return FadeSlideIn(
              offset: const Offset(0, -12),
              child: Row(
                children: [
                  const AppDrawerButton(),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      height: 46,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: p.surface,
                        borderRadius: BorderRadius.circular(23),
                        boxShadow: softShadow(p, lift: 0.55),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${locale.tr(_greetingKey())}, $first',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.text.titleSmall,
                            ),
                          ),
                          if (user?.points != null) ...[
                            Icon(Icons.toll_rounded, size: 17, color: p.amber),
                            const SizedBox(width: 4),
                            CountUp(
                              value: user!.points!,
                              style: context.text.titleSmall,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
