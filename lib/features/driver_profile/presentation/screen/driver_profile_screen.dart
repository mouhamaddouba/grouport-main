import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:easy_localization/easy_localization.dart'
    show BuildContextEasyLocalizationExtension;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/utilities/theme_controller.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/core/widgets/app_toast.dart';
import 'package:grouport/core/widgets/car_details_container.dart';
import 'package:grouport/core/widgets/dialog/select_lang_dialog.dart';
import 'package:grouport/core/widgets/secondary_appbar.dart';
import 'package:grouport/core/widgets/surface_card.dart';
import 'package:grouport/core/widgets/user_avatar.dart';

import '../widget/profile_item.dart';

class DriverProfileScreen extends StatelessWidget {
  const DriverProfileScreen({super.key, this.inDock = false});

  final bool inDock;

  static const _languageNames = {
    'ar': 'العربية',
    'en': 'English',
    'de': 'Deutsch',
  };

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      body: SecondaryAppBar(
        title: locale.tr(AppLocales.profile),
        centerTitle: true,
        backIcon: inDock ? const SizedBox(width: 46, height: 46) : null,
        child: GetBuilder<UserController>(
          tag: ControllerTags.userControllerTag,
          builder: (userController) {
            final user = userController.userData;
            final isDriver = user?.isDriver ?? false;
            return ListView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(20, 6, 20, inDock ? 120 : 30),
              children: [
                FadeSlideIn(
                  child: Column(
                    children: [
                      Breathing(
                        min: 0.98,
                        child: UserAvatar(
                          name: user?.name ?? '',
                          size: 96,
                          ring: true,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        user?.name ?? '',
                        style: context.text.headlineMedium,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SoftChip(
                            icon: isDriver
                                ? Icons.directions_car_filled_rounded
                                : Icons.hail_rounded,
                            label: locale.tr(
                              isDriver
                                  ? AppLocales.driver
                                  : AppLocales.passenger,
                            ),
                            color: p.lane,
                            background: p.laneSoft,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            user?.phone ?? '',
                            textDirection: TextDirection.ltr,
                            style: context.text.bodyMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                FadeSlideIn(
                  delay: Motion.stagger(1),
                  child: SurfaceCard(
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: p.amberSoft,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(Icons.toll_rounded, color: p.amber),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                locale.tr(AppLocales.myPoints),
                                style: context.text.bodyMedium,
                              ),
                              CountUp(
                                value: user?.points ?? 0,
                                style: context.text.headlineLarge,
                              ),
                            ],
                          ),
                        ),
                        Pressable(
                          onTap: () => showAppToast(
                            locale.tr(AppLocales.pointsRequestSent),
                            kind: ToastKind.reward,
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: p.lane,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              locale.tr(
                                isDriver
                                    ? AppLocales.withdrawPoints
                                    : AppLocales.chargePoints,
                              ),
                              style: context.text.labelMedium?.copyWith(
                                color: p.onLane,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (isDriver && user?.car != null) ...[
                  const SizedBox(height: 14),
                  FadeSlideIn(
                    delay: Motion.stagger(2),
                    child: SurfaceCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            locale.tr(AppLocales.myCar),
                            style: context.text.labelMedium,
                          ),
                          const SizedBox(height: 12),
                          CarDetailsContainer(car: user!.car),
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 22),
                FadeSlideIn(
                  delay: Motion.stagger(3),
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: 6,
                      bottom: 8,
                    ),
                    child: Text(
                      locale.tr(AppLocales.settings),
                      style: context.text.labelMedium,
                    ),
                  ),
                ),
                FadeSlideIn(
                  delay: Motion.stagger(4),
                  child: SurfaceCard(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      children: [
                        ProfileItem(
                          icon: Icons.translate_rounded,
                          title: locale.tr(AppLocales.language),
                          value: _languageNames[context.locale.languageCode],
                          onTap: () => selectLangDialog(),
                        ),
                        GetBuilder<ThemeController>(
                          tag: kThemeControllerTag,
                          builder: (theme) => ProfileItem(
                            icon: Icons.dark_mode_outlined,
                            title: locale.tr(AppLocales.darkMode),
                            onTap: theme.changeThemeMode,
                            trailing: Switch.adaptive(
                              value: theme.isDark,
                              activeTrackColor: p.lane,
                              onChanged: (_) => theme.changeThemeMode(),
                            ),
                          ),
                        ),
                        ProfileItem(
                          icon: Icons.shield_outlined,
                          title: locale.tr(AppLocales.termsPrivacy),
                          onTap: () {},
                        ),
                        ProfileItem(
                          icon: Icons.support_agent_rounded,
                          title: locale.tr(AppLocales.contactUs),
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                FadeSlideIn(
                  delay: Motion.stagger(5),
                  child: SurfaceCard(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: ProfileItem(
                      icon: Icons.logout_rounded,
                      title: locale.tr(AppLocales.logout),
                      color: p.coral,
                      trailing: const SizedBox.shrink(),
                      onTap: () => userController.signOutUser(),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
