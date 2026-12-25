import 'dart:math' as math;
import 'dart:ui' show PathMetric;

import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/car_glyph.dart';
import 'package:grouport/core/widgets/surface_card.dart';
import 'package:grouport/core/widgets/user_avatar.dart';

/// Hand-built illustration for each intro page.
class IntroScene extends StatelessWidget {
  const IntroScene({super.key, required this.index, this.delta = 0});

  final int index;
  final double delta;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(40),
        boxShadow: softShadow(p, lift: 1.1),
      ),
      clipBehavior: Clip.antiAlias,
      child: switch (index) {
        0 => _GatherScene(delta: delta),
        1 => _ConfirmScene(delta: delta),
        _ => _TrackScene(delta: delta),
      },
    );
  }
}

/// Soft street grid used behind the scenes.
class _MiniStreets extends StatelessWidget {
  const _MiniStreets({this.shift = 0});
  final double shift;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.infinite,
      painter: _StreetsPainter(context.palette, shift),
    );
  }
}

class _StreetsPainter extends CustomPainter {
  _StreetsPainter(this.p, this.shift);
  final AppPalette p;
  final double shift;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = p.mapLand);
    final park = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.62 + shift * 10,
        size.height * 0.08,
        size.width * 0.3,
        size.height * 0.24,
      ),
      const Radius.circular(22),
    );
    canvas.drawRRect(park, Paint()..color = p.mapPark);
    final river = Path()
      ..moveTo(-10, size.height * 0.78)
      ..quadraticBezierTo(
        size.width * 0.4,
        size.height * 0.64 + shift * 14,
        size.width + 10,
        size.height * 0.86,
      );
    canvas.drawPath(
      river,
      Paint()
        ..color = p.mapWater
        ..style = PaintingStyle.stroke
        ..strokeWidth = 26,
    );
    final road = Paint()
      ..color = p.mapRoad
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;
    for (var i = 1; i < 4; i++) {
      final x = size.width * i / 4 + shift * 8;
      canvas.drawLine(Offset(x, -10), Offset(x - 20, size.height + 10), road);
    }
    for (var i = 1; i < 4; i++) {
      final y = size.height * i / 4;
      canvas.drawLine(Offset(-10, y), Offset(size.width + 10, y + 12), road);
    }
  }

  @override
  bool shouldRepaint(_StreetsPainter old) => old.shift != shift;
}

