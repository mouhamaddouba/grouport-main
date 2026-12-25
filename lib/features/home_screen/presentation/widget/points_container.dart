import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grouport/core/constants/const_colors.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/utilities/user_controller.dart';

class PointsContainer extends StatelessWidget {
  const PointsContainer({super.key, required this.userController});
  final UserController userController;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      height: 50.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Flexible(
              flex: 2,
              child: FittedBox(
                child: Text(locale.tr(AppLocales.points), maxLines: 1),
              ),
            ),
            Flexible(
              flex: 3,
              child: FittedBox(
                child: Text(
                  (userController.userData?.points ?? 0).toString(),
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color: ColorsManager.primaryBlue,
                      ),
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.grey,
              size: 15.w,
            ),
          ],
        ),
      ),
    );
  }
}
