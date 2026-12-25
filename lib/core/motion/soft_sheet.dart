import 'package:get/get.dart';
import 'package:grouport/core/ui.dart';

import 'motion.dart';

/// Opens a bottom sheet that glides up slowly and settles without bounce.
Future<T?> showSoftSheet<T>({
  required WidgetBuilder builder,
  BuildContext? context,
  bool isDismissible = true,
  bool enableDrag = true,
  bool isScrollControlled = true,
}) {
  final ctx = context ?? Get.context!;
  return showModalBottomSheet<T>(
    context: ctx,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    isScrollControlled: isScrollControlled,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    barrierColor: const Color(0xFF0E1220).withValues(alpha: 0.22),
    sheetAnimationStyle: AnimationStyle(
      curve: Motion.calm,
      duration: Motion.sheet,
      reverseCurve: Curves.easeInCubic,
      reverseDuration: const Duration(milliseconds: 320),
    ),
    builder: builder,
  );
}
