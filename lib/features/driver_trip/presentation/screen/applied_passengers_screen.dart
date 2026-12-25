import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/widgets/app_loading_indicator.dart';
import 'package:grouport/core/widgets/bottom_sheet_handle.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/features/driver_trip/application/control/driver_trip_controller.dart';
import 'package:grouport/features/driver_trip/presentation/widget/applied_passengers_list.dart';

class AppliedPassengersScreen extends StatelessWidget {
  const AppliedPassengersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DriverTripController>(
      tag: ControllerTags.driverTripControllerTag,
      builder: (driverTripController) {
        return SizedBox(
          height: 370.h,
          child: Material(
            color: Colors.transparent,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              child: SafeArea(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Center(child: BottomSheetHandle()),
                      Text(
                        locale.tr(AppLocales.passengersList),
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const Divider(thickness: 2),
                      const AppliedPassengersList(),
                      const Spacer(),
                      GetBuilder<DriverTripController>(
                        tag: ControllerTags.driverTripControllerTag,
                        builder: (driverTripController) {
                          if (driverTripController.loadingData) {
                            return const AppLoadingIndicator();
                          }

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: GeneralAppActionsButton(
                              onTap: () {
                                driverTripController.startTrip();
                              },
                              title: AppLocales.go,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
