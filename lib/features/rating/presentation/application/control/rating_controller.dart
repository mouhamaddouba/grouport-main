import 'package:get/get.dart';
import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/features/network/repository/api_requests_repository.dart';

class RatingController extends GetxController {
  bool loadingData = false;

  int ratingValue = 3;

  void changeRating(int newVal) {
    ratingValue = newVal;
    update();
  }

  void rateUser({required int driverId}) async {
    loadingData = true;
    update();

    ApiRequestsRepository apiRequestsRepository = ApiRequestsRepository();

    await apiRequestsRepository.postRequest(
      apiPath: ApiUrls.rateDriver,
      hasListResponse: true,
      requestBody: {
        'driver_user_id': driverId,
        'amount': 50,
        'stars': ratingValue,
      },
    );

    loadingData = false;
    update();
    Get.back();
  }
}
