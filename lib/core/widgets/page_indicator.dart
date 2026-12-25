import 'package:grouport/core/motion/motion.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

/// Pills that stretch towards the active page.
class PageIndicator extends StatelessWidget {
  const PageIndicator({
    super.key,
    required this.currentPageIndex,
    required this.totalScreens,
    this.indicatorColor,
    this.backgroundColor,
    this.animationDuration = Motion.base,
    this.width,
    this.indicatorHeight = 7,
  });
  final int currentPageIndex;
  final int totalScreens;
  final Color? indicatorColor;
  final Color? backgroundColor;
  final Duration animationDuration;
  final double? width;
  final double indicatorHeight;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(totalScreens, (i) {
        final active = i == currentPageIndex;
        return AnimatedContainer(
          duration: animationDuration,
          curve: Motion.calm,
          margin: const EdgeInsets.symmetric(horizontal: 3.5),
          width: active ? 28 : indicatorHeight,
          height: indicatorHeight,
          decoration: BoxDecoration(
            color: active
                ? (indicatorColor ?? p.lane)
                : (backgroundColor ?? p.inkMuted.withValues(alpha: 0.28)),
            borderRadius: BorderRadius.circular(indicatorHeight),
          ),
        );
      }),
    );
  }
}
