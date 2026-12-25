import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_assets.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/widgets/app_loading_indicator.dart';
import 'package:grouport/core/widgets/bottom_sheet_handle.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/features/customer_drive/application/control/customer_trip_controller.dart';
import 'package:grouport/features/destinations/data/model/destinations_model.dart';

class ChooseDestinationView extends StatelessWidget {
  const ChooseDestinationView({super.key, required this.destination});
  final SingleDestination destination;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 260.h,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, -10),
            ),
          ]),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          children: [
            const BottomSheetHandle(),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset(
                    CoreIconAssets.name,
                  ),
                ),
                Text(
                  locale.tr(AppLocales.myCurrentLocation),
                  style: const TextStyle(
                    color: Color(0xFF242E42),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    height: 1.50,
                  ),
                )
              ],
            ),
            const Divider(),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset(
                    CoreIconAssets.currentLocationIC,
                  ),
                ),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: destination.name,
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: GetBuilder<CustomerTripController>(
                  init: CustomerTripController(),
                  tag: ControllerTags.customerTripControllerTag,
                  builder: (customerTripController) {
                    if (customerTripController.loadingData) {
                      return const AppLoadingIndicator();
                    }

                    return GeneralAppActionsButton(
                      onTap: () => customerTripController.setTripDestination(
                        destinationId: destination.id,
                      ),
                      title: locale.tr(AppLocales.next),
                    );
                  },
                )),
          ],
        ),
      ),
    );
  }
}
