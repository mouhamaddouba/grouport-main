import 'dart:async';

import 'package:google_maps_flutter/google_maps_flutter.dart';

Future<LatLng> getSelectedMapLocation({required Completer mapCompleter}) async {
  GoogleMapController googleMapController = await mapCompleter.future;
  LatLngBounds latLngBounds = await googleMapController.getVisibleRegion();
  double lat =
      (latLngBounds.northeast.latitude + latLngBounds.southwest.latitude) / 2.0;
  double lon =
      (latLngBounds.northeast.longitude + latLngBounds.southwest.longitude) /
          2.0;
  return LatLng(lat, lon);
}
