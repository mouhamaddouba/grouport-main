import 'package:get/get.dart';
import 'package:grouport/core/motion/pressable.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

class GeneralBackButton extends StatelessWidget {
  const GeneralBackButton({super.key, this.onTap, this.icon});

  final VoidCallback? onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return RoundIconButton(
      icon: icon ?? Icons.arrow_back_rounded,
      onTap: onTap ?? () => Get.back(),
    );
  }
}

/// Circular soft button used in headers and over the map.
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 46,
    this.mirrorInRtl = false,
    this.badge = false,
    this.background,
    this.foreground,
  });

  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final bool mirrorInRtl;
  final bool badge;
  final Color? background;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    Widget glyph = Icon(icon, size: size * 0.46, color: foreground ?? p.ink);
    if (mirrorInRtl && rtl) {
      glyph = Transform.flip(flipX: true, child: glyph);
    }
    return Pressable(
      onTap: onTap,
      pressedScale: 0.9,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: background ?? p.surface,
          shape: BoxShape.circle,
          boxShadow: softShadow(p, lift: 0.55),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            glyph,
            if (badge)
              PositionedDirectional(
                top: size * 0.24,
                end: size * 0.26,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: p.amber,
                    shape: BoxShape.circle,
                    border: Border.all(color: p.surface, width: 1.5),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
