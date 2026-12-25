import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/features/auth/presentation/screen/phone_verification_screen.dart';
import 'package:grouport/features/auth/presentation/screen/signin_screen.dart';
import 'package:grouport/features/auth/presentation/widget/login_button.dart';
import 'package:grouport/features/customer_drive/presentation/widget/drive_request_view.dart';
import 'package:grouport/features/customer_drive/presentation/widget/trip_details_view.dart';
import 'package:grouport/features/home_screen/presentation/screen/home_screen.dart';
import 'package:grouport/features/intro_splash/presentation/screen/intro_screen.dart';
import 'package:grouport/features/map/application/control/map_controller.dart';
import 'package:grouport/features/network/mock/mock_backend.dart';
import 'package:grouport/features/rating/presentation/screen/rating_screen.dart';

import 'helpers.dart';

Finder buttonWithIcon(IconData icon) =>
    find.widgetWithIcon(GeneralAppActionsButton, icon);

void main() {
  setUpAll(loadAppFonts);
  setUp(() => MockBackend.reset(clock: () => fakeNow));

  testWidgets('passenger: intro, sign in, find a driver, ride, rate', (
    tester,
  ) async {
    await bootApp(tester);
    await settle(tester, 900);
    await shot(tester, '01_splash');
    await settle(tester, 2400);
    expect(find.byType(IntroScreen), findsOneWidget);
    await shot(tester, '02_intro_1');

    await tester.drag(find.byType(PageView), const Offset(500, 0));
    await settle(tester);
    await tester.drag(find.byType(PageView), const Offset(500, 0));
    await settle(tester, 2000);
    await shot(tester, '03_intro_3');

    await tapAndSettle(tester, find.byIcon(Icons.arrow_forward_rounded).last);
    expect(find.byType(SignInScreen), findsOneWidget);
    await settle(tester, 800);
    await shot(tester, '04_sign_up');

    // Demo passenger fills the sign-in form.
    await tapAndSettle(tester, find.byIcon(Icons.hail_rounded).last);
    await tapAndSettle(tester, find.byType(LoginButton), 1800);
    expect(find.byType(PhoneVerificationScreen), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, '12');
    await settle(tester, 700);
    await shot(tester, '05_otp');
    await tester.enterText(find.byType(TextField).first, '1234');
    await settle(tester, 2600);
    expect(find.byType(HomeScreen), findsOneWidget);
    await settle(tester, 1500);
    await shot(tester, '06_home_passenger');

    final map = Get.find<MapController>(tag: ControllerTags.mapControllerTag);
    expect(map.destinations, isNotEmpty);
    map.openDestination(map.destinations[2]);
    await settle(tester, 1800);
    await shot(tester, '07_plan_ride');

    await tapAndSettle(tester, buttonWithIcon(Icons.search_rounded), 2200);
    expect(map.mode, MapMode.drivers);
    expect(map.activeTrips, isNotEmpty);
    await shot(tester, '08_drivers');

    map.openTrip(map.activeTrips.first);
    await settle(tester, 1600);
    expect(find.byType(TripDetailsView), findsOneWidget);
    await tapAndSettle(tester, buttonWithIcon(Icons.hail_rounded), 1500);
    await shot(tester, '09_waiting_driver');

    fakeNow = fakeNow.add(const Duration(seconds: 10));
    await settle(tester, 2500);
    expect(find.byType(DriveRequestView), findsOneWidget);
    await shot(tester, '10_ride_confirmed');

    await tapAndSettle(tester, buttonWithIcon(Icons.flag_rounded), 2200);
    expect(find.byType(RatingScreen), findsOneWidget);
    await tapAndSettle(tester, find.byIcon(Icons.star_rounded).at(3), 800);
    await shot(tester, '11_rating');
    await tester.tap(find.byType(GeneralAppActionsButton).last);
    await settle(tester, 2800);
    expect(find.byType(RatingScreen), findsNothing);

    await stopApp(tester);
  });
}
