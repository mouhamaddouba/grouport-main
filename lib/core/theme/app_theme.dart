import 'package:grouport/core/ui.dart';

import 'app_palette.dart';

class AppFonts {
  static const String display = 'Readex Pro';
  static const String body = 'IBM Plex Sans Arabic';
}

class AppTheme {
  static ThemeData light() => _build(AppPalette.light);
  static ThemeData dark() => _build(AppPalette.dark);

  static ThemeData _build(AppPalette p) {
    final brightness = p.isDark ? Brightness.dark : Brightness.light;
    final scheme =
        ColorScheme.fromSeed(
          seedColor: p.lane,
          brightness: brightness,
        ).copyWith(
          primary: p.lane,
          onPrimary: p.onLane,
          secondary: p.amber,
          surface: p.surface,
          onSurface: p.ink,
          error: p.coral,
        );

    TextStyle display(double size, FontWeight w, {double h = 1.2}) => TextStyle(
      fontFamily: AppFonts.display,
      fontSize: size,
      fontWeight: w,
      height: h,
      color: p.ink,
      letterSpacing: -0.2,
    );
    TextStyle body(double size, FontWeight w, {double h = 1.45, Color? c}) =>
        TextStyle(
          fontFamily: AppFonts.body,
          fontSize: size,
          fontWeight: w,
          height: h,
          color: c ?? p.ink,
        );

    final textTheme = TextTheme(
      displayLarge: display(44, FontWeight.w600, h: 1.08),
      displayMedium: display(36, FontWeight.w600, h: 1.1),
      displaySmall: display(30, FontWeight.w600, h: 1.12),
      headlineLarge: display(26, FontWeight.w600),
      headlineMedium: display(22, FontWeight.w600),
      headlineSmall: display(19, FontWeight.w500),
      titleLarge: display(17, FontWeight.w500),
      titleMedium: body(15.5, FontWeight.w600),
      titleSmall: body(13.5, FontWeight.w600),
      bodyLarge: body(15, FontWeight.w400),
      bodyMedium: body(13.5, FontWeight.w400, c: p.inkSoft),
      bodySmall: body(12, FontWeight.w400, c: p.inkMuted),
      labelLarge: body(14.5, FontWeight.w600),
      labelMedium: body(12.5, FontWeight.w600, c: p.inkSoft),
      labelSmall: body(11, FontWeight.w600, c: p.inkMuted, h: 1.3),
    );

    OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide(color: c, width: w),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      extensions: [p],
      fontFamily: AppFonts.body,
      textTheme: textTheme,
      primaryColor: p.lane,
      focusColor: p.lane,
      canvasColor: p.canvas,
      scaffoldBackgroundColor: p.canvas,
      cardColor: p.surface,
      hintColor: p.inkMuted,
      shadowColor: p.shadow,
      dividerColor: p.line,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      dividerTheme: DividerThemeData(color: p.line, thickness: 1, space: 1),
      appBarTheme: AppBarTheme(
        backgroundColor: p.canvas,
        foregroundColor: p.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: p.lane,
        selectionColor: p.laneSoft,
        selectionHandleColor: p.lane,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.surfaceSoft,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 17,
        ),
        hintStyle: body(14.5, FontWeight.w400, c: p.inkMuted),
        border: border(p.line),
        enabledBorder: border(p.line),
        disabledBorder: border(p.line),
        focusedBorder: border(p.lane, 1.4),
        errorBorder: border(p.coral),
        focusedErrorBorder: border(p.coral, 1.4),
        errorStyle: body(11.5, FontWeight.w500, c: p.coral),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
        modalBackgroundColor: Colors.transparent,
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: p.canvas,
        scrimColor: p.ink.withValues(alpha: 0.28),
      ),
    );
  }
}
