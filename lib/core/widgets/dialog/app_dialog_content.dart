import 'package:grouport/core/motion/fade_slide_in.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';

class AppDialogContent extends StatelessWidget {
  const AppDialogContent({
    super.key,
    required this.message,
    required this.acceptButtonTitle,
    required this.onPress,
    this.title,
    this.image,
    this.icon,
    this.optionalWidget,
    this.optionalWidgetFirst = false,
  });

  final String message;
  final String acceptButtonTitle;
  final VoidCallback onPress;
  final String? title;
  final String? image;
  final IconData? icon;
  final Widget? optionalWidget;
  final bool optionalWidgetFirst;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      constraints: const BoxConstraints(maxWidth: 400),
      padding: const EdgeInsets.fromLTRB(24, 26, 24, 22),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(32),
        boxShadow: softShadow(p, lift: 1.4),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FadeSlideIn(
            scaleFrom: 0.7,
            child: Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                color: p.laneSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon ?? Icons.chat_bubble_outline_rounded,
                color: p.lane,
                size: 28,
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (optionalWidget != null && optionalWidgetFirst) optionalWidget!,
          if (title != null) ...[
            Text(
              title!,
              style: context.text.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
          ],
          Text(
            message,
            textAlign: TextAlign.center,
            style: context.text.bodyLarge?.copyWith(color: p.inkSoft),
          ),
          if (optionalWidget != null && !optionalWidgetFirst) optionalWidget!,
          const SizedBox(height: 22),
          GeneralAppActionsButton(title: acceptButtonTitle, onTap: onPress),
        ],
      ),
    );
  }
}
