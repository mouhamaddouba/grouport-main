import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' show LatLng;
import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/motion/soft_sheet.dart';
import 'package:grouport/features/driver_trip/data/model/destinations_path_model.dart';
import 'package:grouport/features/map/application/control/map_controller.dart';
import 'package:grouport/features/map/application/service/get_user_location.dart';
import 'package:grouport/features/network/repository/api_requests_repository.dart';

import '../presentation/screen/applied_passengers_screen.dart';
import '../presentation/screen/on_ride_screen.dart';

class DriverTripRepository {
  Future<int?> createTrip({required int destinationId, int? seats}) async {
    final Position position = await getLocation();
    final ApiRequestsRepository apiRequestsRepository = ApiRequestsRepository();
    final Map<String, dynamic>? response = await apiRequestsRepository
        .postRequest(
          apiPath: ApiUrls.createTripLink,
          requestBody: {
            'latitude': position.latitude,
            'longitude': position.longitude,
            'destination_id': destinationId,
            'seats': ?seats,
          },
        );
    if (response != null) {
      Get.until((route) => route.settings.name == '/HomeScreen');
      showSoftSheet(
        isDismissible: false,
        enableDrag: false,
        builder: (context) => const AppliedPassengersScreen(),
      );
      return (response['id'] as num?)?.toInt();
    }
    return null;
  }

  Future<bool> startTrip() async {
    final ApiRequestsRepository apiRequestsRepository = ApiRequestsRepository();
    final Map<String, dynamic>? response = await apiRequestsRepository
        .getRequest(apiPath: ApiUrls.startTripLink, hasListResponse: true);
    if (response != null) {
      final DestinationsPathModel destinationsPathModel =
          DestinationsPathModel.fromJson(response);

      Get.until((route) => route.settings.name == '/HomeScreen');
      if (Get.isRegistered<MapController>(
        tag: ControllerTags.mapControllerTag,
      )) {
        final MapController mapController = Get.find(
          tag: ControllerTags.mapControllerTag,
        );
        mapController.showRide(
          destinationsPathModel.response
              .map(
                (s) =>
                    LatLng(double.parse(s.latitude), double.parse(s.longitude)),
              )
              .toList(),
        );
      }
      showSoftSheet(
        isDismissible: false,
        enableDrag: false,
        builder: (context) =>
            OnRideScreen(destinationsPathModel: destinationsPathModel),
      );
      return true;
    }
    return false;
  }
}
