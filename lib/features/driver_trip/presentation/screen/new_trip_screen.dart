import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_colors.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/widgets/app_loading_indicator.dart';
import 'package:grouport/core/widgets/bottom_sheet_handle.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/features/destinations/data/model/destinations_model.dart';
import 'package:grouport/features/driver_trip/application/control/driver_trip_controller.dart';

import '../widget/passengers_count_selector.dart';

class NewTripScreen extends StatelessWidget {
  const NewTripScreen({super.key, required this.destination});
  final SingleDestination destination;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(child: BottomSheetHandle()),
                Text(
                  AppLocales.newTrip,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: destination.name,
                      enabled: false,
                      suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
                    ),
                  ),
                ),
                Text(
                  locale.tr(AppLocales.from),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: ColorsManager.lighterGrey,
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(12.0),
                          child: Text(
                            "Current location",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                Text(
                  locale.tr(AppLocales.passengersCount),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                PassengerCountSelector(currentIndex: 2, onChange: (index) {}),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: GetBuilder<DriverTripController>(
                    init: DriverTripController(),
                    autoRemove: false,
                    tag: ControllerTags.driverTripControllerTag,
                    builder: (driverTripController) {
                      if (driverTripController.loadingData) {
                        return const AppLoadingIndicator();
                      }

                      return GeneralAppActionsButton(
                        onTap: () {
                          driverTripController.createTrip(
                            destinationId: destination.id,
                          );
                        },
                        title: AppLocales.continueButton,
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
