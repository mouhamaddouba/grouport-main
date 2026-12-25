import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/features/driver_profile/presentation/screen/driver_profile_screen.dart';
import 'package:grouport/features/driver_statistics/presentation/screen/driver_statistics_screen.dart';
import 'package:grouport/features/map/presentation/screen/map_screen.dart';

import '../../application/control/home_screen_controller.dart';
import '../widget/app_bottom_navigation_bar.dart';
import '../widget/app_drawer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeScreenController>(
      init: HomeScreenController(),
      tag: ControllerTags.homeScreenControllerTag,
      builder: (homeScreenController) {
        Widget activeScreen() {
          switch (homeScreenController.activeHomeScreen) {
            case HomeScreens.home:
              return const MapScreen();
            case HomeScreens.statistics:
              return const DriverStatisticsScreen();
            case HomeScreens.profile:
              return const DriverProfileScreen();
          }
        }

        return Scaffold(
          extendBody: true,
          drawer: const AppDrawer(),
          bottomNavigationBar: GetBuilder<UserController>(
            tag: ControllerTags.userControllerTag,
            builder: (userController) {
              if (userController.userData!.userType != 'customer') {
                return AppBottomNavigationBar(
                  currentIndex: homeScreenController.activeHomeScreen.index,
                  onTap: (index) =>
                      homeScreenController.changeActiveHomeScreen(index),
                );
              } else {
                return Container(height: 0);
              }
            },
          ),
          body: activeScreen(),
        );
      },
    );
  }
}
