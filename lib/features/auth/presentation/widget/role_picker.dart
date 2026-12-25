import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/motion_kit.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

import '../../login_repository.dart';

/// Passenger or driver, as two soft cards.
class RolePicker extends StatelessWidget {
  const RolePicker({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final UserType selected;
  final ValueChanged<UserType> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _RoleCard(
            icon: Icons.hail_rounded,
            title: locale.tr(AppLocales.passenger),
            subtitle: locale.tr(AppLocales.passengerHint),
            active: selected == UserType.customer,
            onTap: () => onChanged(UserType.customer),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _RoleCard(
            icon: Icons.directions_car_filled_rounded,
            title: locale.tr(AppLocales.driver),
            subtitle: locale.tr(AppLocales.driverHint),
            active: selected == UserType.driver,
            onTap: () => onChanged(UserType.driver),
          ),
        ),
      ],
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Pressable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Motion.base,
        curve: Motion.calm,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: active ? p.laneSoft : p.surfaceSoft,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: active ? p.lane.withValues(alpha: 0.55) : p.line,
            width: active ? 1.4 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AnimatedContainer(
                  duration: Motion.base,
                  curve: Motion.calm,
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: active ? p.lane : p.surface,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(
                    icon,
                    size: 20,
                    color: active ? p.onLane : p.inkSoft,
                  ),
                ),
                const Spacer(),
                AnimatedScale(
                  duration: Motion.base,
                  curve: Motion.release,
                  scale: active ? 1 : 0,
                  child: Icon(
                    Icons.check_circle_rounded,
                    color: p.lane,
                    size: 20,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(title, style: context.text.titleSmall),
            Text(
              subtitle,
              style: context.text.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
