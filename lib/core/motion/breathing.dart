import 'dart:math' as math;

import 'package:grouport/core/ui.dart';

import 'motion.dart';

/// Gently scales its child up and down forever, like slow breathing.
class Breathing extends StatefulWidget {
  const Breathing({
    super.key,
    required this.child,
    this.min = 0.96,
    this.max = 1.0,
    this.period = const Duration(milliseconds: 2600),
  });

  final Widget child;
  final double min;
  final double max;
  final Duration period;

  @override
  State<Breathing> createState() => _BreathingState();
}

class _BreathingState extends State<Breathing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.period,
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween(
        begin: widget.min,
        end: widget.max,
      ).animate(CurvedAnimation(parent: _c, curve: Motion.breathe)),
      child: widget.child,
    );
  }
}

/// Soft expanding rings, used for "your location" and "waiting" states.
class PulseRings extends StatefulWidget {
  const PulseRings({
    super.key,
    required this.color,
    this.size = 120,
    this.rings = 3,
    this.period = const Duration(milliseconds: 3200),
    this.child,
  });

  final Color color;
  final double size;
  final int rings;
  final Duration period;
  final Widget? child;

  @override
  State<PulseRings> createState() => _PulseRingsState();
}

class _PulseRingsState extends State<PulseRings>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.period,
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: widget.size,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, child) => CustomPaint(
          painter: _RingsPainter(_c.value, widget.color, widget.rings),
          child: child,
        ),
        child: widget.child == null ? null : Center(child: widget.child),
      ),
    );
  }
}

class _RingsPainter extends CustomPainter {
  _RingsPainter(this.t, this.color, this.rings);
  final double t;
  final Color color;
  final int rings;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final maxR = size.shortestSide / 2;
    for (var i = 0; i < rings; i++) {
      final p = (t + i / rings) % 1.0;
      final eased = Curves.easeOutCubic.transform(p);
      final r = maxR * (0.18 + 0.82 * eased);
      final a = (1 - p) * 0.38;
      canvas.drawCircle(
        c,
        r,
        Paint()..color = color.withValues(alpha: a * 0.45),
      );
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..color = color.withValues(alpha: a)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2,
      );
    }
  }

  @override
  bool shouldRepaint(_RingsPainter old) => old.t != t;
}

/// Slowly drifts its child along a small ellipse; adds life to illustrations.
class Drift extends StatefulWidget {
  const Drift({
    super.key,
    required this.child,
    this.radius = const Offset(4, 6),
    this.period = const Duration(milliseconds: 5200),
    this.phase = 0,
  });

  final Widget child;
  final Offset radius;
  final Duration period;
  final double phase;

  @override
  State<Drift> createState() => _DriftState();
}

class _DriftState extends State<Drift> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.period,
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) {
        final a = (_c.value + widget.phase) * 2 * math.pi;
        return Transform.translate(
          offset: Offset(
            math.cos(a) * widget.radius.dx,
            math.sin(a) * widget.radius.dy,
          ),
          child: child,
        );
      },
    );
  }
}
