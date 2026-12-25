import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

import '../../application/control/map_controller.dart';
import '../../data/model/map_pin.dart';
import 'route_canvas_map.dart';

/// The live Google map runs on Android, where the project has a Maps key.
/// Everywhere else (web, iOS without a key, tests) the drawn map is used.
/// `--dart-define=USE_LIVE_MAP=false` forces the drawn map on Android too.
bool get useLiveMap =>
    !forceDrawnMap &&
    const bool.fromEnvironment('USE_LIVE_MAP', defaultValue: true) &&
    !kIsWeb &&
    defaultTargetPlatform == TargetPlatform.android;

/// Set by tests, which cannot host the native Google map view.
bool forceDrawnMap = false;

class AppMapView extends StatelessWidget {
  const AppMapView({super.key, required this.controller, this.bottomInset = 0});

  final MapController controller;
  final double bottomInset;

  @override
  Widget build(BuildContext context) {
    final highlighted = controller.chosenDestination == null
        ? null
        : 'd${controller.chosenDestination!.id}';
    if (!useLiveMap) {
      return RouteCanvasMap(
        pins: controller.pins,
        cameraTarget: controller.cameraTarget,
        cameraZoom: controller.cameraZoom,
        user: controller.userPosition,
        route: controller.route,
        riding: controller.mode == MapMode.ride,
        highlightedPinId: highlighted,
        bottomInset: bottomInset,
      );
    }
    return _LiveMap(
      controller: controller,
      highlighted: highlighted,
      bottomInset: bottomInset,
    );
  }
}

class _LiveMap extends StatefulWidget {
  const _LiveMap({
    required this.controller,
    required this.highlighted,
    required this.bottomInset,
  });

  final MapController controller;
  final String? highlighted;
  final double bottomInset;

  @override
  State<_LiveMap> createState() => _LiveMapState();
}

class _LiveMapState extends State<_LiveMap> {
  final Map<String, BitmapDescriptor> _icons = {};
  Set<Marker> _markers = {};
  List<MapPin>? _builtFor;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _buildMarkers();
  }

  @override
  void didUpdateWidget(_LiveMap old) {
    super.didUpdateWidget(old);
    _buildMarkers();
  }

  Future<void> _buildMarkers() async {
    final pins = widget.controller.pins;
    if (identical(pins, _builtFor) && _builtHighlight == widget.highlighted) {
      return;
    }
    _builtFor = pins;
    _builtHighlight = widget.highlighted;
    final p = context.palette;
    final markers = <Marker>{};
    for (final pin in pins) {
      final key = '${pin.kind}-${pin.label}-${pin.id == widget.highlighted}';
      final icon = _icons[key] ??= await _pinBitmap(
        pin,
        p,
        pin.id == widget.highlighted,
      );
      markers.add(
        Marker(
          markerId: MarkerId(pin.id),
          position: pin.position,
          icon: icon,
          anchor: const Offset(0.5, 1),
          rotation: pin.kind == PinKind.car ? pin.heading * 57.3 : 0,
          onTap: pin.onTap,
        ),
      );
    }
    if (mounted) setState(() => _markers = markers);
  }

  String? _builtHighlight;

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final p = context.palette;
    return GoogleMap(
      mapType: MapType.normal,
      initialCameraPosition: CameraPosition(
        target: c.cameraTarget,
        zoom: c.cameraZoom,
      ),
      markers: _markers,
      polylines: c.route.length > 1
          ? {
              Polyline(
                polylineId: const PolylineId('lane'),
                points: c.route,
                color: p.lane,
                width: 5,
                patterns: [PatternItem.dash(18), PatternItem.gap(10)],
              ),
            }
          : {},
      padding: EdgeInsets.only(bottom: widget.bottomInset),
      onMapCreated: (GoogleMapController googleMapController) {
        if (!c.mapCompleter.isCompleted) {
          c.mapCompleter.complete(googleMapController);
        }
      },
      myLocationEnabled: c.isMyLocationEnabled,
      myLocationButtonEnabled: false,
      zoomControlsEnabled: false,
      mapToolbarEnabled: false,
    );
  }
}

/// Paints the same pill / car badge as the drawn map into a marker image.
Future<BitmapDescriptor> _pinBitmap(
  MapPin pin,
  AppPalette p,
  bool highlighted,
) async {
  const ratio = 3.0;
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  canvas.scale(ratio);
  late Size size;
  if (pin.kind == PinKind.car) {
    size = const Size(44, 44);
    canvas.drawCircle(const Offset(22, 22), 20, Paint()..color = p.surface);
    canvas.drawCircle(
      const Offset(22, 22),
      20,
      Paint()
        ..color = p.line
        ..style = PaintingStyle.stroke,
    );
    final body = RRect.fromRectAndRadius(
      Rect.fromCenter(center: const Offset(22, 22), width: 14, height: 24),
      const Radius.circular(6),
    );
    canvas.drawRRect(body, Paint()..color = p.lane);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: const Offset(22, 16), width: 10, height: 5),
        const Radius.circular(2),
      ),
      Paint()..color = Colors.white.withValues(alpha: 0.85),
    );
  } else {
    final tp = TextPainter(
      text: TextSpan(
        text: pin.label,
        style: TextStyle(
          fontFamily: 'IBM Plex Sans Arabic',
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: highlighted ? p.onLane : p.ink,
        ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 1,
      ellipsis: '…',
    )..layout(maxWidth: 140);
    final w = tp.width + 42;
    size = Size(w, 38);
    final pill = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, w, 30),
      const Radius.circular(15),
    );
    canvas.drawRRect(
      pill.shift(const Offset(0, 2)),
      Paint()
        ..color = p.shadow
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );
    canvas.drawRRect(pill, Paint()..color = highlighted ? p.lane : p.surface);
    canvas.drawCircle(
      const Offset(17, 15),
      8,
      Paint()..color = highlighted ? p.onLane : p.laneSoft,
    );
    canvas.drawCircle(const Offset(17, 15), 3.5, Paint()..color = p.lane);
    tp.paint(canvas, Offset(30, 15 - tp.height / 2));
    final pointer = Path()
      ..moveTo(w / 2 - 6, 30)
      ..lineTo(w / 2 + 6, 30)
      ..lineTo(w / 2, 37)
      ..close();
    canvas.drawPath(pointer, Paint()..color = highlighted ? p.lane : p.surface);
  }
  final image = await recorder.endRecording().toImage(
    (size.width * ratio).ceil(),
    (size.height * ratio).ceil(),
  );
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  return BitmapDescriptor.bytes(
    bytes!.buffer.asUint8List(),
    imagePixelRatio: ratio,
  );
}
