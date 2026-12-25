import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/features/driver_trip/data/model/applied_user_model.dart';
import 'package:grouport/features/map/application/control/map_controller.dart';
import 'package:grouport/features/map/application/service/get_user_location.dart';
import 'package:grouport/features/network/repository/api_requests_repository.dart';
import 'package:grouport/features/rating/presentation/screen/rating_screen.dart';

class CustomerTripController extends GetxController {
  bool isPendingConfirm = false;
  bool loadingData = false;

  Future<void> setTripDestination({required int destinationId}) async {
    loadingData = true;
    update();

    Position position = await getLocation();

    ApiRequestsRepository apiRequestsRepository = ApiRequestsRepository();

    Map<String, dynamic>? response = await apiRequestsRepository.postRequest(
      apiPath: ApiUrls.setTripDestinationLink,
      hasListResponse: true,
      requestBody: {
        'latitude': position.latitude,
        'longitude': position.longitude,
        'destination_id': destinationId,
      },
    );

    if (response != null && response['response'].runtimeType == List) {
      Get.back();
      final MapController mapController =
          Get.find(tag: ControllerTags.mapControllerTag);
      mapController.loadActiveTrips();
    }

    loadingData = false;
    update();
  }

  Future<void> sendConfirmToDriver({required int tripId}) async {
    loadingData = true;
    update();

    ApiRequestsRepository apiRequestsRepository = ApiRequestsRepository();
    Map<String, dynamic>? response = await apiRequestsRepository.postRequest(
      apiPath: ApiUrls.sendConfirmToDriverLink,
      hasListResponse: true,
      requestBody: {
        'trip_id': tripId,
      },
    );

    if (response != null && response['response'].runtimeType == List) {
      isPendingConfirm = true;
    }

    loadingData = false;
    update();
  }

  Future<void> dropFromTrip(
      {required int tripId, required AppliedUserModel driverDetails}) async {
    loadingData = true;
    update();

    ApiRequestsRepository apiRequestsRepository = ApiRequestsRepository();
    Map<String, dynamic>? response = await apiRequestsRepository.postRequest(
      apiPath: ApiUrls.dropFromTripLink,
      hasListResponse: true,
      requestBody: {
        'trip_id': tripId,
      },
    );

    if (response != null && response['response'].runtimeType == List) {
      Get.until((route) => route.settings.name == '/HomeScreen');
      Get.to(
        () => RatingScreen(
          driverDetails: driverDetails,
        ),
      );
    }

    loadingData = false;
    update();
  }
}
