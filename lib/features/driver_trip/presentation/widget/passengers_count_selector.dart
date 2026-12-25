import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

/// Four seats; the chosen ones fill with the lane colour one after another.
class PassengerCountSelector extends StatelessWidget {
  const PassengerCountSelector({
    super.key,
    required this.currentIndex,
    required this.onChange,
  });
  final int currentIndex;
  final Function onChange;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Row(
      children: List.generate(4, (index) {
        final on = index <= currentIndex;
        final chosen = index == currentIndex;
        return Expanded(
          child: Padding(
            padding: EdgeInsetsDirectional.only(end: index == 3 ? 0 : 10),
            child: Pressable(
              onTap: () => onChange(index),
              child: AnimatedContainer(
                duration: Motion.base + Duration(milliseconds: index * 40),
                curve: Motion.calm,
                height: 64,
                decoration: BoxDecoration(
                  color: on ? p.lane : p.surfaceSunk,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: chosen
                      ? [
                          BoxShadow(
                            color: p.lane.withValues(alpha: 0.3),
                            blurRadius: 16,
                            offset: const Offset(0, 8),
                            spreadRadius: -6,
                          ),
                        ]
                      : null,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedScale(
                      duration: Motion.base,
                      curve: Motion.release,
                      scale: chosen ? 1.12 : 1,
                      child: Icon(
                        Icons.event_seat_rounded,
                        size: 20,
                        color: on ? p.onLane : p.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${index + 1}',
                      style: context.text.titleSmall?.copyWith(
                        color: on ? p.onLane : p.inkSoft,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
