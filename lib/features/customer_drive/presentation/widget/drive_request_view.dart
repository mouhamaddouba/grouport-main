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
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/features/driver_trip/data/model/applied_user_model.dart';

import '../../application/control/customer_trip_controller.dart';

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
    return Container(
      width: 375.w,
      height: 180.h,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
        color: Colors.white,
      ),
      child: Column(
        children: [
          const BottomSheetHandle(),
          SizedBox(
            width: 340.w,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CarDetailsContainer(),
                const SizedBox(height: 13),
                GetBuilder<CustomerTripController>(
                  init: CustomerTripController(),
                  tag: ControllerTags.customerTripControllerTag,
                  builder: (customerTripController) {
                    if (customerTripController.loadingData) {
                      return const AppLoadingIndicator();
                    }

                    return GeneralAppActionsButton(
                      onTap: () => customerTripController.dropFromTrip(
                        tripId: tripId,
                        driverDetails: driverDetails,
                      ),
                      title: locale.tr(AppLocales.dropDrive),
                      color: ColorsManager.primaryBlue,
                      titleColor: ColorsManager.blue50,
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
