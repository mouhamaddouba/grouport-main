import 'dart:math' as math;

import 'package:google_maps_flutter/google_maps_flutter.dart' show LatLng;
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/car_glyph.dart';

import '../../data/model/map_pin.dart';

/// A calm, hand-drawn city map rendered entirely in Flutter.
///
/// It is used wherever the live Google map is not available (web, iOS
/// without a Maps key, tests). It draws streets, a river and parks around
/// the real coordinates, places the same pins as the live map, glides its
/// camera softly and draws trip lanes.
class RouteCanvasMap extends StatefulWidget {
  const RouteCanvasMap({
    super.key,
    required this.pins,
    required this.cameraTarget,
    required this.cameraZoom,
    this.user,
    this.route = const [],
    this.riding = false,
    this.highlightedPinId,
    this.bottomInset = 0,
  });

  final List<MapPin> pins;
  final LatLng cameraTarget;
  final double cameraZoom;
  final LatLng? user;
  final List<LatLng> route;
  final bool riding;
  final String? highlightedPinId;

  /// Space covered by cards at the bottom; the camera centre moves up by
  /// half of it so the target stays in the visible part.
  final double bottomInset;

  @override
  State<RouteCanvasMap> createState() => _RouteCanvasMapState();
}

class _Camera {
  const _Camera(this.center, this.zoom);
  final LatLng center;
  final double zoom;

  double get k => 256 * math.pow(2, zoom) / 360;

  static const double _cosLat = 0.8338; // cos(33.5°), Damascus

  Offset project(LatLng p, Size size, double inset) => Offset(
    size.width / 2 + (p.longitude - center.longitude) * k * _cosLat,
    (size.height - inset) / 2 - (p.latitude - center.latitude) * k,
  );

  LatLng unproject(Offset o, Size size, double inset) => LatLng(
    center.latitude - (o.dy - (size.height - inset) / 2) / k,
    center.longitude + (o.dx - size.width / 2) / (k * _cosLat),
  );
}

