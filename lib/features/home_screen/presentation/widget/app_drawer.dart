import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/utilities/theme_controller.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/core/widgets/dialog/select_lang_dialog.dart';
import 'package:grouport/features/driver_profile/presentation/screen/driver_profile_screen.dart';
import 'package:grouport/features/driver_statistics/presentation/screen/driver_statistics_screen.dart';

import 'app_drawer_header.dart';
import 'drawer_item.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final UserController userController = Get.find(
      tag: ControllerTags.userControllerTag,
    );
    final items = [
      DrawerItem(
        title: AppLocales.profile,
        icon: Icons.person_outline_rounded,
        onTap: () {
          Navigator.of(context).pop();
          Get.to(() => const DriverProfileScreen());
        },
      ),
      DrawerItem(
        title: AppLocales.drivesHistory,
        icon: Icons.history_rounded,
        onTap: () {
          Navigator.of(context).pop();
          Get.to(() => const DriverStatisticsScreen());
        },
      ),
      DrawerItem(
        title: AppLocales.language,
        icon: Icons.translate_rounded,
        onTap: () {
          Navigator.of(context).pop();
          selectLangDialog();
        },
      ),
      GetBuilder<ThemeController>(
        tag: kThemeControllerTag,
        builder: (theme) => DrawerItem(
          title: theme.isDark ? AppLocales.lightMode : AppLocales.darkMode,
          icon: theme.isDark
              ? Icons.light_mode_outlined
              : Icons.dark_mode_outlined,
          onTap: theme.changeThemeMode,
        ),
      ),
      DrawerItem(
        title: AppLocales.feedback,
        icon: Icons.chat_bubble_outline_rounded,
        onTap: () {},
      ),
    ];
    return Drawer(
      width: 310,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadiusDirectional.horizontal(
          end: Radius.circular(36),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AppDrawerHeader(),
            const SizedBox(height: 10),
            for (var i = 0; i < items.length; i++)
              FadeSlideIn(
                delay: Motion.stagger(
                  i,
                  start: const Duration(milliseconds: 120),
                ),
                offset: const Offset(-16, 0),
                child: items[i],
              ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 16),
              child: DrawerItem(
                title: AppLocales.logout,
                icon: Icons.logout_rounded,
                color: p.coral,
                onTap: userController.signOutUser,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
