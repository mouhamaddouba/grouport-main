import 'dart:math' as math;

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
import 'package:grouport/features/customer_drive/application/control/customer_trip_controller.dart';
import 'package:grouport/features/destinations/data/model/destinations_model.dart';
import 'package:grouport/features/map/application/control/map_controller.dart';

class ChooseDestinationView extends StatelessWidget {
  const ChooseDestinationView({super.key, required this.destination});
  final SingleDestination destination;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    double? km;
    if (Get.isRegistered<MapController>(tag: ControllerTags.mapControllerTag)) {
      final MapController map = Get.find(tag: ControllerTags.mapControllerTag);
      final u = map.userPosition;
      if (u != null) {
        final dx = (double.parse(destination.longitude) - u.longitude) * 92.6;
        final dy = (double.parse(destination.latitude) - u.latitude) * 111.0;
        km = math.sqrt(dx * dx + dy * dy) * 1.25;
      }
    }
    return SoftSheetBody(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          FadeSlideIn(
            child: Text(
              locale.tr(AppLocales.planRide),
              style: context.text.headlineMedium,
            ),
          ),
          const SizedBox(height: 16),
          FadeSlideIn(
            delay: Motion.stagger(1),
            child: SurfaceCard(
              lift: 0,
              border: true,
              color: p.surfaceSoft,
              radius: 24,
              child: RouteStops(
                stops: [
                  locale.tr(AppLocales.myCurrentLocation),
                  destination.name,
                ],
                captions: [
                  locale.tr(AppLocales.pickup),
                  locale.tr(AppLocales.to),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          FadeSlideIn(
            delay: Motion.stagger(2),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (km != null)
                  SoftChip(
                    icon: Icons.straighten_rounded,
                    label: locale.tr(
                      AppLocales.kmShort,
                      args: [km.toStringAsFixed(1)],
                    ),
                  ),
                if (km != null)
                  SoftChip(
                    icon: Icons.schedule_rounded,
                    label: locale.tr(
                      AppLocales.minutesShort,
                      args: ['${math.max(4, (km * 2.6).round())}'],
                    ),
                  ),
                SoftChip(
                  icon: Icons.groups_2_outlined,
                  label: locale.tr(AppLocales.sharedRide),
                  color: p.sage,
                  background: p.sageSoft,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          GetBuilder<CustomerTripController>(
            init: CustomerTripController(),
            tag: ControllerTags.customerTripControllerTag,
            builder: (customerTripController) {
              return FadeSlideIn(
                delay: Motion.stagger(3),
                child: GeneralAppActionsButton(
                  loading: customerTripController.loadingData,
                  onTap: () => customerTripController.setTripDestination(
                    destinationId: destination.id,
                  ),
                  title: locale.tr(AppLocales.findDrivers),
                  icon: Icons.search_rounded,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
