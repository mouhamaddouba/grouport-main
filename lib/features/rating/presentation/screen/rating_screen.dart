import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/core/widgets/general_back_button.dart';
import 'package:grouport/core/widgets/secondary_appbar.dart';
import 'package:grouport/core/widgets/user_avatar.dart';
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
  void dispose() {
    detailsController.dispose();
    super.dispose();
  }

  static const _moods = [
    AppLocales.ratingMood1,
    AppLocales.ratingMood2,
    AppLocales.ratingMood3,
    AppLocales.ratingMood4,
    AppLocales.ratingMood5,
  ];

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      body: SecondaryAppBar(
        title: locale.tr(AppLocales.rating),
        centerTitle: true,
        backIcon: GeneralBackButton(icon: Icons.close_rounded, onTap: Get.back),
        child: GetBuilder<RatingController>(
          init: RatingController(),
          tag: ControllerTags.ratingControllerTag,
          builder: (ratingController) {
            return ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(22, 8, 22, 30),
              children: [
                FadeSlideIn(
                  scaleFrom: 0.85,
                  child: Center(
                    child: PulseRings(
                      color: p.amber,
                      size: 150,
                      child: UserAvatar(
                        name: widget.driverDetails.name,
                        size: 88,
                        ring: true,
                      ),
                    ),
                  ),
                ),
                FadeSlideIn(
                  delay: Motion.stagger(1),
                  child: Column(
                    children: [
                      Text(
                        widget.driverDetails.name,
                        textAlign: TextAlign.center,
                        style: context.text.headlineMedium,
                      ),
                      if (widget.driverDetails.car != null)
                        Text(
                          '${widget.driverDetails.car!.model} · ${widget.driverDetails.car!.number}',
                          textAlign: TextAlign.center,
                          style: context.text.bodyMedium,
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                FadeSlideIn(
                  delay: Motion.stagger(2),
                  child: Text(
                    locale.tr(AppLocales.tripRatingTitle),
                    textAlign: TextAlign.center,
                    style: context.text.headlineSmall,
                  ),
                ),
                const SizedBox(height: 6),
                FadeSlideIn(
                  delay: Motion.stagger(3),
                  child: Text(
                    locale.tr(AppLocales.tripRatingSubtitle),
                    textAlign: TextAlign.center,
                    style: context.text.bodyMedium,
                  ),
                ),
                const SizedBox(height: 18),
                FadeSlideIn(
                  delay: Motion.stagger(4),
                  child: AppRatingBar(
                    value: ratingController.ratingValue,
                    onChanged: (rating) =>
                        ratingController.changeRating(rating),
                  ),
                ),
                const SizedBox(height: 10),
                AnimatedSwitcher(
                  duration: Motion.base,
                  child: Text(
                    locale.tr(_moods[ratingController.ratingValue - 1]),
                    key: ValueKey(ratingController.ratingValue),
                    textAlign: TextAlign.center,
                    style: context.text.titleSmall?.copyWith(color: p.amber),
                  ),
                ),
                const SizedBox(height: 20),
                FadeSlideIn(
                  delay: Motion.stagger(5),
                  child: TextField(
                    controller: detailsController,
                    decoration: InputDecoration(
                      hintText: locale.tr(AppLocales.ratingHint),
                    ),
                    minLines: 3,
                    maxLines: 5,
                  ),
                ),
                const SizedBox(height: 22),
                FadeSlideIn(
                  delay: Motion.stagger(6),
                  child: Text(
                    locale.tr(AppLocales.ratingPointsHint),
                    textAlign: TextAlign.center,
                    style: context.text.titleSmall,
                  ),
                ),
                const SizedBox(height: 14),
                FadeSlideIn(
                  delay: Motion.stagger(7),
                  child: ExtraPointsBar(
                    selected: ratingController.extraPoints,
                    onChanged: ratingController.changeExtraPoints,
                  ),
                ),
                const SizedBox(height: 28),
                GeneralAppActionsButton(
                  loading: ratingController.loadingData,
                  color: ratingController.sent ? p.sage : null,
                  icon: ratingController.sent ? Icons.check_rounded : null,
                  onTap: () => ratingController.rateUser(
                    driverId: widget.driverDetails.id,
                  ),
                  title: locale.tr(
                    ratingController.sent
                        ? AppLocales.thanksForRating
                        : AppLocales.submitReview,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
