import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/utilities/theme_controller.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/features/driver_trip/application/control/driver_trip_controller.dart';
import 'package:grouport/features/driver_trip/presentation/screen/applied_passengers_screen.dart';
import 'package:grouport/features/driver_trip/presentation/screen/on_ride_screen.dart';
import 'package:grouport/features/home_screen/presentation/screen/home_screen.dart';
import 'package:grouport/features/map/application/control/map_controller.dart';
import 'package:grouport/features/network/mock/mock_backend.dart';

import 'helpers.dart';

Finder buttonWithIcon(IconData icon) =>
    find.widgetWithIcon(GeneralAppActionsButton, icon);

void main() {
  setUpAll(loadAppFonts);
  setUp(() => MockBackend.reset(clock: () => fakeNow));

  testWidgets('driver: publish a trip, accept passengers, ride, statistics', (
    tester,
  ) async {
    final prefs = loggedInPrefs('+963944000222');
    await bootApp(tester, prefs: prefs);
    await settle(tester, 3600);
    expect(find.byType(HomeScreen), findsOneWidget);
    await settle(tester, 1200);
    await shot(tester, '12_home_driver');

    final map = Get.find<MapController>(tag: ControllerTags.mapControllerTag);
    map.openDestination(map.destinations[4]);
    await settle(tester, 1800);
    await tapAndSettle(
      tester,
      find.byIcon(Icons.event_seat_rounded).at(1),
      700,
    );
    await shot(tester, '13_new_trip');

    await tapAndSettle(tester, buttonWithIcon(Icons.route_rounded), 2000);
    expect(find.byType(AppliedPassengersScreen), findsOneWidget);
    await shot(tester, '14_waiting_passengers');

    MockBackend.engine.releaseAllNotifications();
    await settle(tester, 2600);
    await shot(tester, '15_incoming_passenger');
    await tapAndSettle(tester, buttonWithIcon(Icons.check_rounded).last, 1000);
    await tapAndSettle(tester, buttonWithIcon(Icons.check_rounded).last, 1500);

    final trip = Get.find<DriverTripController>(
      tag: ControllerTags.driverTripControllerTag,
    );
    expect(trip.appliedUsers.length, 2);
    await shot(tester, '16_passengers_joined');

    await tapAndSettle(tester, buttonWithIcon(Icons.navigation_rounded), 2400);
    expect(find.byType(OnRideScreen), findsOneWidget);
    expect(map.mode, MapMode.ride);
    await shot(tester, '17_on_ride');

    fakeNow = fakeNow.add(const Duration(seconds: 8));
    await settle(tester, 2400);
    await shot(tester, '18_passenger_rated');
    fakeNow = fakeNow.add(const Duration(seconds: 30));
    await settle(tester, 3000);
    expect(trip.appliedUsers, isEmpty);
    expect(find.byType(OnRideScreen), findsNothing);
    await settle(tester, 3600);

    await tapAndSettle(tester, find.byIcon(Icons.insights_outlined), 2400);
    await shot(tester, '19_statistics');
    await tapAndSettle(
      tester,
      find.byIcon(Icons.person_outline_rounded).last,
      2000,
    );
    await shot(tester, '20_profile');

    await tapAndSettle(tester, find.byIcon(Icons.map_outlined), 1200);
    await tapAndSettle(tester, find.byIcon(Icons.notes_rounded), 1500);
    await shot(tester, '21_drawer');

    final theme = Get.find<ThemeController>(tag: kThemeControllerTag);
    await tapAndSettle(tester, find.byIcon(Icons.dark_mode_outlined), 1200);
    expect(theme.isDark, isTrue);
    await tester.tapAt(const Offset(20, 400));
    await settle(tester, 1600);
    await shot(tester, '22_home_dark');

    await stopApp(tester);
  });
}
