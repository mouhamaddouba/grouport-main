import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:grouport/core/constants/const_assets.dart';
import 'package:grouport/core/constants/const_colors.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/features/home_screen/presentation/screen/home_screen.dart';

import 'intro_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  getHomeScreen() async {
    final UserController userController =
        Get.find(tag: ControllerTags.userControllerTag);
    bool loggedIn = await userController.checkUserToken();
    if (loggedIn) {
      Get.offAll(() => const HomeScreen());
    } else {
      Get.offAll(() => const IntroScreen());
    }
  }

  @override
  void initState() {
    getHomeScreen();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primaryBlue,
      body: Stack(
        children: [
          Positioned(
            bottom: 0,
            child: SvgPicture.asset(
              CoreIconAssets.buildings,
              width: MediaQuery.of(context).size.width,
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(CoreIconAssets.logo),
                Text(
                  'Grouport',
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(color: Theme.of(context).splashColor),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