class _RouteCanvasMapState extends State<RouteCanvasMap>
    with TickerProviderStateMixin {
  late _Camera _camera = _Camera(widget.cameraTarget, widget.cameraZoom);
  _Camera? _from;
  _Camera? _to;

  late final AnimationController _glide = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..addListener(_tickGlide);

  late final AnimationController _draw = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  );

  late final AnimationController _ride = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 14),
  );

  _Camera? _gestureStart;
  Offset? _gestureFocal;

  @override
  void initState() {
    super.initState();
    if (widget.route.length > 1) _draw.forward();
    if (widget.riding) _ride.repeat();
  }

  @override
  void didUpdateWidget(RouteCanvasMap old) {
    super.didUpdateWidget(old);
    if (old.cameraTarget != widget.cameraTarget ||
        old.cameraZoom != widget.cameraZoom) {
      _from = _camera;
      _to = _Camera(widget.cameraTarget, widget.cameraZoom);
      _glide.forward(from: 0);
    }
    if (!_sameRoute(old.route, widget.route)) {
      _draw.forward(from: 0);
    }
    if (widget.riding && !_ride.isAnimating) {
      _ride.repeat();
    } else if (!widget.riding && _ride.isAnimating) {
      _ride.stop();
    }
  }

  bool _sameRoute(List<LatLng> a, List<LatLng> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  void _tickGlide() {
    if (_from == null || _to == null) return;
    final t = Motion.glide.transform(_glide.value);
    setState(() {
      _camera = _Camera(
        LatLng(
          _from!.center.latitude +
              (_to!.center.latitude - _from!.center.latitude) * t,
          _from!.center.longitude +
              (_to!.center.longitude - _from!.center.longitude) * t,
        ),
        _from!.zoom + (_to!.zoom - _from!.zoom) * t,
      );
    });
  }

  @override
  void dispose() {
    _glide.dispose();
    _draw.dispose();
    _ride.dispose();
    super.dispose();
  }

  void _onScaleStart(ScaleStartDetails d) {
    _glide.stop();
    _gestureStart = _camera;
    _gestureFocal = d.localFocalPoint;
  }

  void _onScaleUpdate(ScaleUpdateDetails d, Size size) {
    final start = _gestureStart;
    if (start == null || _gestureFocal == null) return;
    final zoom = (start.zoom + math.log(d.scale) / math.ln2)
        .clamp(11.5, 16.5)
        .toDouble();
    final delta = d.localFocalPoint - _gestureFocal!;
    final moved = _Camera(start.center, zoom);
    final c = moved.unproject(
      Offset(size.width / 2, (size.height - widget.bottomInset) / 2) - delta,
      size,
      widget.bottomInset,
    );
    setState(() => _camera = _Camera(c, zoom));
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return LayoutBuilder(
      builder: (context, box) {
        final size = Size(box.maxWidth, box.maxHeight);
        Offset at(LatLng ll) => _camera.project(ll, size, widget.bottomInset);

        return GestureDetector(
          onScaleStart: _onScaleStart,
          onScaleUpdate: (d) => _onScaleUpdate(d, size),
          child: ClipRect(
            child: Stack(
              children: [
                Positioned.fill(
                  child: RepaintBoundary(
                    child: CustomPaint(
                      painter: _CityPainter(p, _camera, widget.bottomInset),
                    ),
                  ),
                ),
                if (widget.route.length > 1)
                  Positioned.fill(
                    child: AnimatedBuilder(
                      animation: Listenable.merge([_draw, _ride]),
                      builder: (context, _) => CustomPaint(
                        painter: _LanePainter(
                          points: widget.route.map(at).toList(),
                          progress: Motion.calm.transform(_draw.value),
                          ride: widget.riding ? _ride.value : null,
                          color: p.lane,
                          halo: p.surface,
                        ),
                      ),
                    ),
                  ),
                if (widget.route.length > 1)
                  for (var i = 1; i < widget.route.length; i++)
                    _placed(
                      at(widget.route[i]),
                      const Size(30, 30),
                      _StopDot(
                        color: i == widget.route.length - 1 ? p.amber : p.lane,
                      ),
                    ),
                for (var i = 0; i < widget.pins.length; i++)
                  _pinWidget(widget.pins[i], i, at(widget.pins[i].position), p),
                if (widget.user != null)
                  _placed(
                    at(widget.user!),
                    const Size(120, 120),
                    PulseRings(
                      color: p.lane,
                      size: 120,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: p.lane,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3.5),
                          boxShadow: softShadow(p, lift: 0.5),
                        ),
                      ),
                    ),
                    ignore: true,
                  ),
                if (widget.riding && widget.route.length > 1)
                  AnimatedBuilder(
                    animation: _ride,
                    builder: (context, _) {
                      final points = widget.route.map(at).toList();
                      final path = _LanePainter.buildPath(points);
                      final metric = path.computeMetrics().first;
                      final t = Motion.breathe.transform(_ride.value);
                      final tan = metric.getTangentForOffset(
                        metric.length * t,
                      )!;
                      return _placed(
                        tan.position,
                        const Size(40, 40),
                        _CarBadge(angle: -tan.angle + math.pi / 2),
                        ignore: true,
                      );
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _placed(Offset c, Size s, Widget child, {bool ignore = false}) {
    return Positioned(
      left: c.dx - s.width / 2,
      top: c.dy - s.height / 2,
      width: s.width,
      height: s.height,
      child: ignore ? IgnorePointer(child: child) : child,
    );
  }

  Widget _pinWidget(MapPin pin, int index, Offset c, AppPalette p) {
    final delay = Motion.stagger(
      index,
      start: const Duration(milliseconds: 120),
    );
    if (pin.kind == PinKind.car) {
      return _placed(
        c,
        const Size(64, 64),
        FadeSlideIn(
          key: ValueKey(pin.id),
          delay: delay,
          scaleFrom: 0.5,
          offset: Offset.zero,
          child: Center(
            child: Pressable(
              onTap: pin.onTap,
              pressedScale: 0.85,
              child: Drift(
                radius: const Offset(1.5, 2.5),
                phase: index * 0.27,
                child: _CarBadge(angle: pin.heading),
              ),
            ),
          ),
        ),
      );
    }
    final highlighted = pin.id == widget.highlightedPinId;
    return Positioned(
      left: c.dx - 90,
      top: c.dy - 44,
      width: 180,
      height: 52,
      child: FadeSlideIn(
        key: ValueKey(pin.id),
        delay: delay,
        scaleFrom: 0.7,
        offset: const Offset(0, 10),
        child: Center(
          child: Pressable(
            onTap: pin.onTap,
            child: _DestinationPill(label: pin.label, highlighted: highlighted),
          ),
        ),
      ),
    );
  }
}

class _DestinationPill extends StatelessWidget {
  const _DestinationPill({required this.label, required this.highlighted});

  final String label;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: Motion.base,
          curve: Motion.calm,
          padding: const EdgeInsetsDirectional.fromSTEB(8, 6, 12, 6),
          decoration: BoxDecoration(
            color: highlighted ? p.lane : p.surface,
            borderRadius: BorderRadius.circular(20),
            boxShadow: softShadow(p, lift: 0.55),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: highlighted ? p.onLane : p.laneSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.place_rounded,
                  size: 12,
                  color: highlighted ? p.lane : p.lane,
                ),
              ),
              const SizedBox(width: 6),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 124),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.labelMedium?.copyWith(
                    color: highlighted ? p.onLane : p.ink,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
        CustomPaint(
          size: const Size(12, 6),
          painter: _PointerPainter(highlighted ? p.lane : p.surface),
        ),
      ],
    );
  }
}

class _PointerPainter extends CustomPainter {
  _PointerPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_PointerPainter old) => old.color != color;
}

class _CarBadge extends StatelessWidget {
  const _CarBadge({required this.angle});
  final double angle;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: p.surface,
        shape: BoxShape.circle,
        boxShadow: softShadow(p, lift: 0.6),
      ),
      child: Center(
        child: CarGlyph(color: p.lane, size: 26, angle: angle),
      ),
    );
  }
}

