import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/motion/motion.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/core/widgets/grouport_mark.dart';
import 'package:grouport/features/home_screen/presentation/screen/home_screen.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/constants/const_localization_keys.dart';

import '../widget/lane_backdrop.dart';
import 'intro_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, this.autoNavigate = true});

  final bool autoNavigate;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1900),
  )..forward();

  Future<void> getHomeScreen() async {
    final UserController userController = Get.find(
      tag: ControllerTags.userControllerTag,
    );
    final minimum = Future<void>.delayed(const Duration(milliseconds: 2100));
    final bool loggedIn = await userController.checkUserToken();
    await minimum;
    if (!mounted) return;
    if (loggedIn) {
      Get.offAll(() => const HomeScreen());
    } else {
      Get.offAll(() => const IntroScreen());
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.autoNavigate) getHomeScreen();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    Animation<double> part(double a, double b) => CurvedAnimation(
      parent: _c,
      curve: Interval(a, b, curve: Motion.calm),
    );
    final mark = part(0.0, 0.62);
    final word = part(0.34, 0.82);
    final tag = part(0.5, 1.0);

    return Scaffold(
      backgroundColor: p.canvas,
      body: Stack(
        children: [
          const Positioned.fill(child: LaneBackdrop()),
          Center(
            child: AnimatedBuilder(
              animation: _c,
              builder: (context, _) => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Opacity(
                    opacity: mark.value.clamp(0.0, 1.0),
                    child: Transform.scale(
                      scale: 0.82 + 0.18 * mark.value,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: p.lane.withValues(
                                alpha: 0.28 * mark.value,
                              ),
                              blurRadius: 40,
                              offset: const Offset(0, 18),
                              spreadRadius: -10,
                            ),
                          ],
                        ),
                        child: GrouportMark(size: 96, progress: mark.value),
                      ),
                    ),
                  ),
                  const SizedBox(height: 26),
                  Opacity(
                    opacity: word.value.clamp(0.0, 1.0),
                    child: Transform.translate(
                      offset: Offset(0, 14 * (1 - word.value)),
                      child: Text(
                        'Grouport',
                        style: context.text.displaySmall?.copyWith(
                          letterSpacing: -0.6,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Opacity(
                    opacity: tag.value.clamp(0.0, 1.0),
                    child: Transform.translate(
                      offset: Offset(0, 10 * (1 - tag.value)),
                      child: Text(
                        locale.tr(AppLocales.tagline),
                        style: context.text.bodyMedium,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
