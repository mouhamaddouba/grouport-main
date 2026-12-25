import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/page_indicator.dart';
import 'package:grouport/features/auth/presentation/screen/signin_screen.dart';

import '../../data/sources/intro_data.dart';
import '../../domain/dtos/intro_object.dart';
import '../widget/intro_scenes.dart';
import '../widget/lane_backdrop.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key, this.initialPage = 0});

  final int initialPage;

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  late final PageController pageController = PageController(
    initialPage: widget.initialPage,
  );
  late final List<IntroObject> introData = IntroData.getData();
  late int carouselIndex = widget.initialPage;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void _next() {
    if (carouselIndex < introData.length - 1) {
      pageController.nextPage(duration: Motion.slow, curve: Motion.glide);
    } else {
      Get.to(() => const SignInScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final last = carouselIndex == introData.length - 1;
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: LaneBackdrop()),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 12, 0),
                  child: Row(
                    children: [
                      Text('Grouport', style: context.text.titleLarge),
                      const Spacer(),
                      AnimatedOpacity(
                        duration: Motion.base,
                        opacity: last ? 0 : 1,
                        child: TextButton(
                          onPressed: last
                              ? null
                              : () => pageController.animateToPage(
                                  introData.length - 1,
                                  duration: Motion.slow,
                                  curve: Motion.glide,
                                ),
                          child: Text(
                            locale.tr(AppLocales.skip),
                            style: context.text.labelLarge?.copyWith(
                              color: p.inkSoft,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: AnimatedBuilder(
                    animation: pageController,
                    builder: (context, _) {
                      final page =
                          pageController.hasClients &&
                              pageController.position.haveDimensions
                          ? pageController.page ?? carouselIndex.toDouble()
                          : carouselIndex.toDouble();
                      return PageView.builder(
                        controller: pageController,
                        itemCount: introData.length,
                        physics: const BouncingScrollPhysics(),
                        onPageChanged: (index) =>
                            setState(() => carouselIndex = index),
                        itemBuilder: (context, index) {
                          final delta = (page - index).clamp(-1.0, 1.0);
                          return _IntroPage(
                            item: introData[index],
                            index: index,
                            delta: delta,
                          );
                        },
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 26),
                  child: Row(
                    children: [
                      PageIndicator(
                        currentPageIndex: carouselIndex,
                        totalScreens: introData.length,
                      ),
                      const Spacer(),
                      _MorphingNextButton(expanded: last, onTap: _next),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IntroPage extends StatelessWidget {
  const _IntroPage({
    required this.item,
    required this.index,
    required this.delta,
  });

  final IntroObject item;
  final int index;
  final double delta;

  @override
  Widget build(BuildContext context) {
    final fade = (1 - delta.abs() * 1.4).clamp(0.0, 1.0);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final dir = rtl ? -1.0 : 1.0;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const Spacer(),
          Transform.translate(
            offset: Offset(delta * 60 * dir, 0),
            child: Transform.scale(
              scale: 1 - delta.abs() * 0.08,
              child: AspectRatio(
                aspectRatio: 0.98,
                child: IntroScene(index: index, delta: delta),
              ),
            ),
          ),
          const Spacer(),
          Opacity(
            opacity: fade,
            child: Transform.translate(
              offset: Offset(delta * 110 * dir, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: context.text.displaySmall),
                  const SizedBox(height: 12),
                  Text(
                    item.subtitle,
                    style: context.text.bodyLarge?.copyWith(
                      color: context.palette.inkSoft,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 26),
        ],
      ),
    );
  }
}

class _MorphingNextButton extends StatelessWidget {
  const _MorphingNextButton({required this.expanded, required this.onTap});

  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Hero(
      tag: 'signInButton',
      child: Pressable(
        onTap: onTap,
        child: AnimatedContainer(
          duration: Motion.slow,
          curve: Motion.calm,
          height: 60,
          width: expanded ? 176 : 60,
          decoration: BoxDecoration(
            color: p.lane,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: p.lane.withValues(alpha: 0.32),
                blurRadius: 24,
                offset: const Offset(0, 12),
                spreadRadius: -8,
              ),
            ],
          ),
          child: ClipRect(
            child: OverflowBox(
              maxWidth: 176,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedSize(
                    duration: Motion.slow,
                    curve: Motion.calm,
                    child: expanded
                        ? Padding(
                            padding: const EdgeInsetsDirectional.only(end: 8),
                            child: Text(
                              locale.tr(AppLocales.getStarted),
                              style: context.text.labelLarge?.copyWith(
                                color: p.onLane,
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                  Icon(Icons.arrow_forward_rounded, color: p.onLane, size: 22),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