class _GatherScene extends StatelessWidget {
  const _GatherScene({required this.delta});
  final double delta;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth, h = box.maxHeight;
        final stop = Offset(w * 0.5, h * 0.5);
        Widget rider(String name, Offset at, double phase) => Positioned(
          left: at.dx - 22,
          top: at.dy - 22,
          child: Drift(
            phase: phase,
            radius: const Offset(3, 5),
            child: UserAvatar(name: name, size: 44, ring: true),
          ),
        );
        return Stack(
          children: [
            Positioned.fill(child: _MiniStreets(shift: delta)),
            Positioned(
              left: stop.dx - 80,
              top: stop.dy - 80,
              child: PulseRings(color: p.lane, size: 160),
            ),
            Positioned(
              left: stop.dx - 26,
              top: stop.dy - 26,
              child: Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: p.lane,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: softShadow(p),
                ),
                child: Icon(Icons.groups_rounded, color: p.onLane, size: 26),
              ),
            ),
            rider('Sara Youssef', Offset(w * 0.22, h * 0.28), 0),
            rider('Karim Najjar', Offset(w * 0.8, h * 0.42), 0.33),
            rider('Maya Hamdan', Offset(w * 0.3, h * 0.74), 0.66),
            PositionedDirectional(
              start: 18,
              end: 18,
              bottom: 18,
              child: FadeSlideIn(
                delay: const Duration(milliseconds: 300),
                child: SurfaceCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  radius: 20,
                  child: Row(
                    children: [
                      Icon(Icons.place_rounded, color: p.amber, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          locale.tr(AppLocales.introSceneOne),
                          style: context.text.titleSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '3',
                        style: context.text.titleMedium?.copyWith(
                          color: p.lane,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(Icons.person_rounded, color: p.lane, size: 18),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ConfirmScene extends StatelessWidget {
  const _ConfirmScene({required this.delta});
  final double delta;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Stack(
      children: [
        Positioned.fill(child: _MiniStreets(shift: delta)),
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26),
            child: Transform.rotate(
              angle: -0.04 + delta * 0.06,
              child: SurfaceCard(
                lift: 1.4,
                radius: 28,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        const UserAvatar(name: 'Rami Saleh', size: 52),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                locale.tr(AppLocales.introSceneDriver),
                                style: context.text.titleMedium,
                              ),
                              Row(
                                children: [
                                  for (var i = 0; i < 5; i++)
                                    Icon(
                                      Icons.star_rounded,
                                      size: 15,
                                      color: p.amber,
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Breathing(
                          child: Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: p.sage,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _Perforation(color: p.line),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        CarGlyph(color: p.lane, size: 30, angle: math.pi / 2),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            locale.tr(AppLocales.introSceneCar),
                            style: context.text.bodyMedium,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: p.laneSoft,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '33018',
                            style: context.text.labelMedium?.copyWith(
                              color: p.lane,
                              letterSpacing: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Perforation extends StatelessWidget {
  const _Perforation({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final n = (box.maxWidth / 10).floor();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            n,
            (_) => Container(
              width: 5,
              height: 2,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _TrackScene extends StatefulWidget {
  const _TrackScene({required this.delta});
  final double delta;

  @override
  State<_TrackScene> createState() => _TrackSceneState();
}

class _TrackSceneState extends State<_TrackScene>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth, h = box.maxHeight;
        final path = Path()
          ..moveTo(w * 0.16, h * 0.82)
          ..cubicTo(w * 0.2, h * 0.4, w * 0.6, h * 0.7, w * 0.62, h * 0.42)
          ..cubicTo(w * 0.64, h * 0.2, w * 0.82, h * 0.2, w * 0.86, h * 0.16);
        final metric = path.computeMetrics().first;
        return Stack(
          children: [
            Positioned.fill(child: _MiniStreets(shift: widget.delta)),
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _c,
                builder: (context, _) {
                  final t = Motion.breathe.transform(_c.value);
                  final tan = metric.getTangentForOffset(metric.length * t)!;
                  return Stack(
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _RoutePainter(
                            metric,
                            t,
                            p.lane,
                            p.lane.withValues(alpha: 0.25),
                          ),
                        ),
                      ),
                      Positioned(
                        left: tan.position.dx - 17,
                        top: tan.position.dy - 17,
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: p.surface,
                            shape: BoxShape.circle,
                            boxShadow: softShadow(p, lift: 0.6),
                          ),
                          child: Center(
                            child: CarGlyph(
                              color: p.lane,
                              size: 22,
                              angle: -tan.angle + math.pi / 2,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Positioned(
              left: w * 0.86 - 15,
              top: h * 0.16 - 34,
              child: Icon(Icons.location_on_rounded, color: p.amber, size: 32),
            ),
            PositionedDirectional(
              top: 18,
              start: 18,
              child: SurfaceCard(
                radius: 18,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Breathing(
                      min: 0.6,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: p.sage,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      locale.tr(AppLocales.introSceneEta),
                      style: context.text.titleSmall,
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _RoutePainter extends CustomPainter {
  _RoutePainter(this.metric, this.t, this.color, this.faint);
  final PathMetric metric;
  final double t;
  final Color color;
  final Color faint;

  @override
  void paint(Canvas canvas, Size size) {
    final whole = metric.extractPath(0, metric.length);
    canvas.drawPath(
      whole,
      Paint()
        ..color = faint
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawPath(
      metric.extractPath(0, metric.length * t),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_RoutePainter old) => old.t != t;
}
