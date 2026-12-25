import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_assets.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/features/driver_profile/presentation/screen/driver_profile_screen.dart';

import 'app_drawer_header.dart';
import 'drawer_item.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          const AppDrawerHeader(),
          DrawerItem(
            title: AppLocales.profile,
            iconPath: CoreIconAssets.profile,
            onTap: () => Get.to(() => const DriverProfileScreen()),
          ),
          DrawerItem(
            title: AppLocales.feedback,
            iconPath: CoreIconAssets.notification,
            onTap: () {},
          ),
          DrawerItem(
            title: AppLocales.logout,
            iconPath: CoreIconAssets.logOut,
            onTap: () {
              final UserController userController =
                  Get.find(tag: ControllerTags.userControllerTag);
              userController.signOutUser();
            },
          ),
        ],
      ),
    );
  }
}
