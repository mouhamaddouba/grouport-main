import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/widgets/app_loading_indicator.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/core/widgets/secondary_appbar.dart';
import 'package:grouport/features/driver_trip/data/model/applied_user_model.dart';
import 'package:grouport/features/rating/presentation/application/control/rating_controller.dart';

import '../widget/extra_points_bar.dart';
import '../widget/rating_bar.dart';

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key, required this.driverDetails});
  final AppliedUserModel driverDetails;

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  final TextEditingController detailsController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SecondaryAppBar(
        title: locale.tr(AppLocales.rating),
        centerTitle: true,
        child: Container(
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            shadows: const [
              BoxShadow(
                color: Color(0x19000000),
                blurRadius: 20,
                offset: Offset(0, -5),
                spreadRadius: 0,
              )
            ],
          ),
          child: SingleChildScrollView(
              child: GetBuilder<RatingController>(
            init: RatingController(),
            tag: ControllerTags.driverTripControllerTag,
            builder: (ratingController) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: 95,
                      height: 95,
                      decoration: ShapeDecoration(
                        image: const DecorationImage(
                          image:
                              NetworkImage("https://via.placeholder.com/95x95"),
                          fit: BoxFit.fill,
                        ),
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(
                            width: 1,
                            strokeAlign: BorderSide.strokeAlignCenter,
                            color: Color(0xFF4252FF),
                          ),
                          borderRadius: BorderRadius.circular(47.50),
                        ),
                        shadows: const [
                          BoxShadow(
                            color: Color(0x19000000),
                            blurRadius: 10,
                            offset: Offset(0, 5),
                            spreadRadius: 0,
                          )
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          widget.driverDetails.name,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFF242E42),
                            fontSize: 22,
                            fontFamily: 'IBM Plex Sans',
                            fontWeight: FontWeight.w400,
                            height: 1.27,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.driverDetails.name,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFF8A8A8F),
                            fontSize: 15,
                            fontFamily: 'SF UI Text',
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        child: Text(
                          locale.tr(AppLocales.tripRatingTitle),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFF242E42),
                            fontSize: 24,
                            fontWeight: FontWeight.w500,
                            height: 1.33,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: 279,
                        child: Text(
                          locale.tr(AppLocales.tripRatingSubtitle),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFF8A8A8F),
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            height: 1.50,
                          ),
                        ),
                      ),
                    ],
                  ),
                  AppRatingBar(
                    onChanged: (rating) =>
                        ratingController.changeRating(rating),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 20),
                    child: TextField(
                      controller: detailsController,
                      decoration: InputDecoration(
                        hintText: locale.tr(AppLocales.ratingHint),
                      ),
                      minLines: 3,
                      maxLines: 5,
                    ),
                  ),
                  SizedBox(
                    width: 279,
                    child: Text(
                      locale.tr(AppLocales.ratingPointsHint),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF8A8A8F),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        height: 1.50,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: ExtraPointsBar(),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 20),
                    child: ratingController.loadingData
                        ? const AppLoadingIndicator()
                        : GeneralAppActionsButton(
                            onTap: () => ratingController.rateUser(
                              driverId: widget.driverDetails.id,
                            ),
                            title: locale.tr(AppLocales.submitReview),
                          ),
                  ),
                ],
              );
            },
          )),
        ),
      ),
    );
  }
}
