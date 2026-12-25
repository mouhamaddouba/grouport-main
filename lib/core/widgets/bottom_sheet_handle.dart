import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

class BottomSheetHandle extends StatelessWidget {
  const BottomSheetHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.only(top: 10, bottom: 14),
        width: 38,
        height: 5,
        decoration: BoxDecoration(
          color: context.palette.inkMuted.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}

/// Rounded floating container every bottom sheet sits in.
class SoftSheetBody extends StatelessWidget {
  const SoftSheetBody({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(22, 0, 22, 18),
    this.showHandle = true,
  });

  final Widget child;
  final EdgeInsets padding;
  final bool showHandle;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(10, 0, 10, 10 + bottom),
      child: Material(
        color: p.surface,
        borderRadius: BorderRadius.circular(32),
        clipBehavior: Clip.antiAlias,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: padding,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [if (showHandle) const BottomSheetHandle(), child],
            ),
          ),
        ),
      ),
    );
  }
}
