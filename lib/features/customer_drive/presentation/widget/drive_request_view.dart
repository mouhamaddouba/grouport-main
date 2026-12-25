import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/bottom_sheet_handle.dart';
import 'package:grouport/core/widgets/car_details_container.dart';
import 'package:grouport/core/widgets/customer_details_container.dart';
import 'package:grouport/core/widgets/dialog/show_acceptable_dialog.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/core/widgets/lane.dart';
import 'package:grouport/core/widgets/surface_card.dart';
import 'package:grouport/features/driver_trip/data/model/applied_user_model.dart';

import '../../application/control/customer_trip_controller.dart';

/// Shown once the driver confirms the seat: the ride is on its way.
class DriveRequestView extends StatelessWidget {
  const DriveRequestView({
    super.key,
    required this.tripId,
    required this.driverDetails,
  });
  final int tripId;
  final AppliedUserModel driverDetails;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return SoftSheetBody(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          FadeSlideIn(
            child: Row(
              children: [
                SoftBadge(
                  text: locale.tr(AppLocales.rideConfirmed),
                  color: p.sage,
                ),
                const Spacer(),
                Icon(Icons.verified_rounded, color: p.sage, size: 22),
              ],
            ),
          ),
          const SizedBox(height: 14),
          FadeSlideIn(
            delay: Motion.stagger(1),
            child: Text(
              locale.tr(
                AppLocales.driverOnTheWay,
                args: [driverDetails.name.split(' ').first],
              ),
              style: context.text.headlineMedium,
            ),
          ),
          const SizedBox(height: 14),
          FadeSlideIn(
            delay: Motion.stagger(2),
            child: LaneDashes(color: p.sage, height: 18),
          ),
          const SizedBox(height: 14),
          FadeSlideIn(
            delay: Motion.stagger(3),
            child: SurfaceCard(
              lift: 0,
              border: true,
              color: p.surfaceSoft,
              radius: 24,
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  CustomerDetailsContainer(userInfo: driverDetails),
                  const SizedBox(height: 12),
                  Divider(color: p.line),
                  const SizedBox(height: 12),
                  CarDetailsContainer(car: driverDetails.car),
                ],
              ),
            ),
          ),
          if (driverDetails.destination != null) ...[
            const SizedBox(height: 12),
            FadeSlideIn(
              delay: Motion.stagger(4),
              child: SoftChip(
                icon: Icons.flag_outlined,
                label: driverDetails.destination!.name,
                color: p.lane,
                background: p.laneSoft,
              ),
            ),
          ],
          const SizedBox(height: 18),
          GetBuilder<CustomerTripController>(
            init: CustomerTripController(),
            tag: ControllerTags.customerTripControllerTag,
            builder: (customerTripController) {
              return GeneralAppActionsButton(
                loading: customerTripController.loadingData,
                onTap: () => customerTripController.dropFromTrip(
                  tripId: tripId,
                  driverDetails: driverDetails,
                ),
                title: locale.tr(AppLocales.dropDrive),
                icon: Icons.flag_rounded,
              );
            },
          ),
        ],
      ),
    );
  }
}
