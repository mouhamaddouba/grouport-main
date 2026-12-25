import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/utilities/user_controller.dart';

import '../../data/model/trip_history_model.dart';
import '../../data/repository/trips_history_repository.dart';

class StatisticsController extends GetxController {
  bool loadingData = true;
  bool loadFailed = false;
  List<TripHistoryItem> history = [];

  int get totalPoints => history.fold(0, (a, b) => a + b.points);
  int get totalPassengers => history.fold(0, (a, b) => a + b.passengers.length);
  double get totalKm => history.fold(0.0, (a, b) => a + (b.distanceKm ?? 0));

  Future<void> load() async {
    loadingData = true;
    loadFailed = false;
    update();
    final UserController userController = Get.find(
      tag: ControllerTags.userControllerTag,
    );
    userController.refreshUserInfo();
    final result = await TripsHistoryRepository().loadHistory();
    history = result ?? [];
    loadFailed = result == null;
    loadingData = false;
    update();
  }

  @override
  void onInit() {
    load();
    super.onInit();
  }
}
