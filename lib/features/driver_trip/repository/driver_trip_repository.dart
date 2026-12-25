import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/features/driver_trip/data/model/destinations_path_model.dart';
import 'package:grouport/features/map/application/service/get_user_location.dart';
import 'package:grouport/features/network/repository/api_requests_repository.dart';

import '../presentation/screen/applied_passengers_screen.dart';
import '../presentation/screen/on_ride_screen.dart';

class DriverTripRepository {
  Future<int?> createTrip({required int destinationId}) async {
    Position position = await getLocation();
    ApiRequestsRepository apiRequestsRepository = ApiRequestsRepository();
    Map<String, dynamic>? response = await apiRequestsRepository.postRequest(
      apiPath: ApiUrls.createTripLink,
      requestBody: {
        'latitude': position.latitude,
        'longitude': position.longitude,
        'destination_id': destinationId,
      },
    );
    if (response != null) {
      Get.until((route) => route.settings.name == '/HomeScreen');
      showModalBottomSheet(
        context: Get.context!,
        isDismissible: false,
        backgroundColor: Colors.transparent,
        builder: (context) {
          return const AppliedPassengersScreen();
        },
      );
      return response['id'];
    }
    return null;
  }

  Future<void> startTrip() async {
    ApiRequestsRepository apiRequestsRepository = ApiRequestsRepository();
    Map<String, dynamic>? response = await apiRequestsRepository.getRequest(
      apiPath: ApiUrls.startTripLink,
      hasListResponse: true,
    );
    if (response != null) {
      DestinationsPathModel destinationsPathModel =
          DestinationsPathModel.fromJson(response);

      Get.until((route) => route.settings.name == '/HomeScreen');
      showModalBottomSheet(
        context: Get.context!,
        isDismissible: false,
        backgroundColor: Colors.transparent,
        builder: (context) {
          return OnRideScreen(destinationsPathModel: destinationsPathModel);
        },
      );
    }
  }
}
