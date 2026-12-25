import 'package:get/get.dart';

import '../../data/model/applied_user_model.dart';
import '../../repository/driver_trip_repository.dart';

class DriverTripController extends GetxController {
  bool loadingData = false;
  int? tripId;
  List<AppliedUserModel> appliedUsers = [];
  DriverTripRepository driverTripRepository = DriverTripRepository();

  Future<void> createTrip({required int destinationId}) async {
    appliedUsers = [];
    tripId = null;
    loadingData = true;
    update();
    tripId = await driverTripRepository.createTrip(
      destinationId: destinationId,
    );
    loadingData = false;
    update();
  }

  Future<void> startTrip() async {
    loadingData = true;
    update();
    await driverTripRepository.startTrip();
    loadingData = false;
    update();
  }

  void applyNewUser(AppliedUserModel newUser) {
    appliedUsers.add(newUser);
    update();
  }

  void removeUserFromTrip({required String userPhoneNumber}) {
    appliedUsers.removeWhere((element) => element.phone == userPhoneNumber);
    if (appliedUsers.isEmpty) {
      Get.until((route) => route.settings.name == '/HomeScreen');
    }
    update();
  }
}
