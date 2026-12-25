import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_prefs_keys.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/features/map/presentation/widget/app_map_view.dart';
import 'package:grouport/features/network/mock/mock_backend.dart';
import 'package:grouport/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GlobalKey shotKey = GlobalKey();

/// Virtual time for the demo backend's queued notifications.
DateTime fakeNow = DateTime(2026, 12, 25, 19, 30);

Future<void> loadAppFonts() async {
  Future<void> load(String family, List<String> files) async {
    final loader = FontLoader(family);
    for (final f in files) {
      final bytes = File(f).readAsBytesSync();
      loader.addFont(Future.value(ByteData.view(bytes.buffer)));
    }
    await loader.load();
  }

  await load('Readex Pro', ['assets/fonts/ReadexPro.ttf']);
  await load('IBM Plex Sans Arabic', [
    'assets/fonts/IBMPlexSansArabic-Regular.ttf',
    'assets/fonts/IBMPlexSansArabic-Medium.ttf',
    'assets/fonts/IBMPlexSansArabic-SemiBold.ttf',
    'assets/fonts/IBMPlexSansArabic-Bold.ttf',
  ]);
  final flutterRoot = Platform.environment['FLUTTER_ROOT'];
  if (flutterRoot != null) {
    final icons = File(
      '$flutterRoot/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    );
    if (icons.existsSync()) await load('MaterialIcons', [icons.path]);
  }
}

/// Logs a demo account in on the engine and returns the saved prefs for it.
Map<String, Object> loggedInPrefs(String phone, {bool dark = false}) {
  final r = MockBackend.engine.handle('POST', '/login', {
    'phone': phone,
    'password': '12345678',
  }, lang: 'ar');
  return {
    PreferencesKeys.userInfoKey: jsonEncode(r.body['response']),
    PreferencesKeys.isDarkModeActiveKey: dark,
  };
}

Future<void> bootApp(
  WidgetTester tester, {
  Locale locale = const Locale('ar'),
  Map<String, Object> prefs = const {},
  bool resetEngine = true,
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  tester.view.padding = const FakeViewPadding(top: 141, bottom: 102);
  tester.view.viewPadding = const FakeViewPadding(top: 141, bottom: 102);
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues(prefs);
  await tester.runAsync(EasyLocalization.ensureInitialized);
  MockBackend.latency = () => Duration.zero;
  forceDrawnMap = true;

  Get.reset();
  Get.testMode = true;
  Get.put(
    UserController(),
    tag: ControllerTags.userControllerTag,
    permanent: true,
  );

  await tester.pumpWidget(
    RepaintBoundary(
      key: shotKey,
      child: GrouportRoot(startLocale: locale),
    ),
  );
  // Translations load from real assets; wait until the app is built.
  for (
    var i = 0;
    i < 80 && find.byType(GetMaterialApp).evaluate().isEmpty;
    i++
  ) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump(const Duration(milliseconds: 16));
  }
  await tester.pump();
}

/// Lets animations and fake timers run without waiting for every
/// (infinite) animation to stop.
Future<void> settle(WidgetTester tester, [int ms = 1400]) async {
  for (var t = 0; t < ms; t += 100) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> stopApp(WidgetTester tester) async {
  final UserController user = Get.find(tag: ControllerTags.userControllerTag);
  user.stopNotifications();
  await tester.pumpWidget(const SizedBox());
  await settle(tester, 600);
}

/// Saves a PNG of the current frame when SHOTS_DIR is set.
Future<void> shot(WidgetTester tester, String name) async {
  final dir = Platform.environment['SHOTS_DIR'];
  if (dir == null || dir.isEmpty) return;
  await tester.pump(const Duration(milliseconds: 16));
  await tester.runAsync(() async {
    final boundary =
        shotKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final ui.Image image = await boundary.toImage(pixelRatio: 3);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    Directory(dir).createSync(recursive: true);
    File('$dir/$name.png').writeAsBytesSync(data!.buffer.asUint8List());
  });
}

Future<void> tapAndSettle(
  WidgetTester tester,
  Finder f, [
  int ms = 1400,
]) async {
  await tester.ensureVisible(f);
  await tester.pump(const Duration(milliseconds: 300));
  await tester.tap(f, warnIfMissed: false);
  await settle(tester, ms);
}
