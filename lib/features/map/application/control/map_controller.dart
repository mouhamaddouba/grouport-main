import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:grouport/core/constants/const_assets.dart';
import 'package:grouport/core/constants/const_colors.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/features/customer_drive/presentation/widget/choose_destination_view.dart';
import 'package:grouport/features/customer_drive/presentation/widget/trip_details_view.dart';
import 'package:grouport/features/destinations/data/model/destinations_model.dart';
import 'package:grouport/features/destinations/data/repository/destinations_repository.dart';
import 'package:grouport/features/driver_trip/presentation/screen/new_trip_screen.dart';
import 'package:grouport/features/map/data/repository/active_trips_repository.dart';
import '../../data/model/active_trips_model.dart';
import '../service/get_user_location.dart';
import 'package:widget_to_marker/widget_to_marker.dart';

class MapController extends GetxController {
  bool loadingData = true;

  Completer mapCompleter = Completer();

  Set<Marker> markers = {};
  bool isMyLocationEnabled = false;

  Future<void> getUserLocation() async {
    try {
      Position position = await getLocation();
      animateCameraToPosition(LatLng(position.latitude, position.longitude));
      isMyLocationEnabled = true;
      update();
    } catch (exception) {
      if (kDebugMode) {
        print(exception);
      }
    }
  }

  /// animates camera to the matched library name
  /// or user location if he enables location services
  Future<void> animateCameraToPosition(LatLng target) async {
    CameraPosition cameraPosition = CameraPosition(target: target, zoom: 14);
    CameraUpdate cameraUpdate = CameraUpdate.newCameraPosition(cameraPosition);
    GoogleMapController controller = await mapCompleter.future;
    controller.animateCamera(cameraUpdate);
  }

  Future<void> loadDestinations() async {
    markers.clear();
    loadingData = true;
    update();
    DestinationsRepository destinationsRepository = DestinationsRepository();
    DestinationsModel? destinationsModel =
        await destinationsRepository.getDestinations();
    if (destinationsModel != null) {
      for (var destination in destinationsModel.response) {
        markers.add(
          Marker(
            markerId: MarkerId(destination.id.toString()),
            position: LatLng(
              double.parse(destination.latitude),
              double.parse(destination.longitude),
            ),
            onTap: () {
              showModalBottomSheet(
                context: Get.context!,
                backgroundColor: Colors.transparent,
                isDismissible: false,
                builder: (context) {
                  final UserController userController =
                      Get.find(tag: ControllerTags.userControllerTag);
                  if (userController.userData!.userType == 'driver') {
                    return NewTripScreen(destination: destination);
                  } else {
                    return ChooseDestinationView(destination: destination);
                  }
                },
              );
            },
            icon: await Container(
              decoration: BoxDecoration(
                color: ColorsManager.primaryBlue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(5),
                child: Text(
                  destination.name,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ).toBitmapDescriptor(),
          ),
        );
      }
    }

    loadingData = false;
    update();
  }

  Future<void> loadActiveTrips() async {
    markers.clear();
    loadingData = true;
    update();

    ActiveTripsRepository activeTripsRepository = ActiveTripsRepository();

    ActiveTripsModel? activeTrips =
        await activeTripsRepository.loadActiveTrips();

    if (activeTrips != null) {
      for (var trip in activeTrips.response) {
        markers.add(
          Marker(
            markerId: MarkerId(trip.id.toString()),
            position: LatLng(
              double.parse(trip.latitude),
              double.parse(trip.longitude),
            ),
            onTap: () {
              showModalBottomSheet(
                context: Get.context!,
                backgroundColor: Colors.transparent,
                isDismissible: false,
                builder: (context) {
                  return TripDetailsView(
                    tripInfo: trip,
                  );
                },
              );
            },
            icon: await Container(
              decoration: BoxDecoration(
                color: ColorsManager.primaryBlue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(5),
                child: SvgPicture.asset(CoreIconAssets.car),
              ),
            ).toBitmapDescriptor(),
          ),
        );
      }
    }

    loadingData = false;
    update();
  }

  @override
  void onInit() {
    getUserLocation();
    loadDestinations();

    super.onInit();
  }
}
