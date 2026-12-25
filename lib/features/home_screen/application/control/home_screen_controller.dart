import 'package:get/get.dart';

enum HomeScreens { home, statistics, profile }

class HomeScreenController extends GetxController {
  HomeScreens activeHomeScreen = HomeScreens.home;

  void changeActiveHomeScreen(int screenIndex) {
    activeHomeScreen = HomeScreens.values[screenIndex];
    update();
  }
}
