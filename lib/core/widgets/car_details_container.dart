import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/features/auth/domain/model/login_model.dart';

import 'car_glyph.dart';

/// Car model, colour and plate, with distance when it is known.
class CarDetailsContainer extends StatelessWidget {
  const CarDetailsContainer({
    super.key,
    this.car,
    this.distanceKm,
    this.etaMinutes,
  });

  final CarInfo? car;
  final double? distanceKm;
  final int? etaMinutes;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final model = car?.model ?? locale.tr(AppLocales.communityCar);
    final subtitle = distanceKm != null
        ? locale.tr(
            AppLocales.awayEta,
            namedArgs: {
              'km': distanceKm!.toStringAsFixed(1),
              'min': '${etaMinutes ?? 0}',
            },
          )
        : (car?.color ?? '');
    return Row(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: p.laneSoft,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Center(child: CarGlyph(color: p.lane, size: 34, angle: 0.9)),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(model, style: context.text.titleMedium),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: context.text.bodyMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        if (car != null) PlateChip(number: car!.number),
      ],
    );
  }
}

/// Licence plate styled number.
class PlateChip extends StatelessWidget {
  const PlateChip({super.key, required this.number});

  final String number;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: p.surfaceSoft,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: p.line, width: 1.2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 4,
            height: 16,
            decoration: BoxDecoration(
              color: p.lane,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 7),
          Text(
            number,
            textDirection: TextDirection.ltr,
            style: context.text.titleSmall?.copyWith(
              fontFamily: 'Readex Pro',
              letterSpacing: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
