import 'package:google_maps_flutter/google_maps_flutter.dart';

enum PinKind { destination, car }

/// Something drawn on the map, independent of the map engine.
class MapPin {
  MapPin({
    required this.id,
    required this.position,
    required this.label,
    required this.kind,
    required this.onTap,
    this.heading = 0,
  });

  final String id;
  final LatLng position;
  final String label;
  final PinKind kind;
  final void Function() onTap;
  final double heading;
}
