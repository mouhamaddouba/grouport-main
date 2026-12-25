import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_locales.dart';
import 'package:grouport/core/services/handle_run_time_errors.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/utilities/user_controller.dart';

import 'grouport_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );

  // Firebase delivers trip events on the original server only; the demo
  // servers queue the same events and the app polls for them.
  if (!kIsWeb && !ApiConfig.usesNotificationPolling) {
    try {
      await Firebase.initializeApp();
    } catch (exception) {
      handleRuntimeExceptions(exception);
    }
  }

  Get.put(
    UserController(),
    tag: ControllerTags.userControllerTag,
    permanent: true,
  );

  runApp(const GrouportRoot());
}

class GrouportRoot extends StatelessWidget {
  const GrouportRoot({super.key, this.startLocale});

  final Locale? startLocale;

  @override
  Widget build(BuildContext context) {
    return EasyLocalization(
      supportedLocales: const [kArabicLocale, kEnglishLocale, kGermanLocale],
      path: 'assets/locales',
      fallbackLocale: kEnglishLocale,
      startLocale: startLocale,
      saveLocale: startLocale == null,
      useOnlyLangCode: true,
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, widget) => const GrouportApp(),
      ),
    );
  }
}
