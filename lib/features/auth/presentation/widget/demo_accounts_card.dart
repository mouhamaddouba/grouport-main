import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/pressable.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

import '../../application/control/login_controller.dart';
import '../../login_repository.dart';

/// Shown only with the demo backend: fills the form with a demo account.
class DemoAccountsCard extends StatelessWidget {
  const DemoAccountsCard({super.key, required this.controller});

  final LoginController controller;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: p.amberSoft,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.science_outlined, size: 18, color: p.amber),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  locale.tr(AppLocales.demoTitle),
                  style: context.text.titleSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(locale.tr(AppLocales.demoHint), style: context.text.bodySmall),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _DemoChip(
                  icon: Icons.hail_rounded,
                  label: locale.tr(AppLocales.passenger),
                  onTap: () => controller.useDemoAccount(UserType.customer),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _DemoChip(
                  icon: Icons.directions_car_filled_rounded,
                  label: locale.tr(AppLocales.driver),
                  onTap: () => controller.useDemoAccount(UserType.driver),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DemoChip extends StatelessWidget {
  const _DemoChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Pressable(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 17, color: p.amber),
            const SizedBox(width: 6),
            Text(
              label,
              style: context.text.labelLarge?.copyWith(fontSize: 13.5),
            ),
          ],
        ),
      ),
    );
  }
}
