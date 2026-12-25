import 'package:flutter/services.dart';
import 'package:grouport/core/motion/motion.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

/// Two or three options with a soft thumb that glides between them.
class SegmentedSwitch extends StatelessWidget {
  const SegmentedSwitch({
    super.key,
    required this.labels,
    required this.index,
    required this.onChanged,
    this.icons,
    this.height = 48,
  });

  final List<String> labels;
  final List<IconData>? icons;
  final int index;
  final ValueChanged<int> onChanged;
  final double height;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final count = labels.length;
    return LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth;
        final segW = (w - 8) / count;
        final rtl = Directionality.of(context) == TextDirection.rtl;
        final visualIndex = rtl ? count - 1 - index : index;
        return Container(
          height: height,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: p.surfaceSunk,
            borderRadius: BorderRadius.circular(height / 2),
          ),
          child: Stack(
            children: [
              AnimatedPositioned(
                duration: Motion.base,
                curve: Motion.glide,
                left: segW * visualIndex,
                top: 0,
                bottom: 0,
                width: segW,
                child: Container(
                  decoration: BoxDecoration(
                    color: p.surface,
                    borderRadius: BorderRadius.circular(height / 2),
                    boxShadow: softShadow(p, lift: 0.35),
                  ),
                ),
              ),
              Row(
                children: List.generate(count, (i) {
                  final active = i == index;
                  return Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        if (i != index) {
                          HapticFeedback.selectionClick();
                          onChanged(i);
                        }
                      },
                      child: Center(
                        child: AnimatedDefaultTextStyle(
                          duration: Motion.quick,
                          style: context.text.labelLarge!.copyWith(
                            color: active ? p.ink : p.inkMuted,
                            fontSize: 14,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (icons != null) ...[
                                Icon(
                                  icons![i],
                                  size: 18,
                                  color: active ? p.lane : p.inkMuted,
                                ),
                                const SizedBox(width: 6),
                              ],
                              Text(labels[i]),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }
}
