import 'package:flutter/services.dart';
import 'package:grouport/core/motion/motion.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

/// Four soft boxes over one hidden field. Each digit drops in gently, the
/// active box breathes, and all of them turn green once verified.
class OtpBoxes extends StatefulWidget {
  const OtpBoxes({
    super.key,
    required this.controller,
    required this.onCompleted,
    this.length = 4,
    this.verified = false,
    this.autofocus = true,
  });

  final TextEditingController controller;
  final ValueChanged<String> onCompleted;
  final int length;
  final bool verified;
  final bool autofocus;

  @override
  State<OtpBoxes> createState() => _OtpBoxesState();
}

class _OtpBoxesState extends State<OtpBoxes> {
  final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_changed);
    _focus.addListener(() => setState(() {}));
  }

  void _changed() {
    setState(() {});
    if (widget.controller.text.length == widget.length) {
      widget.onCompleted(widget.controller.text);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_changed);
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final text = widget.controller.text;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        children: [
          Opacity(
            opacity: 0,
            child: SizedBox(
              height: 72,
              child: TextField(
                controller: widget.controller,
                focusNode: _focus,
                autofocus: widget.autofocus,
                keyboardType: TextInputType.number,
                maxLength: widget.length,
                showCursor: false,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
            ),
          ),
          GestureDetector(
            onTap: () => _focus.requestFocus(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(widget.length, (i) {
                final filled = i < text.length;
                final active = i == text.length && _focus.hasFocus;
                final color = widget.verified
                    ? p.sage
                    : (active ? p.lane : (filled ? p.ink : p.line));
                return AnimatedContainer(
                  duration: Motion.base,
                  curve: Motion.calm,
                  margin: const EdgeInsets.symmetric(horizontal: 7),
                  width: 62,
                  height: 72,
                  decoration: BoxDecoration(
                    color: widget.verified
                        ? p.sageSoft
                        : (active ? p.laneSoft : p.surface),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: color.withValues(
                        alpha: filled || active ? 0.8 : 1,
                      ),
                      width: active ? 1.6 : 1.2,
                    ),
                    boxShadow: active ? softShadow(p, lift: 0.5) : null,
                  ),
                  child: Center(
                    child: AnimatedSwitcher(
                      duration: Motion.base,
                      switchInCurve: Motion.calm,
                      transitionBuilder: (child, a) => FadeTransition(
                        opacity: a,
                        child: SlideTransition(
                          position: Tween(
                            begin: const Offset(0, -0.4),
                            end: Offset.zero,
                          ).animate(a),
                          child: child,
                        ),
                      ),
                      child: filled
                          ? Text(
                              text[i],
                              key: ValueKey('d$i${text[i]}'),
                              style: context.text.headlineLarge?.copyWith(
                                color: widget.verified ? p.sage : p.ink,
                              ),
                            )
                          : _Caret(key: ValueKey('c$i'), visible: active),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _Caret extends StatefulWidget {
  const _Caret({super.key, required this.visible});
  final bool visible;

  @override
  State<_Caret> createState() => _CaretState();
}

class _CaretState extends State<_Caret> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.visible) {
      return Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: context.palette.inkMuted.withValues(alpha: 0.35),
          shape: BoxShape.circle,
        ),
      );
    }
    return FadeTransition(
      opacity: CurvedAnimation(parent: _c, curve: Motion.breathe),
      child: Container(
        width: 2,
        height: 26,
        decoration: BoxDecoration(
          color: context.palette.lane,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}
