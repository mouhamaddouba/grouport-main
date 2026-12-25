import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/motion/pressable.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

class DrawerItem extends StatelessWidget {
  const DrawerItem({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    this.color,
  });
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final c = color ?? p.ink;
    return Pressable(
      onTap: onTap,
      pressedScale: 0.97,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 14),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          decoration: BoxDecoration(
            color: color == null
                ? Colors.transparent
                : c.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: color == null ? p.surface : Colors.transparent,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(icon, size: 20, color: color ?? p.inkSoft),
              ),
              const SizedBox(width: 12),
              Text(
                locale.tr(title),
                style: context.text.titleSmall?.copyWith(color: c),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