class _StopDot extends StatelessWidget {
  const _StopDot({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 16,
        height: 16,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 3),
          boxShadow: softShadow(context.palette, lift: 0.4),
        ),
      ),
    );
  }
}

class _LanePainter extends CustomPainter {
  _LanePainter({
    required this.points,
    required this.progress,
    required this.color,
    required this.halo,
    this.ride,
  });

  final List<Offset> points;
  final double progress;
  final double? ride;
  final Color color;
  final Color halo;

  static Path buildPath(List<Offset> pts) {
    final path = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (var i = 1; i < pts.length; i++) {
      final a = pts[i - 1], b = pts[i];
      final mid = (a + b) / 2;
      final d = b - a;
      final normal = Offset(-d.dy, d.dx) * 0.18;
      final control = mid + normal;
      path.quadraticBezierTo(control.dx, control.dy, b.dx, b.dy);
    }
    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final path = buildPath(points);
    final metric = path.computeMetrics().first;
    final drawn = metric.extractPath(0, metric.length * progress);
    canvas.drawPath(
      drawn,
      Paint()
        ..color = halo
        ..style = PaintingStyle.stroke
        ..strokeWidth = 11
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawPath(
      drawn,
      Paint()
        ..color = color.withValues(alpha: 0.22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round,
    );
    final dash = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round;
    final end = metric.length * progress;
    final shift = ((ride ?? 0) * 140) % 16;
    for (double d = shift; d < end; d += 16) {
      canvas.drawPath(metric.extractPath(d, math.min(d + 9, end)), dash);
    }
  }

  @override
  bool shouldRepaint(_LanePainter old) =>
      old.progress != progress || old.ride != ride || old.points != points;
}

/// Procedural city around Damascus, drawn in map coordinates.
class _CityPainter extends CustomPainter {
  _CityPainter(this.p, this.camera, this.inset);

  final AppPalette p;
  final _Camera camera;
  final double inset;

  static const List<LatLng> _river = [
    LatLng(33.546, 36.170),
    LatLng(33.536, 36.214),
    LatLng(33.531, 36.236),
    LatLng(33.524, 36.258),
    LatLng(33.517, 36.279),
    LatLng(33.513, 36.296),
    LatLng(33.515, 36.312),
    LatLng(33.521, 36.334),
    LatLng(33.527, 36.366),
    LatLng(33.533, 36.410),
  ];

  static const List<List<LatLng>> _avenues = [
    [
      LatLng(33.497, 36.170),
      LatLng(33.503, 36.230),
      LatLng(33.508, 36.262),
      LatLng(33.513, 36.277),
    ],
    [
      LatLng(33.513, 36.277),
      LatLng(33.512, 36.300),
      LatLng(33.511, 36.330),
      LatLng(33.508, 36.400),
    ],
    [
      LatLng(33.560, 36.283),
      LatLng(33.530, 36.282),
      LatLng(33.513, 36.277),
      LatLng(33.480, 36.272),
    ],
    [
      LatLng(33.470, 36.250),
      LatLng(33.487, 36.300),
      LatLng(33.487, 36.346),
      LatLng(33.480, 36.400),
    ],
    [
      LatLng(33.545, 36.220),
      LatLng(33.528, 36.270),
      LatLng(33.522, 36.300),
      LatLng(33.525, 36.360),
    ],
  ];

  static const List<(LatLng, double, double)> _parks = [
    (LatLng(33.5205, 36.2680), 0.0035, 0.0060),
    (LatLng(33.5010, 36.2900), 0.0028, 0.0042),
    (LatLng(33.4900, 36.2560), 0.0030, 0.0050),
    (LatLng(33.5300, 36.3200), 0.0025, 0.0040),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    Offset at(LatLng ll) => camera.project(ll, size, inset);
    canvas.drawRect(Offset.zero & size, Paint()..color = p.mapLand);

    // Mount Qasioun to the north: a soft green band with contour lines.
    final hill = Path()..moveTo(-10, at(const LatLng(33.552, 36.2)).dy);
    for (double lng = 36.10; lng <= 36.50; lng += 0.01) {
      final lat = 33.546 + math.sin(lng * 90) * 0.003;
      final o = at(LatLng(lat, lng));
      hill.lineTo(o.dx, o.dy);
    }
    hill
      ..lineTo(size.width + 10, -10)
      ..lineTo(-10, -10)
      ..close();
    canvas.drawPath(hill, Paint()..color = p.mapPark.withValues(alpha: 0.7));
    final contour = Paint()
      ..color = p.mapPark
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    for (var r = 1; r < 4; r++) {
      final c = Path();
      var first = true;
      for (double lng = 36.10; lng <= 36.50; lng += 0.01) {
        final lat = 33.546 + r * 0.004 + math.sin(lng * 90 + r) * 0.003;
        final o = at(LatLng(lat, lng));
        if (first) {
          c.moveTo(o.dx, o.dy);
          first = false;
        } else {
          c.lineTo(o.dx, o.dy);
        }
      }
      canvas.drawPath(c, contour..color = p.mapBlock.withValues(alpha: 0.9));
    }

    final k = camera.k;
    final scale = (k / 9000).clamp(0.45, 2.4);

    // City blocks.
    final block = Paint()..color = p.mapBlock;
    const step = 0.0042;
    final tl = camera.unproject(Offset.zero, size, inset);
    final br = camera.unproject(Offset(size.width, size.height), size, inset);
    final latStart = (br.latitude / step).floor() * step;
    final lngStart = (tl.longitude / step).floor() * step;
    for (double lat = latStart; lat <= tl.latitude + step; lat += step) {
      for (double lng = lngStart; lng <= br.longitude + step; lng += step) {
        if (lat > 33.548) continue;
        final seed =
            ((lat * 1e4).round() * 73856093) ^ ((lng * 1e4).round() * 19349663);
        final r = (seed & 0xFF) / 255.0;
        if (r < 0.18) continue;
        final a = at(LatLng(lat + step * 0.12, lng + step * 0.12));
        final b = at(
          LatLng(lat + step * (0.82 - r * 0.2), lng + step * (0.88 - r * 0.15)),
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromPoints(a, b),
            Radius.circular(4 * scale),
          ),
          block,
        );
      }
    }

    // Parks.
    for (final (c, dLat, dLng) in _parks) {
      final a = at(LatLng(c.latitude + dLat, c.longitude - dLng));
      final b = at(LatLng(c.latitude - dLat, c.longitude + dLng));
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromPoints(a, b),
          Radius.circular(18 * scale),
        ),
        Paint()..color = p.mapPark,
      );
    }

