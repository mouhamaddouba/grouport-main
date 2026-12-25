import 'dart:math' as math;

import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

/// Very faint lanes that drift slowly behind the splash and the intro.
class LaneBackdrop extends StatefulWidget {
  const LaneBackdrop({super.key});

  @override
  State<LaneBackdrop> createState() => _LaneBackdropState();
}

class _LaneBackdropState extends State<LaneBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 18),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) =>
            CustomPaint(painter: _BackdropPainter(_c.value, p)),
      ),
    );
  }
}

class _BackdropPainter extends CustomPainter {
  _BackdropPainter(this.t, this.p);
  final double t;
  final AppPalette p;

  @override
  void paint(Canvas canvas, Size size) {
    final glow = Paint()
      ..shader =
          RadialGradient(
            colors: [
              p.laneSoft.withValues(alpha: p.isDark ? 0.6 : 0.9),
              p.canvas.withValues(alpha: 0),
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.5, size.height * 0.42),
              radius: size.width * 0.9,
            ),
          );
    canvas.drawRect(Offset.zero & size, glow);

    final lanes = [
      (0.18, 0.0, p.lane),
      (0.55, 0.33, p.amber),
      (0.86, 0.66, p.sage),
    ];
    for (final (y, phase, color) in lanes) {
      final path = Path();
      for (double x = -20; x <= size.width + 20; x += 8) {
        final yy =
            size.height * y +
            math.sin(
                  (x / size.width) * math.pi * 1.6 + (t + phase) * math.pi * 2,
                ) *
                26;
        if (x == -20) {
          path.moveTo(x, yy);
        } else {
          path.lineTo(x, yy);
        }
      }
      final metric = path.computeMetrics().first;
      final dash = Paint()
        ..color = color.withValues(alpha: p.isDark ? 0.18 : 0.14)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round;
      for (double d = (t * 60) % 14; d < metric.length; d += 14) {
        canvas.drawPath(metric.extractPath(d, d + 6), dash);
      }
      final dot = metric.getTangentForOffset(
        metric.length * ((t + phase) % 1.0),
      )!;
      canvas.drawCircle(
        dot.position,
        4,
        Paint()..color = color.withValues(alpha: 0.3),
      );
    }
  }

  @override
  bool shouldRepaint(_BackdropPainter old) => old.t != t;
}
