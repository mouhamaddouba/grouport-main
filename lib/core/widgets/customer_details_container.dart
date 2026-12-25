import 'package:grouport/core/motion/pressable.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/features/driver_trip/data/model/applied_user_model.dart';
import 'package:url_launcher/url_launcher.dart';

import 'user_avatar.dart';

class CustomerDetailsContainer extends StatelessWidget {
  const CustomerDetailsContainer({
    super.key,
    required this.userInfo,
    this.caption,
  });
  final AppliedUserModel userInfo;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Row(
      children: [
        UserAvatar(name: userInfo.name, size: 48),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      userInfo.name,
                      style: context.text.titleMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (userInfo.rating != null) ...[
                    const SizedBox(width: 8),
                    RatingPill(rating: userInfo.rating!),
                  ],
                ],
              ),
              const SizedBox(height: 2),
              Text(
                caption ?? userInfo.phone,
                textDirection: caption == null ? TextDirection.ltr : null,
                style: context.text.bodyMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        Pressable(
          onTap: () => launchUrl(Uri(scheme: 'tel', path: userInfo.phone)),
          pressedScale: 0.88,
          child: Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: p.sageSoft,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(Icons.call_rounded, color: p.sage, size: 21),
          ),
        ),
      ],
    );
  }
}

class RatingPill extends StatelessWidget {
  const RatingPill({super.key, required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: p.amberSoft,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, size: 13, color: p.amber),
          const SizedBox(width: 2),
          Text(
            rating.toStringAsFixed(1),
            style: context.text.labelSmall?.copyWith(color: p.ink),
          ),
        ],
      ),
    );
  }
}
