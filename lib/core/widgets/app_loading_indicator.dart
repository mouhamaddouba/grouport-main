import 'dart:math' as math;

import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

/// Three dots that rise and fade in a slow wave.
class AppLoadingIndicator extends StatefulWidget {
  const AppLoadingIndicator({super.key, this.color, this.size = 9});

  final Color? color;
  final double size;

  @override
  State<AppLoadingIndicator> createState() => _AppLoadingIndicatorState();
}

class _AppLoadingIndicatorState extends State<AppLoadingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? context.palette.lane;
    return Center(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) => Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            final t = (_c.value - i * 0.16) % 1.0;
            final wave = math.sin(t * math.pi * 2).clamp(0.0, 1.0);
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: widget.size * 0.38),
              child: Transform.translate(
                offset: Offset(0, -widget.size * 0.55 * wave),
                child: Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.35 + 0.65 * wave),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
