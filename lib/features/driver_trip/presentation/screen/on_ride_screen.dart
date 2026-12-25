import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/constants/const_colors.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/widgets/bottom_sheet_handle.dart';
import 'package:grouport/features/driver_trip/presentation/widget/applied_passengers_list.dart';

import '../../data/model/destinations_path_model.dart';

class OnRideScreen extends StatelessWidget {
  const OnRideScreen({super.key, required this.destinationsPathModel});
  final DestinationsPathModel destinationsPathModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400.h,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const BottomSheetHandle(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    locale.tr(AppLocales.onRide),
                    style: const TextStyle(
                      color: Color(0xFF141924),
                      fontSize: 22,
                      fontWeight: FontWeight.w400,
                      height: 1.27,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    locale.tr(AppLocales.youRideWithPassengers),
                    style: const TextStyle(
                      color: Color(0xFF505868),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      height: 1.43,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 26),
              SizedBox(
                height: 50,
                child: ListView.builder(
                  itemCount: destinationsPathModel.response.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: ColorsManager.blue50,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                            child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child:
                              Text(destinationsPathModel.response[index].name),
                        )),
                      ),
                    );
                  },
                ),
              ),
              const AppliedPassengersList(),
            ],
          ),
        ],
      ),
    );
  }
}
