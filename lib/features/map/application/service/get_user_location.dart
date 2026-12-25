import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/helpers/locartion_controller.dart';

Future<Position> getLocation() async {
  final LocationController locationController = Get.put(
    LocationController(),
    tag: ControllerTags.mapControllerTag,
  );
  final Position position = await locationController.getUserLocation();
  return position;
}
