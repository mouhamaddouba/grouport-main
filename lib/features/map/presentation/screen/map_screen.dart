import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/features/map/presentation/widget/map_screen_footer.dart';

import '../../application/control/map_controller.dart';
import '../widget/map_screen_header.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  @override
  Widget build(BuildContext context) {
    LatLng initialPosition = const LatLng(0, 0);

    return GetBuilder<MapController>(
        init: MapController(),
        tag: ControllerTags.mapControllerTag,
        builder: (controller) {
          return Stack(
            children: [
              GoogleMap(
                mapType: MapType.normal,
                initialCameraPosition: CameraPosition(target: initialPosition),
                markers: controller.markers,
                onMapCreated: (GoogleMapController googleMapController) {
                  controller.mapCompleter.complete(googleMapController);
                },
                myLocationEnabled: controller.isMyLocationEnabled,
                myLocationButtonEnabled: false,
                zoomControlsEnabled: false,
                mapToolbarEnabled: false,
              ),
              const MapScreenHeader(),
              Positioned(
                bottom: 100,
                child: SizedBox(
                  width: 360.w,
                  child: MapScreenFooter(mapController: controller),
                ),
              ),
            ],
          );
        });
  }
}
