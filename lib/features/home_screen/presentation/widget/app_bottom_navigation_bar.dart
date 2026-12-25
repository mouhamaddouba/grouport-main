import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

/// Floating frosted dock with a soft pill that glides to the active tab.
class AppBottomNavigationBar extends StatelessWidget {
  const AppBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });
  final int currentIndex;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final items = [
      (Icons.map_outlined, Icons.map_rounded, locale.tr(AppLocales.home)),
      (
        Icons.insights_outlined,
        Icons.insights_rounded,
        locale.tr(AppLocales.statisticsScreenTitle),
      ),
      (
        Icons.person_outline_rounded,
        Icons.person_rounded,
        locale.tr(AppLocales.profile),
      ),
    ];
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 14),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BackdropFilter(
            filter: ui.ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: Container(
              height: 64,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: p.surface.withValues(alpha: 0.86),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: p.line.withValues(alpha: 0.7)),
                boxShadow: softShadow(p, lift: 1),
              ),
              child: LayoutBuilder(
                builder: (context, box) {
                  final w = box.maxWidth / items.length;
                  final rtl = Directionality.of(context) == TextDirection.rtl;
                  final visual = rtl
                      ? items.length - 1 - currentIndex
                      : currentIndex;
                  return Stack(
                    children: [
                      AnimatedPositioned(
                        duration: Motion.slow,
                        curve: Motion.glide,
                        left: w * visual,
                        top: 0,
                        bottom: 0,
                        width: w,
                        child: Container(
                          decoration: BoxDecoration(
                            color: p.laneSoft,
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                      ),
                      Row(
                        children: List.generate(items.length, (i) {
                          final active = i == currentIndex;
                          return Expanded(
                            child: Pressable(
                              onTap: () => onTap(i),
                              pressedScale: 0.92,
                              child: Center(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    AnimatedSwitcher(
                                      duration: Motion.quick,
                                      child: Icon(
                                        active ? items[i].$2 : items[i].$1,
                                        key: ValueKey(active),
                                        size: 22,
                                        color: active ? p.lane : p.inkMuted,
                                      ),
                                    ),
                                    AnimatedSize(
                                      duration: Motion.base,
                                      curve: Motion.calm,
                                      child: active
                                          ? Padding(
                                              padding:
                                                  const EdgeInsetsDirectional.only(
                                                    start: 6,
                                                  ),
                                              child: Text(
                                                items[i].$3,
                                                style: context.text.labelMedium
                                                    ?.copyWith(color: p.lane),
                                              ),
                                            )
                                          : const SizedBox.shrink(),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
