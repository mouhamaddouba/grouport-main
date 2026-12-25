import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/core/widgets/user_avatar.dart';

import 'points_container.dart';

class AppDrawerHeader extends StatelessWidget {
  const AppDrawerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 10, 14, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [p.lane, p.laneDeep],
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: GetBuilder<UserController>(
        tag: ControllerTags.userControllerTag,
        builder: (userController) {
          final user = userController.userData;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  UserAvatar(name: user?.name ?? '', size: 52, ring: true),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user?.name ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.titleLarge?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          locale.tr(
                            user?.isDriver ?? false
                                ? AppLocales.driver
                                : AppLocales.passenger,
                          ),
                          style: context.text.bodyMedium?.copyWith(
                            color: Colors.white.withValues(alpha: 0.75),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (user?.points != null) ...[
                const SizedBox(height: 16),
                PointsContainer(userController: userController),
              ],
            ],
          );
        },
      ),
    );
  }
}
