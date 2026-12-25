import 'package:get/get.dart';
import 'package:grouport/core/motion/motion.dart';
import 'package:grouport/core/ui.dart';

/// Opens [child] centred, fading in while it rises and grows from 94%.
Future<T?> showSoftDialog<T>(Widget child, {bool barrierDismissible = true}) {
  return Get.generalDialog<T>(
    barrierDismissible: barrierDismissible,
    barrierLabel: 'dialog',
    barrierColor: const Color(0xFF0E1220).withValues(alpha: 0.32),
    transitionDuration: Motion.slow,
    pageBuilder: (context, _, _) => SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Material(color: Colors.transparent, child: child),
        ),
      ),
    ),
    transitionBuilder: (context, animation, _, child) {
      final t = CurvedAnimation(
        parent: animation,
        curve: Motion.calm,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: AnimatedBuilder(
          animation: t,
          child: child,
          builder: (context, child) => Transform.translate(
            offset: Offset(0, 22 * (1 - t.value)),
            child: Transform.scale(scale: 0.94 + 0.06 * t.value, child: child),
          ),
        ),
      );
    },
  );
}
