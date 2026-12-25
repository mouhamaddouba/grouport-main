import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:grouport/core/utilities/theme_controller.dart';
import 'package:grouport/core/constants/const_colors.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:grouport/features/intro_splash/presentation/screen/splash_screen.dart';

class GrouportApp extends StatelessWidget {
  const GrouportApp({Key? key}) : super(key: key);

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
            title: "Grouport",
            debugShowCheckedModeBanner: false,
            builder: (context, widget) {
              return MediaQuery(
                ///Setting font does not change with system font size
                data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
                child: widget!,
              );
            },
            home: const SplashScreen(),
            themeMode: themeController.themeMode,
            theme: ThemeData(
              appBarTheme: const AppBarTheme(
                backgroundColor: ColorsManager.primaryBlue,
              ),
              primaryColor: ColorsManager.primaryBlue,
              focusColor: ColorsManager.primaryBlue,
              canvasColor: ColorsManager.white,
              scaffoldBackgroundColor: ColorsManager.white,
              hintColor: ColorsManager.hintGrey,
              cardColor: ColorsManager.white,
              shadowColor: ColorsManager.greyShadow,
              splashColor: ColorsManager.lightBlueColor,
              textButtonTheme: TextButtonThemeData(
                style: ButtonStyle(
                  foregroundColor: MaterialStateProperty.all(
                    ColorsManager.lightBlueColor,
                  ),
                ),
              ),
              inputDecorationTheme: InputDecorationTheme(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Theme.of(context).hintColor,
                    width: 0.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: ColorsManager.primaryBlue,
                    width: 0.5,
                  ),
                ),
                hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Theme.of(context).hintColor,
                    ),
              ),
              fontFamily: "IBM Plex Sans",
              textTheme: TextTheme(
                displayLarge: TextStyle(
                  fontSize: 57.sp,
                  fontWeight: FontWeight.w400,
                ),
                displayMedium: TextStyle(
                  fontSize: 45.sp,
                  fontFamily: 'IBM Plex Sans',
                  fontWeight: FontWeight.w400,
                ),
                displaySmall: TextStyle(
                  fontSize: 36.sp,
                  fontFamily: 'IBM Plex Sans',
                  fontWeight: FontWeight.w400,
                ),
                headlineLarge: TextStyle(
                  fontSize: 32.sp,
                  fontFamily: 'IBM Plex Sans',
                  fontWeight: FontWeight.w400,
                ),
                headlineMedium: TextStyle(
                  fontSize: 28.sp,
                  fontFamily: 'IBM Plex Sans',
                  fontWeight: FontWeight.w400,
                ),
                headlineSmall: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w500,
                ),
                titleLarge: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w400,
                ),
                titleMedium: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
                titleSmall: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.10,
                ),
                labelLarge: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
                labelMedium: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
                labelSmall: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                ),
                bodyLarge: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                ),
                bodyMedium: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
                bodySmall: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
              ).apply(
                displayColor: Colors.black,
                bodyColor: ColorsManager.black,
              ),
              colorScheme: ColorScheme.fromSwatch().copyWith(
                secondary: ColorsManager.primaryBlue,
              ),
            ),
          );
        });
  }
}
