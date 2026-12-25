import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/features/auth/presentation/widget/login_button.dart';
import 'package:grouport/features/network/mock/mock_backend.dart';

import 'helpers.dart';

Finder buttonWithIcon(IconData icon) =>
    find.widgetWithIcon(GeneralAppActionsButton, icon);

void main() {
  setUpAll(loadAppFonts);
  setUp(() => MockBackend.reset(clock: () => fakeNow));

  testWidgets('sign in with a wrong password shows a calm message', (
    tester,
  ) async {
    await bootApp(tester, locale: const Locale('en'));
    await settle(tester, 3600);
    await tapAndSettle(tester, find.text('Skip'));
    await tapAndSettle(tester, find.byIcon(Icons.arrow_forward_rounded).last);
    await tapAndSettle(
      tester,
      find.byIcon(Icons.directions_car_filled_rounded).last,
    );
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.last, 'wrong-pass');
    await tapAndSettle(tester, find.byType(LoginButton), 1600);
    expect(
      find.text('No account with this phone number and password'),
      findsOneWidget,
    );
    await shot(tester, '23_wrong_password_en');
    final user = Get.find<UserController>(
      tag: ControllerTags.userControllerTag,
    );
    expect(user.userData, isNull);
    await stopApp(tester);
  });
}
