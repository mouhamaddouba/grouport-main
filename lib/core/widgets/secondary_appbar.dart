import 'package:grouport/core/motion/fade_slide_in.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

import 'general_back_button.dart';

/// Header used by inner screens: a round back button, a large calm title
/// and an optional subtitle, sitting on the warm canvas.
class SecondaryAppBar extends StatelessWidget {
  const SecondaryAppBar({
    required this.child,
    super.key,
    required this.title,
    this.subtitle,
    this.backIcon,
    this.centerTitle = false,
    this.action,
  });
  final Widget child;
  final String title;
  final String? subtitle;
  final Widget? backIcon;
  final bool centerTitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return ColoredBox(
      color: p.canvas,
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 0),
              child: Row(
                children: [
                  backIcon ?? const GeneralBackButton(),
                  if (centerTitle)
                    Expanded(
                      child: Text(
                        title,
                        textAlign: TextAlign.center,
                        style: context.text.titleLarge,
                      ),
                    )
                  else
                    const Spacer(),
                  action ?? const SizedBox(width: 46),
                ],
              ),
            ),
            if (!centerTitle)
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 22, 24, 4),
                child: FadeSlideIn(
                  child: Text(title, style: context.text.headlineLarge),
                ),
              ),
            if (subtitle != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 6, 24, 0),
                child: FadeSlideIn(
                  delay: const Duration(milliseconds: 70),
                  child: Text(subtitle!, style: context.text.bodyMedium),
                ),
              ),
            const SizedBox(height: 12),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}
