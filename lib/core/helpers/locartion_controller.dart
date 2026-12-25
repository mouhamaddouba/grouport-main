import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/core/widgets/app_toast.dart';
import 'package:grouport/features/network/mock/mock_engine.dart';

class LocationController extends GetxController {
  /// Position used by the demo backend, so the demo map and the demo drivers
  /// stay around the same streets wherever the phone really is.
  static Position demoPosition() => Position(
    latitude: GrouportEngine.demoLat,
    longitude: GrouportEngine.demoLng,
    timestamp: DateTime.now(),
    accuracy: 5,
    altitude: 690,
    altitudeAccuracy: 1,
    heading: 0,
    headingAccuracy: 1,
    speed: 0,
    speedAccuracy: 0,
  );

  /// Determine the current position of the device.
  ///
  /// When the location services are not enabled or permissions
  /// are denied the `Future` will return an error.
  Future<Position> getUserLocation() async {
    if (ApiConfig.useMockApi) return demoPosition();

    final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      showAppToast(locale.tr('location_disabled'), kind: ToastKind.warning);
      return Future.error('Location services are disabled.');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        showAppToast(
          locale.tr('location_permission_reason'),
          kind: ToastKind.warning,
        );
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      showAppToast(
        locale.tr('location_permission_reason'),
        kind: ToastKind.warning,
      );
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }

    return await Geolocator.getCurrentPosition();
  }
}
