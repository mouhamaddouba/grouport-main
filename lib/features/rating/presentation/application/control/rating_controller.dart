import 'package:get/get.dart';
import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/features/network/repository/api_requests_repository.dart';

class RatingController extends GetxController {
  bool loadingData = false;
  bool sent = false;

  int ratingValue = 5;
  int extraPoints = 20;

  void changeRating(int newVal) {
    ratingValue = newVal;
    update();
  }

  void changeExtraPoints(int points) {
    extraPoints = points;
    update();
  }

  Future<void> rateUser({required int driverId}) async {
    loadingData = true;
    update();

    final ApiRequestsRepository apiRequestsRepository = ApiRequestsRepository();

    await apiRequestsRepository.postRequest(
      apiPath: ApiUrls.rateDriver,
      hasListResponse: true,
      requestBody: {
        'driver_user_id': driverId,
        'amount': extraPoints,
        'stars': ratingValue,
      },
    );

    loadingData = false;
    sent = true;
    update();
    final UserController userController = Get.find(
      tag: ControllerTags.userControllerTag,
    );
    userController.refreshUserInfo();
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    Get.back();
  }
}
