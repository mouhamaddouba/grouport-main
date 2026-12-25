import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/customer_details_container.dart';
import 'package:grouport/features/driver_trip/application/control/driver_trip_controller.dart';

class AppliedPassengersList extends StatelessWidget {
  const AppliedPassengersList({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return GetBuilder<DriverTripController>(
      tag: ControllerTags.driverTripControllerTag,
      builder: (driverTripController) {
        final users = driverTripController.appliedUsers;
        if (users.isEmpty) {
          return Container(
            key: const ValueKey('empty'),
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
            decoration: BoxDecoration(
              color: p.surfaceSoft,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: p.line),
            ),
            child: Row(
              children: [
                PulseRings(
                  color: p.lane,
                  size: 64,
                  child: Icon(Icons.radar_rounded, color: p.lane, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        locale.tr(AppLocales.waitingPassengers),
                        style: context.text.titleSmall,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        locale.tr(AppLocales.waitingPassengersHint),
                        style: context.text.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            for (var i = 0; i < users.length; i++)
              FadeSlideIn(
                key: ValueKey(users[i].phone),
                delay: Motion.stagger(i),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: p.surfaceSoft,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: p.line),
                  ),
                  child: CustomerDetailsContainer(
                    userInfo: users[i],
                    caption: users[i].destination == null
                        ? null
                        : locale.tr(
                            AppLocales.dropsAt,
                            args: [users[i].destination!.name],
                          ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
