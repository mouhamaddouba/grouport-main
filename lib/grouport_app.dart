import 'package:easy_localization/easy_localization.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/motion/motion.dart';
import 'package:grouport/core/motion/soft_transition.dart';
import 'package:grouport/core/theme/app_theme.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/utilities/theme_controller.dart';
import 'package:grouport/features/intro_splash/presentation/screen/splash_screen.dart';

class GrouportApp extends StatelessWidget {
  const GrouportApp({super.key, this.home});

  /// Lets tests start on any screen.
  final Widget? home;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      init: ThemeController(),
      tag: kThemeControllerTag,
      builder: (themeController) {
        return GetMaterialApp(
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          title: 'Grouport',
          debugShowCheckedModeBanner: false,
          customTransition: SoftTransition(),
          transitionDuration: Motion.page,
          builder: (context, widget) {
            return MediaQuery(
              /// Setting font does not change with system font size
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.noScaling),
              child: widget!,
            );
          },
          home: home ?? const SplashScreen(),
          themeMode: themeController.themeMode,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
        );
      },
    );
  }
}
