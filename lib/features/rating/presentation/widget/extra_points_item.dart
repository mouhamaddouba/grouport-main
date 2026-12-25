import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

class ExtraPointsItem extends StatelessWidget {
  const ExtraPointsItem({
    super.key,
    required this.isSelected,
    required this.value,
    required this.onTap,
  });
  final bool isSelected;
  final int value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Pressable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Motion.base,
        curve: Motion.calm,
        width: 82,
        height: 82,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? p.lane : p.surfaceSunk,
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: p.lane.withValues(alpha: 0.32),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                    spreadRadius: -6,
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '+$value',
              style: context.text.headlineSmall?.copyWith(
                color: isSelected ? p.onLane : p.ink,
              ),
            ),
            Icon(
              Icons.toll_rounded,
              size: 15,
              color: isSelected ? p.onLane : p.amber,
            ),
          ],
        ),
      ),
    );
  }
}
