import 'dart:math' as math;

import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/app_loading_indicator.dart';
import 'package:grouport/core/widgets/customer_details_container.dart';
import 'package:grouport/core/widgets/user_avatar.dart';
import 'package:grouport/features/destinations/data/model/destinations_model.dart';
import 'package:grouport/features/map/data/model/active_trips_model.dart';

import '../../application/control/map_controller.dart';

/// The card resting over the bottom of the map. Its content follows the
/// map mode and swaps with a soft cross-fade.
class MapBottomPanel extends StatelessWidget {
  const MapBottomPanel({super.key, required this.controller});

  final MapController controller;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    late final Widget content;
    late final String key;
    if (controller.mode == MapMode.ride) {
      return const SizedBox.shrink();
    } else if (controller.loadingData) {
      key = 'loading';
      content = const SizedBox(height: 120, child: AppLoadingIndicator());
    } else if (controller.loadFailed) {
      key = 'failed';
      content = _FailedContent(onRetry: controller.loadDestinations);
    } else if (controller.mode == MapMode.drivers) {
      key = 'drivers';
      content = _DriversContent(controller: controller);
    } else {
      key = 'destinations';
      content = _DestinationsContent(controller: controller);
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      child: Container(
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(32),
          boxShadow: softShadow(p, lift: 1.2),
        ),
        clipBehavior: Clip.antiAlias,
        child: AnimatedSize(
          duration: Motion.slow,
          curve: Motion.calm,
          alignment: Alignment.bottomCenter,
          child: AnimatedSwitcher(
            duration: Motion.base,
            switchInCurve: Motion.calm,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, a) => FadeTransition(
              opacity: a,
              child: SlideTransition(
                position: Tween(
                  begin: const Offset(0, 0.06),
                  end: Offset.zero,
                ).animate(a),
                child: child,
              ),
            ),
            child: KeyedSubtree(key: ValueKey(key), child: content),
          ),
        ),
      ),
    );
  }
}

class _DestinationsContent extends StatelessWidget {
  const _DestinationsContent({required this.controller});

  final MapController controller;

  double? _km(SingleDestination d) {
    final u = controller.userPosition;
    if (u == null) return null;
    final lat = double.parse(d.latitude), lng = double.parse(d.longitude);
    final dx = (lng - u.longitude) * 92.6;
    final dy = (lat - u.latitude) * 111.0;
    return math.sqrt(dx * dx + dy * dy);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final driver = controller.isDriver;
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 20, 0, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              locale.tr(
                driver ? AppLocales.driverWhereTo : AppLocales.destinationHint,
              ),
              style: context.text.headlineSmall,
            ),
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              locale.tr(
                driver
                    ? AppLocales.driverWhereToHint
                    : AppLocales.popularLocations,
              ),
              style: context.text.bodyMedium,
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 76,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              physics: const BouncingScrollPhysics(),
              itemCount: controller.destinations.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (context, i) {
                final d = controller.destinations[i];
                final km = _km(d);
                return FadeSlideIn(
                  delay: Motion.stagger(i),
                  offset: const Offset(18, 0),
                  child: Pressable(
                    onTap: () => controller.openDestination(d),
                    child: Container(
                      width: 148,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: p.surfaceSoft,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: p.line),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: [
                                p.laneSoft,
                                p.amberSoft,
                                p.sageSoft,
                              ][i % 3],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              [
                                Icons.place_rounded,
                                Icons.storefront_rounded,
                                Icons.park_rounded,
                              ][i % 3],
                              size: 19,
                              color: [p.lane, p.amber, p.sage][i % 3],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  d.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.text.titleSmall,
                                ),
                                if (km != null)
                                  Text(
                                    locale.tr(
                                      AppLocales.kmShort,
                                      args: [km.toStringAsFixed(1)],
                                    ),
                                    style: context.text.bodySmall,
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _DriversContent extends StatelessWidget {
  const _DriversContent({required this.controller});

  final MapController controller;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final trips = controller.activeTrips;
    final to = controller.chosenDestination?.name ?? '';
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 18, 0, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 10, 0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        locale.tr(
                          AppLocales.driversHeading,
                          args: ['${trips.length}'],
                        ),
                        style: context.text.headlineSmall,
                      ),
                      Text(
                        locale.tr(AppLocales.towards, args: [to]),
                        style: context.text.bodyMedium,
                      ),
                    ],
                  ),
                ),
                TextButton.icon(
                  onPressed: controller.loadDestinations,
                  icon: Icon(Icons.swap_horiz_rounded, color: p.lane, size: 18),
                  label: Text(
                    locale.tr(AppLocales.change),
                    style: context.text.labelLarge?.copyWith(color: p.lane),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 92,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              physics: const BouncingScrollPhysics(),
              itemCount: trips.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (context, i) => FadeSlideIn(
                delay: Motion.stagger(i),
                offset: const Offset(18, 0),
                child: _DriverMiniCard(
                  trip: trips[i],
                  onTap: () => controller.openTrip(trips[i]),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DriverMiniCard extends StatelessWidget {
  const _DriverMiniCard({required this.trip, required this.onTap});

  final SingleTrip trip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Pressable(
      onTap: onTap,
      child: Container(
        width: 210,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: p.surfaceSoft,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: p.line),
        ),
        child: Row(
          children: [
            UserAvatar(name: trip.driver.name, size: 44),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    trip.driver.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.titleSmall,
                  ),
                  Text(
                    trip.driver.car?.model ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      if (trip.driver.rating != null)
                        RatingPill(rating: trip.driver.rating!),
                      const SizedBox(width: 6),
                      if (trip.etaMinutes != null)
                        Text(
                          locale.tr(
                            AppLocales.minutesShort,
                            args: ['${trip.etaMinutes}'],
                          ),
                          style: context.text.labelSmall?.copyWith(
                            color: p.sage,
                          ),
                        ),
                    ],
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

class _FailedContent extends StatelessWidget {
  const _FailedContent({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Icon(Icons.cloud_off_rounded, color: p.inkMuted),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              locale.tr(AppLocales.connectionErrorMessage),
              style: context.text.bodyMedium,
            ),
          ),
          TextButton(
            onPressed: onRetry,
            child: Text(
              locale.tr(AppLocales.retry),
              style: context.text.labelLarge?.copyWith(color: p.lane),
            ),
          ),
        ],
      ),
    );
  }
}
