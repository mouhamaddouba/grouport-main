import 'dart:async';

import 'package:get/get.dart';
import 'package:grouport/core/motion/motion.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

enum ToastKind { info, reward, warning }

OverlayEntry? _current;

/// A soft card that glides down from the top, rests, and drifts away.
void showAppToast(
  String message, {
  String? title,
  ToastKind kind = ToastKind.info,
  Duration visibleFor = const Duration(milliseconds: 3200),
}) {
  final overlay = Get.key.currentState?.overlay;
  if (overlay == null) return;
  _current?.remove();
  late OverlayEntry entry;
  entry = OverlayEntry(
    builder: (context) => _Toast(
      title: title,
      message: message,
      kind: kind,
      visibleFor: visibleFor,
      onDone: () {
        if (_current == entry) _current = null;
        if (entry.mounted) entry.remove();
      },
    ),
  );
  _current = entry;
  overlay.insert(entry);
}

class _Toast extends StatefulWidget {
  const _Toast({
    required this.message,
    required this.kind,
    required this.visibleFor,
    required this.onDone,
    this.title,
  });

  final String? title;
  final String message;
  final ToastKind kind;
  final Duration visibleFor;
  final VoidCallback onDone;

  @override
  State<_Toast> createState() => _ToastState();
}

class _ToastState extends State<_Toast> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Motion.slow,
    reverseDuration: Motion.base,
  )..forward();
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.visibleFor, _dismiss);
  }

  Future<void> _dismiss() async {
    _timer?.cancel();
    if (!mounted) return;
    await _c.reverse();
    widget.onDone();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final (Color tint, Color soft, IconData icon) = switch (widget.kind) {
      ToastKind.reward => (p.amber, p.amberSoft, Icons.auto_awesome_rounded),
      ToastKind.warning => (p.coral, p.coralSoft, Icons.info_outline_rounded),
      ToastKind.info => (p.lane, p.laneSoft, Icons.notifications_none_rounded),
    };
    final anim = CurvedAnimation(
      parent: _c,
      curve: Motion.calm,
      reverseCurve: Curves.easeInCubic,
    );
    return Positioned(
      top: MediaQuery.of(context).padding.top + 10,
      left: 14,
      right: 14,
      child: AnimatedBuilder(
        animation: anim,
        builder: (context, child) => Opacity(
          opacity: anim.value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, -26 * (1 - anim.value)),
            child: Transform.scale(
              scale: 0.96 + 0.04 * anim.value,
              child: child,
            ),
          ),
        ),
        child: GestureDetector(
          onTap: _dismiss,
          onVerticalDragEnd: (_) => _dismiss(),
          child: Material(
            color: p.surface,
            borderRadius: BorderRadius.circular(24),
            elevation: 0,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                boxShadow: softShadow(p, lift: 1.2),
              ),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: soft,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(icon, color: tint, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget.title != null)
                          Text(widget.title!, style: context.text.titleSmall),
                        Text(
                          widget.message,
                          style: context.text.bodyMedium,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
