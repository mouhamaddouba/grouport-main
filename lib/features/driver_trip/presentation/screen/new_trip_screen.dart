import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/bottom_sheet_handle.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/core/widgets/lane.dart';
import 'package:grouport/core/widgets/surface_card.dart';
import 'package:grouport/features/destinations/data/model/destinations_model.dart';
import 'package:grouport/features/driver_trip/application/control/driver_trip_controller.dart';

import '../widget/passengers_count_selector.dart';

class NewTripScreen extends StatelessWidget {
  const NewTripScreen({super.key, required this.destination});
  final SingleDestination destination;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return SoftSheetBody(
      child: GetBuilder<DriverTripController>(
        init: DriverTripController(),
        autoRemove: false,
        tag: ControllerTags.driverTripControllerTag,
        builder: (driverTripController) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              FadeSlideIn(
                child: Text(
                  locale.tr(AppLocales.newTrip),
                  style: context.text.headlineMedium,
                ),
              ),
              const SizedBox(height: 4),
              FadeSlideIn(
                delay: Motion.stagger(1),
                child: Text(
                  locale.tr(AppLocales.newTripHint),
                  style: context.text.bodyMedium,
                ),
              ),
              const SizedBox(height: 16),
              FadeSlideIn(
                delay: Motion.stagger(2),
                child: SurfaceCard(
                  lift: 0,
                  border: true,
                  color: p.surfaceSoft,
                  radius: 24,
                  child: RouteStops(
                    stops: [
                      locale.tr(AppLocales.currentLocation),
                      destination.name,
                    ],
                    captions: [
                      locale.tr(AppLocales.from),
                      locale.tr(AppLocales.to),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              FadeSlideIn(
                delay: Motion.stagger(3),
                child: Text(
                  locale.tr(AppLocales.passengersCount),
                  style: context.text.labelMedium,
                ),
              ),
              const SizedBox(height: 10),
              FadeSlideIn(
                delay: Motion.stagger(4),
                child: PassengerCountSelector(
                  currentIndex: driverTripController.seats - 1,
                  onChange: (index) =>
                      driverTripController.changeSeats(index + 1),
                ),
              ),
              const SizedBox(height: 8),
              FadeSlideIn(
                delay: Motion.stagger(5),
                child: Text(
                  locale.tr(
                    AppLocales.passengersMaxCount,
                    args: ['${driverTripController.seats}'],
                  ),
                  style: context.text.bodySmall,
                ),
              ),
              const SizedBox(height: 20),
              GeneralAppActionsButton(
                loading: driverTripController.loadingData,
                onTap: () {
                  driverTripController.createTrip(
                    destinationId: destination.id,
                  );
                },
                title: locale.tr(AppLocales.publishTrip),
                icon: Icons.route_rounded,
              ),
            ],
          );
        },
      ),
    );
  }
}
