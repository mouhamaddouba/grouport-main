import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/core/widgets/lane.dart';
import 'package:grouport/core/widgets/user_avatar.dart';
import 'package:grouport/features/driver_trip/data/model/applied_user_model.dart';

import 'soft_dialog.dart';

/// Asks the driver to take a passenger who wants to join the trip.
Future<dynamic> showAcceptAbleDialog({
  required AppliedUserModel user,
  required VoidCallback agreeFunction,
  VoidCallback? declineFunction,
}) {
  return showSoftDialog(
    _IncomingPassenger(
      user: user,
      onAccept: () {
        Get.back();
        agreeFunction();
      },
      onDecline: () {
        Get.back();
        declineFunction?.call();
      },
    ),
    barrierDismissible: false,
  );
}

class _IncomingPassenger extends StatelessWidget {
  const _IncomingPassenger({
    required this.user,
    required this.onAccept,
    required this.onDecline,
  });

  final AppliedUserModel user;
  final VoidCallback onAccept;
  final VoidCallback onDecline;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      constraints: const BoxConstraints(maxWidth: 400),
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(32),
        boxShadow: softShadow(p, lift: 1.4),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SoftBadge(text: locale.tr(AppLocales.newRequest)),
          const SizedBox(height: 18),
          PulseRings(
            color: p.lane,
            size: 118,
            child: UserAvatar(name: user.name, size: 64),
          ),
          const SizedBox(height: 8),
          Text(user.name, style: context.text.headlineMedium),
          const SizedBox(height: 4),
          Text(
            locale.tr(AppLocales.wantsToJoin),
            style: context.text.bodyMedium,
            textAlign: TextAlign.center,
          ),
          if (user.destination != null) ...[
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: p.surfaceSoft,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: p.line),
              ),
              child: RouteStops(
                stops: [
                  locale.tr(AppLocales.myCurrentLocation),
                  user.destination!.name,
                ],
                captions: [
                  locale.tr(AppLocales.pickup),
                  locale.tr(AppLocales.dropOff),
                ],
                spacing: 12,
              ),
            ),
          ],
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: GeneralAppActionsButton(
                  title: locale.tr(AppLocales.decline),
                  onTap: onDecline,
                  isOutLine: true,
                  color: p.inkSoft,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: GeneralAppActionsButton(
                  title: locale.tr(AppLocales.accept),
                  icon: Icons.check_rounded,
                  onTap: onAccept,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SoftBadge extends StatelessWidget {
  const SoftBadge({super.key, required this.text, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final c = color ?? p.lane;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Breathing(
            min: 0.6,
            child: Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(color: c, shape: BoxShape.circle),
            ),
          ),
          const SizedBox(width: 7),
          Text(text, style: context.text.labelMedium?.copyWith(color: c)),
        ],
      ),
    );
  }
}
