import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/bottom_sheet_handle.dart';
import 'package:grouport/core/widgets/dialog/show_acceptable_dialog.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/features/driver_trip/application/control/driver_trip_controller.dart';
import 'package:grouport/features/driver_trip/presentation/widget/applied_passengers_list.dart';

class AppliedPassengersScreen extends StatelessWidget {
  const AppliedPassengersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return SoftSheetBody(
      child: GetBuilder<DriverTripController>(
        tag: ControllerTags.driverTripControllerTag,
        builder: (driverTripController) {
          final count = driverTripController.appliedUsers.length;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      locale.tr(AppLocales.passengersList),
                      style: context.text.headlineMedium,
                    ),
                  ),
                  SoftBadge(
                    text: locale.tr(AppLocales.tripLive),
                    color: p.sage,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                locale.tr(
                  AppLocales.seatsTaken,
                  args: ['$count', '${driverTripController.seats}'],
                ),
                style: context.text.bodyMedium,
              ),
              const SizedBox(height: 16),
              AnimatedSize(
                duration: Motion.slow,
                curve: Motion.calm,
                child: const AppliedPassengersList(),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  GeneralAppActionsButton(
                    icon: Icons.close_rounded,
                    isOutLine: true,
                    color: p.inkSoft,
                    onTap: () =>
                        driverTripController.finishTrip(showMessage: false),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GeneralAppActionsButton(
                      loading: driverTripController.loadingData,
                      onTap: () {
                        driverTripController.startTrip();
                      },
                      title: locale.tr(AppLocales.go),
                      icon: Icons.navigation_rounded,
                      color: count > 0 ? p.lane : p.inkMuted,
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
