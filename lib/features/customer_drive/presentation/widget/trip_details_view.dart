import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/constants/const_colors.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/widgets/app_loading_indicator.dart';
import 'package:grouport/core/widgets/bottom_sheet_handle.dart';
import 'package:grouport/core/widgets/car_details_container.dart';
import 'package:grouport/core/widgets/customer_details_container.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/features/customer_drive/application/control/customer_trip_controller.dart';
import 'package:grouport/features/driver_trip/data/model/applied_user_model.dart';
import 'package:grouport/features/map/application/control/map_controller.dart';
import 'package:grouport/features/map/data/model/active_trips_model.dart';

class TripDetailsView extends StatelessWidget {
  const TripDetailsView({super.key, required this.tripInfo});
  final SingleTrip tripInfo;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 280.h,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
        color: Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          children: [
            const BottomSheetHandle(),
            const CarDetailsContainer(),
            CustomerDetailsContainer(
              userInfo: AppliedUserModel(
                phone: tripInfo.driver.phone,
                name: tripInfo.driver.name,
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: GetBuilder<CustomerTripController>(
                init: CustomerTripController(),
                tag: ControllerTags.customerTripControllerTag,
                builder: (customerTripController) {
                  if (customerTripController.isPendingConfirm) {
                    return GeneralAppActionsButton(
                      onTap: () {
                        final MapController mapController =
                            Get.find(tag: ControllerTags.mapControllerTag);
                        mapController.loadDestinations();
                      },
                      title: locale.tr(AppLocales.drop),
                      color: ColorsManager.blue50,
                      titleColor: ColorsManager.primaryBlue,
                    );
                  }
                  if (customerTripController.loadingData) {
                    return const AppLoadingIndicator();
                  }

                  return GeneralAppActionsButton(
                    onTap: () => customerTripController.sendConfirmToDriver(
                      tripId: tripInfo.id,
                    ),
                    title: locale.tr(AppLocales.apply),
                    color: ColorsManager.primaryBlue,
                    titleColor: ColorsManager.blue50,
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
