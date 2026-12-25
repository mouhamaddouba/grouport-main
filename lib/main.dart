import 'package:flutter/material.dart';
import 'grouport_app.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart';
// ignore: depend_on_referenced_packages
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_locales.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp();
  Get.put(
    UserController(),
    tag: ControllerTags.userControllerTag,
    permanent: true,
  );

  runApp(
    EasyLocalization(
      supportedLocales: const [kArabicLocale, kEnglishLocale, kGermanLocale],
      path: 'assets/locales',
      fallbackLocale: const Locale('en'),
      saveLocale: true,
      useOnlyLangCode: true,
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, widget) {
          return const GrouportApp();
        },
      ),
    ),
  );
}
