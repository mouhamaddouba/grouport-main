import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

/// The Grouport mark: a rounded tile with a curved lane and three riders.
/// [progress] draws the lane (0 → 1) for the splash animation.
class GrouportMark extends StatelessWidget {
  const GrouportMark({
    super.key,
    this.size = 72,
    this.progress = 1,
    this.inverted = false,
  });

  final double size;
  final double progress;
  final bool inverted;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return CustomPaint(
      size: Size.square(size),
      painter: _MarkPainter(
        tile: inverted ? Colors.white : p.lane,
        lane: inverted ? p.lane : Colors.white,
        dots: [p.amber, inverted ? p.lane : Colors.white, p.sage],
        progress: progress,
      ),
    );
  }
}

class _MarkPainter extends CustomPainter {
  _MarkPainter({
    required this.tile,
    required this.lane,
    required this.dots,
    required this.progress,
  });

  final Color tile;
  final Color lane;
  final List<Color> dots;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final rect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(s * 0.3),
    );
    canvas.drawRRect(rect, Paint()..color = tile);

    final path = Path()
      ..moveTo(s * 0.24, s * 0.74)
      ..cubicTo(s * 0.24, s * 0.44, s * 0.76, s * 0.58, s * 0.76, s * 0.27);
    final metric = path.computeMetrics().first;
    final drawn = metric.extractPath(0, metric.length * progress.clamp(0, 1));
    canvas.drawPath(
      drawn,
      Paint()
        ..color = lane
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * 0.085
        ..strokeCap = StrokeCap.round,
    );

    final stops = [0.0, 0.5, 1.0];
    for (var i = 0; i < 3; i++) {
      final at = stops[i];
      if (progress + 0.001 < at) continue;
      final appear = ((progress - at) / 0.18 + (i == 0 ? 1 : 0)).clamp(
        0.0,
        1.0,
      );
      final pos = metric.getTangentForOffset(metric.length * at)!.position;
      final r =
          s * (i == 1 ? 0.075 : 0.088) * Curves.easeOutBack.transform(appear);
      canvas.drawCircle(pos, r + s * 0.035, Paint()..color = tile);
      canvas.drawCircle(pos, r, Paint()..color = dots[i]);
    }
  }

  @override
  bool shouldRepaint(_MarkPainter old) =>
      old.progress != progress || old.tile != tile;
}
