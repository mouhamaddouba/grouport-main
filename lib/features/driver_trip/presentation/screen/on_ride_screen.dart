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
import 'package:grouport/core/widgets/lane.dart';
import 'package:grouport/features/driver_trip/application/control/driver_trip_controller.dart';
import 'package:grouport/features/driver_trip/presentation/widget/applied_passengers_list.dart';

import '../../data/model/destinations_path_model.dart';

class OnRideScreen extends StatelessWidget {
  const OnRideScreen({super.key, required this.destinationsPathModel});
  final DestinationsPathModel destinationsPathModel;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final stops = destinationsPathModel.response;
    return SoftSheetBody(
      child: GetBuilder<DriverTripController>(
        tag: ControllerTags.driverTripControllerTag,
        builder: (driverTripController) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      locale.tr(AppLocales.onRide),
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
                  AppLocales.youRideWithPassengers,
                  args: ['${driverTripController.appliedUsers.length}'],
                ),
                style: context.text.bodyMedium,
              ),
              const SizedBox(height: 16),
              FadeSlideIn(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: p.surfaceSoft,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: p.line),
                  ),
                  child: RouteStops(
                    stops: [
                      locale.tr(AppLocales.currentLocation),
                      ...stops.map((s) => s.name),
                    ],
                    captions: [
                      locale.tr(AppLocales.from),
                      for (var i = 0; i < stops.length; i++)
                        i == stops.length - 1
                            ? locale.tr(AppLocales.finalStop)
                            : locale.tr(
                                AppLocales.stopNumber,
                                args: ['${i + 1}'],
                              ),
                    ],
                    spacing: 12,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              AnimatedSize(
                duration: Motion.slow,
                curve: Motion.calm,
                child: const AppliedPassengersList(),
              ),
              const SizedBox(height: 8),
              GeneralAppActionsButton(
                onTap: () => driverTripController.finishTrip(),
                title: locale.tr(AppLocales.endTrip),
                icon: Icons.flag_rounded,
                isOutLine: true,
                color: p.coral,
              ),
            ],
          );
        },
      ),
    );
  }
}
