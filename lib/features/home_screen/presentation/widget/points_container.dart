import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/count_up.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/utilities/user_controller.dart';

class PointsContainer extends StatelessWidget {
  const PointsContainer({super.key, required this.userController});
  final UserController userController;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.toll_rounded, color: Color(0xFFFFD08A), size: 20),
          const SizedBox(width: 8),
          Text(
            locale.tr(AppLocales.points),
            style: text.titleSmall?.copyWith(color: Colors.white),
          ),
          const Spacer(),
          CountUp(
            value: userController.userData?.points ?? 0,
            style: text.titleLarge?.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
