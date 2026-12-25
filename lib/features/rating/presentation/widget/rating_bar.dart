import 'package:flutter/services.dart';
import 'package:grouport/core/motion/motion.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

/// Five stars; tapped stars fill one after another and pop softly.
class AppRatingBar extends StatelessWidget {
  const AppRatingBar({super.key, required this.onChanged, required this.value});
  final Function onChanged;
  final int value;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (i) {
        final on = i < value;
        return GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
            onChanged(i + 1);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: TweenAnimationBuilder<double>(
              key: ValueKey('$i-$on'),
              tween: Tween(begin: on ? 0.6 : 1, end: 1),
              duration: Motion.slow + Duration(milliseconds: i * 60),
              curve: Motion.release,
              builder: (context, s, child) =>
                  Transform.scale(scale: s, child: child),
              child: AnimatedContainer(
                duration: Motion.base,
                curve: Motion.calm,
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: on ? p.amberSoft : p.surfaceSunk,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  on ? Icons.star_rounded : Icons.star_outline_rounded,
                  color: on ? p.amber : p.inkMuted,
                  size: 30,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
