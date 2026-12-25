import 'dart:async';
import 'dart:math' as math;

import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/motion/soft_sheet.dart';
import 'package:grouport/core/services/handle_run_time_errors.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/features/customer_drive/presentation/widget/choose_destination_view.dart';
import 'package:grouport/features/customer_drive/presentation/widget/trip_details_view.dart';
import 'package:grouport/features/destinations/data/model/destinations_model.dart';
import 'package:grouport/features/destinations/data/repository/destinations_repository.dart';
import 'package:grouport/features/driver_trip/presentation/screen/new_trip_screen.dart';
import 'package:grouport/features/map/data/repository/active_trips_repository.dart';
import 'package:grouport/features/network/mock/mock_engine.dart';

import '../../data/model/active_trips_model.dart';
import '../../data/model/map_pin.dart';
import '../service/get_user_location.dart';

enum MapMode { destinations, drivers, ride }

class MapController extends GetxController {
  bool loadingData = true;
  bool loadFailed = false;

  Completer<GoogleMapController> mapCompleter = Completer();

  /// Everything shown on the map; each map engine draws these its own way.
  List<MapPin> pins = [];
  bool isMyLocationEnabled = false;

  MapMode mode = MapMode.destinations;
  List<SingleDestination> destinations = [];
  List<SingleTrip> activeTrips = [];
  SingleDestination? chosenDestination;

  /// Where the camera should rest; the map animates towards it.
  LatLng cameraTarget = const LatLng(
    GrouportEngine.demoLat,
    GrouportEngine.demoLng,
  );
  double cameraZoom = 13.2;
  LatLng? userPosition;

  /// Lane drawn on the map (choosing a destination, or a running ride).
  List<LatLng> route = [];

  bool get isDriver {
    final UserController userController = Get.find(
      tag: ControllerTags.userControllerTag,
    );
    return userController.userData?.isDriver ?? false;
  }

  Future<void> getUserLocation() async {
    try {
      final Position position = await getLocation();
      userPosition = LatLng(position.latitude, position.longitude);
      animateCameraToPosition(userPosition!, zoom: 14.2);
      isMyLocationEnabled = true;
      update();
    } catch (exception) {
      handleRuntimeExceptions(exception);
    }
  }

  /// animates camera to the target position
  Future<void> animateCameraToPosition(LatLng target, {double? zoom}) async {
    cameraTarget = target;
    if (zoom != null) cameraZoom = zoom;
    update();
    if (!mapCompleter.isCompleted) return;
    final CameraPosition cameraPosition = CameraPosition(
      target: target,
      zoom: cameraZoom,
    );
    final GoogleMapController controller = await mapCompleter.future;
    controller.animateCamera(CameraUpdate.newCameraPosition(cameraPosition));
  }

  void openDestination(SingleDestination destination) {
    chosenDestination = destination;
    final target = LatLng(
      double.parse(destination.latitude),
      double.parse(destination.longitude),
    );
    if (userPosition != null) route = [userPosition!, target];
    animateCameraToPosition(_between(userPosition, target), zoom: 13.6);
    showSoftSheet(
      builder: (context) => isDriver
          ? NewTripScreen(destination: destination)
          : ChooseDestinationView(destination: destination),
    ).then((_) {
      if (mode == MapMode.destinations) {
        route = [];
        update();
      }
    });
  }

  void openTrip(SingleTrip trip) {
    animateCameraToPosition(
      LatLng(double.parse(trip.latitude), double.parse(trip.longitude)),
      zoom: 14.6,
    );
    showSoftSheet(builder: (context) => TripDetailsView(tripInfo: trip));
  }

  LatLng _between(LatLng? a, LatLng b) => a == null
      ? b
      : LatLng((a.latitude + b.latitude) / 2, (a.longitude + b.longitude) / 2);

  Future<void> loadDestinations() async {
    pins = [];
    route = [];
    mode = MapMode.destinations;
    chosenDestination = null;
    loadingData = true;
    loadFailed = false;
    update();
    final DestinationsRepository destinationsRepository =
        DestinationsRepository();
    final DestinationsModel? destinationsModel = await destinationsRepository
        .getDestinations();
    if (destinationsModel != null) {
      destinations = destinationsModel.response;
      pins = destinations
          .map(
            (destination) => MapPin(
              id: 'd${destination.id}',
              position: LatLng(
                double.parse(destination.latitude),
                double.parse(destination.longitude),
              ),
              label: destination.name,
              kind: PinKind.destination,
              onTap: () => openDestination(destination),
            ),
          )
          .toList();
    } else {
      loadFailed = true;
    }

    loadingData = false;
    update();
  }

  Future<void> loadActiveTrips() async {
    pins = [];
    mode = MapMode.drivers;
    loadingData = true;
    update();

    final ActiveTripsRepository activeTripsRepository = ActiveTripsRepository();
    final ActiveTripsModel? activeTrips = await activeTripsRepository
        .loadActiveTrips();

    if (activeTrips != null) {
      activeTrips.response.sort(
        (a, b) => (a.distanceKm ?? 99).compareTo(b.distanceKm ?? 99),
      );
      this.activeTrips = activeTrips.response;
      var i = 0;
      pins = activeTrips.response.map((trip) {
        i++;
        return MapPin(
          id: 't${trip.id}',
          position: LatLng(
            double.parse(trip.latitude),
            double.parse(trip.longitude),
          ),
          label: trip.driver.name,
          kind: PinKind.car,
          heading: (i * 1.3) % (2 * math.pi),
          onTap: () => openTrip(trip),
        );
      }).toList();
      if (userPosition != null) {
        animateCameraToPosition(userPosition!, zoom: 14.4);
      }
    }

    loadingData = false;
    update();
  }

  /// Shows the running ride as a lane through every stop.
  void showRide(List<LatLng> stops) {
    mode = MapMode.ride;
    pins = [];
    route = [?userPosition, ...stops];
    if (stops.isNotEmpty) {
      animateCameraToPosition(_between(userPosition, stops.last), zoom: 13.4);
    }
    update();
  }

  @override
  void onInit() {
    getUserLocation();
    loadDestinations();
    super.onInit();
  }
}
