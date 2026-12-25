import 'package:grouport/core/ui.dart';

/// A small top-down car drawn in code, tinted with [color].
class CarGlyph extends StatelessWidget {
  const CarGlyph({super.key, this.color, this.size = 30, this.angle = 0});

  final Color? color;
  final double size;
  final double angle;

  @override
  Widget build(BuildContext context) {
    final c = color ?? Theme.of(context).colorScheme.primary;
    return Transform.rotate(
      angle: angle,
      child: CustomPaint(
        size: Size(size * 0.58, size),
        painter: _CarPainter(c),
      ),
    );
  }
}

class _CarPainter extends CustomPainter {
  _CarPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    final body = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, w, h),
      Radius.circular(w * 0.42),
    );
    canvas.drawRRect(
      body.shift(Offset(0, h * 0.04)),
      Paint()
        ..color = Colors.black.withValues(alpha: 0.18)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );
    canvas.drawRRect(body, Paint()..color = color);
    final glass = Paint()..color = Colors.white.withValues(alpha: 0.82);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.16, h * 0.2, w * 0.68, h * 0.2),
        Radius.circular(w * 0.18),
      ),
      glass,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.2, h * 0.7, w * 0.6, h * 0.12),
        Radius.circular(w * 0.14),
      ),
      glass..color = Colors.white.withValues(alpha: 0.6),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.2, h * 0.44, w * 0.6, h * 0.22),
        Radius.circular(w * 0.12),
      ),
      Paint()..color = Colors.white.withValues(alpha: 0.14),
    );
  }

  @override
  bool shouldRepaint(_CarPainter old) => old.color != color;
}
