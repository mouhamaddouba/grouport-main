import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/core/widgets/app_toast.dart';
import 'package:grouport/features/map/application/control/map_controller.dart';

import '../../data/model/applied_user_model.dart';
import '../../repository/driver_trip_repository.dart';

class DriverTripController extends GetxController {
  bool loadingData = false;
  int? tripId;
  int seats = 3;
  bool onRide = false;
  List<AppliedUserModel> appliedUsers = [];
  DriverTripRepository driverTripRepository = DriverTripRepository();

  void changeSeats(int count) {
    seats = count;
    update();
  }

  Future<void> createTrip({required int destinationId}) async {
    appliedUsers = [];
    tripId = null;
    onRide = false;
    loadingData = true;
    update();
    tripId = await driverTripRepository.createTrip(
      destinationId: destinationId,
      seats: seats,
    );
    loadingData = false;
    update();
  }

  Future<void> startTrip() async {
    loadingData = true;
    update();
    onRide = await driverTripRepository.startTrip();
    loadingData = false;
    update();
  }

  void applyNewUser(AppliedUserModel newUser) {
    if (appliedUsers.any((u) => u.phone == newUser.phone)) return;
    appliedUsers.add(newUser);
    update();
  }

  void removeUserFromTrip({required String userPhoneNumber}) {
    appliedUsers.removeWhere((element) => element.phone == userPhoneNumber);
    if (appliedUsers.isEmpty) finishTrip();
    update();
  }

  /// Closes the ride sheets and brings the map back to the destinations.
  void finishTrip({bool showMessage = true}) {
    final wasOnRide = onRide;
    onRide = false;
    tripId = null;
    Get.until((route) => route.settings.name == '/HomeScreen');
    if (Get.isRegistered<MapController>(tag: ControllerTags.mapControllerTag)) {
      final MapController mapController = Get.find(
        tag: ControllerTags.mapControllerTag,
      );
      mapController.loadDestinations();
    }
    final UserController userController = Get.find(
      tag: ControllerTags.userControllerTag,
    );
    userController.refreshUserInfo();
    if (showMessage && wasOnRide) {
      showAppToast(
        locale.tr(AppLocales.tripCompleteMessage),
        title: locale.tr(AppLocales.tripComplete),
        kind: ToastKind.reward,
      );
    }
    update();
  }
}
