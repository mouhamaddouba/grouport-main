import 'package:grouport/core/motion/pressable.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

class ProfileItem extends StatelessWidget {
  const ProfileItem({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    this.value,
    this.color,
    this.trailing,
    this.showDivider = true,
  });
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  final String? value;
  final Color? color;
  final Widget? trailing;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final c = color ?? p.ink;
    return Pressable(
      onTap: onTap,
      pressedScale: 0.98,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: color == null ? p.surfaceSunk : c.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(icon, size: 19, color: color ?? p.inkSoft),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: context.text.titleSmall?.copyWith(color: c),
              ),
            ),
            if (value != null) Text(value!, style: context.text.bodyMedium),
            const SizedBox(width: 6),
            trailing ??
                Icon(Icons.chevron_right_rounded, color: p.inkMuted, size: 22),
          ],
        ),
      ),
    );
  }
}
