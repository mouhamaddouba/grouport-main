import 'package:flutter_svg/flutter_svg.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

import 'app_loading_indicator.dart';

/// The one button of the app: a soft pill that sinks when pressed and turns
/// into breathing dots while its action runs.
class GeneralAppActionsButton extends StatelessWidget {
  GeneralAppActionsButton({
    super.key,
    this.title,
    this.iconPath,
    this.icon,
    required this.onTap,
    this.width,
    this.height,
    this.color,
    this.titleColor,
    this.showShadow = false,
    this.isOutLine = false,
    this.loading = false,
    this.trailingIcon,
  }) {
    assert(title != null || iconPath != null || icon != null);
  }
  final String? title;
  final String? iconPath;
  final IconData? icon;
  final IconData? trailingIcon;
  final VoidCallback onTap;
  final double? width;
  final double? height;
  final Color? color;
  final Color? titleColor;
  final bool showShadow;
  final bool isOutLine;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final background = isOutLine ? p.surface : (color ?? p.lane);
    final foreground = isOutLine
        ? (color ?? p.lane)
        : (titleColor ??
              (ThemeData.estimateBrightnessForColor(background) ==
                      Brightness.dark
                  ? Colors.white
                  : p.ink));
    final iconOnly = title == null;
    final h = height ?? (iconOnly ? 52.0 : 58.0);

    return Pressable(
      onTap: loading ? null : onTap,
      child: AnimatedContainer(
        duration: Motion.base,
        curve: Motion.calm,
        width: width ?? (iconOnly ? h : double.infinity),
        height: h,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(h / 2.6),
          border: isOutLine
              ? Border.all(
                  color: foreground.withValues(alpha: 0.35),
                  width: 1.4,
                )
              : null,
          boxShadow: showShadow || (!isOutLine && color == null)
              ? [
                  BoxShadow(
                    color: background.withValues(alpha: 0.28),
                    blurRadius: 22,
                    offset: const Offset(0, 10),
                    spreadRadius: -8,
                  ),
                ]
              : null,
        ),
        child: AnimatedSwitcher(
          duration: Motion.quick,
          switchInCurve: Motion.calm,
          transitionBuilder: (child, a) => FadeTransition(
            opacity: a,
            child: ScaleTransition(
              scale: Tween(begin: 0.92, end: 1.0).animate(a),
              child: child,
            ),
          ),
          child: loading
              ? AppLoadingIndicator(
                  key: const ValueKey('loading'),
                  color: foreground,
                  size: 7,
                )
              : Row(
                  key: const ValueKey('content'),
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (icon != null)
                      Icon(icon, color: foreground, size: 21)
                    else if (iconPath != null)
                      SvgPicture.asset(
                        iconPath!,
                        width: 22,
                        colorFilter: ColorFilter.mode(
                          foreground,
                          BlendMode.srcIn,
                        ),
                      ),
                    if (title != null && (icon != null || iconPath != null))
                      const SizedBox(width: 10),
                    if (title != null)
                      Flexible(
                        child: Text(
                          title!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.labelLarge?.copyWith(
                            color: foreground,
                            fontSize: 15.5,
                          ),
                        ),
                      ),
                    if (trailingIcon != null) ...[
                      const SizedBox(width: 8),
                      Icon(trailingIcon, color: foreground, size: 19),
                    ],
                  ],
                ),
        ),
      ),
    );
  }
}