    // Minor streets: the grid between the blocks.
    final minor = Paint()
      ..color = p.mapRoad
      ..strokeWidth = 3.2 * scale
      ..strokeCap = StrokeCap.round;
    for (double lat = latStart; lat <= tl.latitude + step; lat += step) {
      if (lat > 33.548) continue;
      canvas.drawLine(
        at(LatLng(lat, lngStart)),
        at(LatLng(lat, br.longitude + step)),
        minor,
      );
    }
    for (double lng = lngStart; lng <= br.longitude + step; lng += step) {
      canvas.drawLine(
        at(LatLng(latStart, lng)),
        at(LatLng(math.min(33.548, tl.latitude + step), lng)),
        minor,
      );
    }

    // River Barada.
    final river = _smooth(_river.map(at).toList());
    canvas.drawPath(
      river,
      Paint()
        ..color = p.mapWater
        ..style = PaintingStyle.stroke
        ..strokeWidth = 9 * scale
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    // Avenues.
    for (final avenue in _avenues) {
      final path = _smooth(avenue.map(at).toList());
      canvas.drawPath(
        path,
        Paint()
          ..color = p.mapRoad
          ..style = PaintingStyle.stroke
          ..strokeWidth = 9 * scale
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
      canvas.drawPath(
        path,
        Paint()
          ..color = p.mapAvenue
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5.5 * scale
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }

    // Umayyad Square roundabout.
    final square = at(const LatLng(33.5131, 36.2764));
    canvas.drawCircle(square, 11 * scale, Paint()..color = p.mapRoad);
    canvas.drawCircle(square, 6 * scale, Paint()..color = p.mapPark);
  }

  Path _smooth(List<Offset> pts) {
    final path = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (var i = 1; i < pts.length - 1; i++) {
      final mid = (pts[i] + pts[i + 1]) / 2;
      path.quadraticBezierTo(pts[i].dx, pts[i].dy, mid.dx, mid.dy);
    }
    path.lineTo(pts.last.dx, pts.last.dy);
    return path;
  }

  @override
  bool shouldRepaint(_CityPainter old) =>
      old.camera.center != camera.center ||
      old.camera.zoom != camera.zoom ||
      old.p != p ||
      old.inset != inset;
}
