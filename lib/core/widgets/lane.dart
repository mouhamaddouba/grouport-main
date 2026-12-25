import 'package:grouport/core/motion/motion.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

/// The signature of Grouport: a soft dashed lane with stops.
///
/// [RouteStops] shows a vertical lane from a start to one or more stops,
/// drawing itself in when it appears.
class RouteStops extends StatelessWidget {
  const RouteStops({
    super.key,
    required this.stops,
    this.captions,
    this.trailing,
    this.spacing = 18,
  });

  final List<String> stops;
  final List<String>? captions;
  final Widget? trailing;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 900),
      curve: Motion.calm,
      builder: (context, t, _) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                children: List.generate(stops.length, (i) {
                  final last = i == stops.length - 1;
                  final first = i == 0;
                  final seg = ((t * stops.length) - i).clamp(0.0, 1.0);
                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(
                          width: 22,
                          child: CustomPaint(
                            painter: _StopPainter(
                              color: first ? p.sage : (last ? p.lane : p.amber),
                              line: p.inkMuted.withValues(alpha: 0.45),
                              hasLine: !last,
                              progress: seg,
                              hollow: first,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              bottom: last ? 0 : spacing,
                            ),
                            child: Opacity(
                              opacity: (t * stops.length - i + 0.6).clamp(
                                0.0,
                                1.0,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (captions != null && i < captions!.length)
                                    Text(
                                      captions![i],
                                      style: context.text.labelSmall,
                                    ),
                                  Text(
                                    stops[i],
                                    style: context.text.titleMedium,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),
            ?trailing,
          ],
        );
      },
    );
  }
}

class _StopPainter extends CustomPainter {
  _StopPainter({
    required this.color,
    required this.line,
    required this.hasLine,
    required this.progress,
    required this.hollow,
  });

  final Color color;
  final Color line;
  final bool hasLine;
  final double progress;
  final bool hollow;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    const cy = 11.0;
    if (hasLine) {
      final paint = Paint()
        ..color = line
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round;
      final end = cy + 10 + (size.height - cy - 12) * progress;
      for (double y = cy + 10; y < end; y += 7) {
        canvas.drawLine(
          Offset(cx, y),
          Offset(cx, (y + 3).clamp(0, end)),
          paint,
        );
      }
    }
    final r =
        6.5 * Curves.easeOutBack.transform(progress.clamp(0.0, 1.0)) +
        (progress == 0 ? 3 : 0);
    canvas.drawCircle(
      Offset(cx, cy),
      r + 4,
      Paint()..color = color.withValues(alpha: 0.16),
    );
    if (hollow) {
      canvas.drawCircle(Offset(cx, cy), r, Paint()..color = color);
      canvas.drawCircle(
        Offset(cx, cy),
        r * 0.42,
        Paint()..color = Colors.white,
      );
    } else {
      canvas.drawCircle(Offset(cx, cy), r, Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(_StopPainter old) =>
      old.progress != progress || old.color != color;
}

/// A horizontal dashed lane, optionally with a dot travelling along it.
class LaneDashes extends StatefulWidget {
  const LaneDashes({
    super.key,
    this.color,
    this.travel = true,
    this.height = 14,
  });

  final Color? color;
  final bool travel;
  final double height;

  @override
  State<LaneDashes> createState() => _LaneDashesState();
}

class _LaneDashesState extends State<LaneDashes>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2800),
  );

  @override
  void initState() {
    super.initState();
    if (widget.travel) _c.repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? context.palette.lane;
    return SizedBox(
      height: widget.height,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) => CustomPaint(
          size: Size.infinite,
          painter: _DashPainter(
            color,
            widget.travel ? Motion.breathe.transform(_c.value) : -1,
            Directionality.of(context) == TextDirection.rtl,
          ),
        ),
      ),
    );
  }
}

class _DashPainter extends CustomPainter {
  _DashPainter(this.color, this.t, this.rtl);
  final Color color;
  final double t;
  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height / 2;
    final paint = Paint()
      ..color = color.withValues(alpha: 0.35)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (double x = 8; x < size.width - 8; x += 9) {
      canvas.drawLine(
        Offset(x, y),
        Offset((x + 4).clamp(0, size.width - 8), y),
        paint,
      );
    }
    canvas.drawCircle(
      Offset(4, y),
      4,
      Paint()..color = color.withValues(alpha: 0.5),
    );
    canvas.drawCircle(Offset(size.width - 4, y), 4, Paint()..color = color);
    if (t >= 0) {
      final x = 8 + (size.width - 16) * (rtl ? 1 - t : t);
      canvas.drawCircle(
        Offset(x, y),
        7,
        Paint()..color = color.withValues(alpha: 0.18),
      );
      canvas.drawCircle(Offset(x, y), 4.2, Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(_DashPainter old) => old.t != t || old.color != color;
}
