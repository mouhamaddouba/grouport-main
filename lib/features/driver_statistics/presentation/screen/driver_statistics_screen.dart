import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:easy_localization/easy_localization.dart' show DateFormat;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/core/widgets/app_loading_indicator.dart';
import 'package:grouport/core/widgets/app_toast.dart';
import 'package:grouport/core/widgets/no_data_widget.dart';
import 'package:grouport/core/widgets/secondary_appbar.dart';
import 'package:grouport/core/widgets/surface_card.dart';
import 'package:grouport/core/widgets/user_avatar.dart';

import '../../application/control/statistics_controller.dart';
import '../../data/model/trip_history_model.dart';

class DriverStatisticsScreen extends StatelessWidget {
  const DriverStatisticsScreen({super.key, this.inDock = false});

  /// True when shown as a tab above the floating dock.
  final bool inDock;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SecondaryAppBar(
        title: locale.tr(AppLocales.statisticsScreenTitle),
        subtitle: locale.tr(AppLocales.statisticsSubtitle),
        backIcon: inDock ? const SizedBox(width: 46, height: 46) : null,
        child: GetBuilder<StatisticsController>(
          init: StatisticsController(),
          tag: ControllerTags.statisticsControllerTag,
          builder: (controller) {
            return RefreshIndicator(
              onRefresh: controller.load,
              color: context.palette.lane,
              child: ListView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                padding: EdgeInsets.fromLTRB(20, 8, 20, inDock ? 120 : 30),
                children: [
                  FadeSlideIn(child: _PointsCard(controller: controller)),
                  const SizedBox(height: 14),
                  FadeSlideIn(
                    delay: Motion.stagger(1),
                    child: _StatsRow(controller: controller),
                  ),
                  const SizedBox(height: 26),
                  FadeSlideIn(
                    delay: Motion.stagger(2),
                    child: Text(
                      locale.tr(AppLocales.drivesHistory),
                      style: context.text.headlineSmall,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (controller.loadingData)
                    const Padding(
                      padding: EdgeInsets.all(40),
                      child: AppLoadingIndicator(),
                    )
                  else if (controller.history.isEmpty)
                    NoDataWidget(message: locale.tr(AppLocales.noRidesYet))
                  else
                    for (var i = 0; i < controller.history.length; i++)
                      FadeSlideIn(
                        delay: Motion.stagger(i + 3),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: TripTicket(item: controller.history[i]),
                        ),
                      ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _PointsCard extends StatelessWidget {
  const _PointsCard({required this.controller});
  final StatisticsController controller;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return GetBuilder<UserController>(
      tag: ControllerTags.userControllerTag,
      builder: (userController) {
        final user = userController.userData;
        final isDriver = user?.isDriver ?? false;
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: [p.lane, p.laneDeep],
            ),
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: p.lane.withValues(alpha: 0.3),
                blurRadius: 30,
                offset: const Offset(0, 14),
                spreadRadius: -12,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.toll_rounded,
                    color: Color(0xFFFFD08A),
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    locale.tr(AppLocales.myPoints),
                    style: context.text.titleSmall?.copyWith(
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              CountUp(
                value: user?.points ?? 0,
                style: context.text.displayMedium?.copyWith(
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 14),
              Pressable(
                onTap: () => showAppToast(
                  locale.tr(AppLocales.pointsRequestSent),
                  kind: ToastKind.reward,
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isDriver
                            ? Icons.account_balance_wallet_outlined
                            : Icons.add_card_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        locale.tr(
                          isDriver
                              ? AppLocales.withdrawPoints
                              : AppLocales.chargePoints,
                        ),
                        style: context.text.labelLarge?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.controller});
  final StatisticsController controller;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final user = Get.find<UserController>(tag: ControllerTags.userControllerTag)
        .userData;
    Widget stat(IconData icon, Color c, Color bg, Widget value, String label) =>
        Expanded(
          child: SurfaceCard(
            padding: const EdgeInsets.all(14),
            radius: 22,
            lift: 0.5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(icon, size: 17, color: c),
                ),
                const SizedBox(height: 10),
                value,
                Text(label, style: context.text.bodySmall, maxLines: 1),
              ],
            ),
          ),
        );
    return Row(
      children: [
        stat(
          Icons.route_rounded,
          p.lane,
          p.laneSoft,
          CountUp(
            value: user?.ridesCount ?? controller.history.length,
            style: context.text.headlineSmall,
          ),
          locale.tr(AppLocales.ridesLabel),
        ),
        const SizedBox(width: 10),
        stat(
          Icons.star_rounded,
          p.amber,
          p.amberSoft,
          Text(
            (user?.rating ?? 5).toStringAsFixed(1),
            style: context.text.headlineSmall,
          ),
          locale.tr(AppLocales.rating),
        ),
        const SizedBox(width: 10),
        stat(
          Icons.groups_rounded,
          p.sage,
          p.sageSoft,
          CountUp(
            value: controller.totalPassengers,
            style: context.text.headlineSmall,
          ),
          locale.tr(AppLocales.passengers),
        ),
      ],
    );
  }
}

/// A past ride drawn as a ticket with a perforated edge.
class TripTicket extends StatelessWidget {
  const TripTicket({super.key, required this.item});
  final TripHistoryItem item;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final lang = context.locale.languageCode;
    final date = DateFormat('d MMM · HH:mm', lang).format(item.date);
    return ClipPath(
      clipper: _TicketClipper(),
      child: Container(
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${locale.tr(AppLocales.tripId)} #${item.id}',
                          style: context.text.labelSmall,
                        ),
                        const SizedBox(height: 2),
                        Text(date, style: context.text.titleSmall),
                      ],
                    ),
                  ),
                  if (item.points > 0)
                    SoftChip(
                      icon: Icons.toll_rounded,
                      label: '+${item.points}',
                      color: p.amber,
                      background: p.amberSoft,
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          locale.tr(AppLocales.from),
                          style: context.text.labelSmall,
                        ),
                        Text(
                          item.from,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.titleMedium,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      size: 18,
                      color: p.inkMuted,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          locale.tr(AppLocales.to),
                          style: context.text.labelSmall,
                        ),
                        Text(
                          item.to,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.titleMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: LayoutBuilder(
                builder: (context, box) {
                  final n = (box.maxWidth / 10).floor();
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      n,
                      (_) => Container(width: 5, height: 1.6, color: p.line),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
              child: Row(
                children: [
                  SizedBox(
                    height: 30,
                    width: 30.0 + (item.passengers.length.clamp(1, 4) - 1) * 20,
                    child: Stack(
                      children: [
                        for (
                          var i = 0;
                          i < item.passengers.length.clamp(0, 4);
                          i++
                        )
                          PositionedDirectional(
                            start: i * 20.0,
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: p.surface, width: 2),
                              ),
                              child: UserAvatar(
                                name: item.passengers[i],
                                size: 26,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item.passengers.join('، '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodySmall,
                    ),
                  ),
                  if (item.distanceKm != null)
                    Text(
                      locale.tr(
                        AppLocales.kmShort,
                        args: [item.distanceKm!.toStringAsFixed(1)],
                      ),
                      style: context.text.labelMedium,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TicketClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const r = 9.0;
    const y = 98.0;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(24)),
      );
    final notches = Path()
      ..addOval(Rect.fromCircle(center: const Offset(0, y), radius: r))
      ..addOval(Rect.fromCircle(center: Offset(size.width, y), radius: r));
    return Path.combine(PathOperation.difference, path, notches);
  }

  @override
  bool shouldReclip(_TicketClipper oldClipper) => false;
}
