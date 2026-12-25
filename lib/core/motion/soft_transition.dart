import 'package:get/get.dart';
import 'package:grouport/core/ui.dart';

import 'motion.dart';

/// Page transition used for every screen pushed through GetX.
///
/// The incoming page fades in, rises a few pixels and grows from 98.5%;
/// the page underneath dims and recedes very slightly. No sliding panels.
class SoftTransition extends CustomTransition {
  @override
  Widget buildTransition(
    BuildContext context,
    Curve? curve,
    Alignment? alignment,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return SoftPageTransition(
      animation: animation,
      secondaryAnimation: secondaryAnimation,
      child: child,
    );
  }
}

class SoftPageTransition extends StatelessWidget {
  const SoftPageTransition({
    super.key,
    required this.animation,
    required this.secondaryAnimation,
    required this.child,
  });

  final Animation<double> animation;
  final Animation<double> secondaryAnimation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final enter = CurvedAnimation(
      parent: animation,
      curve: Motion.calm,
      reverseCurve: Curves.easeInCubic,
    );
    final behind = CurvedAnimation(
      parent: secondaryAnimation,
      curve: Motion.calm,
      reverseCurve: Motion.calm.flipped,
    );
    return AnimatedBuilder(
      animation: Listenable.merge([enter, behind]),
      child: child,
      builder: (context, child) {
        final e = enter.value;
        final b = behind.value;
        return Opacity(
          opacity: (Curves.easeOut.transform(animation.value) * (1 - b * 0.35))
              .clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, 18 * (1 - e) - 6 * b),
            child: Transform.scale(
              scale: (0.985 + 0.015 * e) - 0.015 * b,
              child: child,
            ),
          ),
        );
      },
    );
  }
}

/// A plain [PageRoute] with the same soft motion, for places that push
/// routes without GetX.
class SoftPageRoute<T> extends PageRouteBuilder<T> {
  SoftPageRoute({required WidgetBuilder builder, super.settings})
    : super(
        transitionDuration: Motion.page,
        reverseTransitionDuration: const Duration(milliseconds: 380),
        pageBuilder: (context, _, _) => builder(context),
        transitionsBuilder: (context, animation, secondary, child) =>
            SoftPageTransition(
              animation: animation,
              secondaryAnimation: secondary,
              child: child,
            ),
      );
}
