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
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/core/widgets/surface_card.dart';
import 'package:grouport/features/customer_drive/application/control/customer_trip_controller.dart';
import 'package:grouport/features/driver_trip/data/model/applied_user_model.dart';
import 'package:grouport/features/map/data/model/active_trips_model.dart';

class TripDetailsView extends StatelessWidget {
  const TripDetailsView({super.key, required this.tripInfo});
  final SingleTrip tripInfo;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return SoftSheetBody(
      child: GetBuilder<CustomerTripController>(
        init: CustomerTripController(),
        tag: ControllerTags.customerTripControllerTag,
        builder: (customerTripController) {
          final pending =
              customerTripController.isPendingConfirm &&
              customerTripController.pendingTripId == tripInfo.id;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              FadeSlideIn(
                child: CustomerDetailsContainer(
                  userInfo: AppliedUserModel(
                    id: tripInfo.driver.id,
                    phone: tripInfo.driver.phone,
                    name: tripInfo.driver.name,
                    rating: tripInfo.driver.rating,
                  ),
                  caption: locale.tr(AppLocales.communityDriver),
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
                  padding: const EdgeInsets.all(14),
                  child: CarDetailsContainer(
                    car: tripInfo.driver.car,
                    distanceKm: tripInfo.distanceKm,
                    etaMinutes: tripInfo.etaMinutes,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              FadeSlideIn(
                delay: Motion.stagger(2),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (tripInfo.seatsLeft != null)
                      SoftChip(
                        icon: Icons.event_seat_outlined,
                        label: locale.tr(
                          AppLocales.seatsLeft,
                          args: ['${tripInfo.seatsLeft}'],
                        ),
                      ),
                    if (tripInfo.destinationName != null)
                      SoftChip(
                        icon: Icons.flag_outlined,
                        label: tripInfo.destinationName!,
                        color: p.lane,
                        background: p.laneSoft,
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              AnimatedSize(
                duration: Motion.slow,
                curve: Motion.calm,
                child: AnimatedSwitcher(
                  duration: Motion.base,
                  child: pending
                      ? _WaitingForDriver(
                          key: const ValueKey('pending'),
                          name: tripInfo.driver.name,
                          onCancel: customerTripController.cancelPending,
                        )
                      : GeneralAppActionsButton(
                          key: const ValueKey('apply'),
                          loading: customerTripController.loadingData,
                          onTap: () => customerTripController
                              .sendConfirmToDriver(tripId: tripInfo.id),
                          title: locale.tr(AppLocales.requestSeat),
                          icon: Icons.hail_rounded,
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _WaitingForDriver extends StatelessWidget {
  const _WaitingForDriver({
    super.key,
    required this.name,
    required this.onCancel,
  });

  final String name;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: p.laneSoft,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Row(
            children: [
              PulseRings(
                color: p.lane,
                size: 44,
                child: Icon(
                  Icons.hourglass_top_rounded,
                  color: p.lane,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  locale.tr(AppLocales.waitingForDriver, args: [name]),
                  style: context.text.titleSmall,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        GeneralAppActionsButton(
          onTap: onCancel,
          title: locale.tr(AppLocales.cancelRequest),
          isOutLine: true,
          color: p.coral,
          height: 50,
        ),
      ],
    );
  }
}
