import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/motion/motion.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/features/driver_profile/presentation/screen/driver_profile_screen.dart';
import 'package:grouport/features/driver_statistics/presentation/screen/driver_statistics_screen.dart';
import 'package:grouport/features/map/presentation/screen/map_screen.dart';

import '../../application/control/home_screen_controller.dart';
import '../widget/app_bottom_navigation_bar.dart';
import '../widget/app_drawer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const double dockHeight = 84;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeScreenController>(
      init: HomeScreenController(),
      tag: ControllerTags.homeScreenControllerTag,
      builder: (homeScreenController) {
        return GetBuilder<UserController>(
          tag: ControllerTags.userControllerTag,
          builder: (userController) {
            final isDriver = userController.userData?.isDriver ?? false;
            final index = homeScreenController.activeHomeScreen.index;
            return Scaffold(
              extendBody: true,
              drawer: const AppDrawer(),
              body: Stack(
                children: [
                  Positioned.fill(
                    child: _SoftIndexedStack(
                      index: isDriver ? index : 0,
                      children: [
                        MapScreen(dockHeight: isDriver ? dockHeight : 0),
                        if (isDriver) ...[
                          const DriverStatisticsScreen(inDock: true),
                          const DriverProfileScreen(inDock: true),
                        ],
                      ],
                    ),
                  ),
                  if (isDriver)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: AppBottomNavigationBar(
                        currentIndex: index,
                        onTap: (i) =>
                            homeScreenController.changeActiveHomeScreen(i),
                      ),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

/// Keeps every tab alive and cross-fades between them with a small lift.
class _SoftIndexedStack extends StatelessWidget {
  const _SoftIndexedStack({required this.index, required this.children});

  final int index;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        for (var i = 0; i < children.length; i++)
          Positioned.fill(
            child: IgnorePointer(
              ignoring: i != index,
              child: TweenAnimationBuilder<double>(
                tween: Tween(end: i == index ? 1 : 0),
                duration: Motion.slow,
                curve: Motion.calm,
                child: TickerMode(enabled: i == index, child: children[i]),
                builder: (context, t, child) => Offstage(
                  offstage: t == 0 && i != index,
                  child: Opacity(
                    opacity: t,
                    child: Transform.translate(
                      offset: Offset(0, 14 * (1 - t)),
                      child: Transform.scale(
                        scale: 0.985 + 0.015 * t,
                        child: child,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
