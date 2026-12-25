import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_assets.dart';
import 'package:grouport/core/constants/const_colors.dart';
import 'package:grouport/core/constants/const_durations.dart';

class SignInScreenBackground extends StatelessWidget {
  const SignInScreenBackground({super.key, required this.loadingState});
  final RxBool loadingState;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AnimatedContainer(
        duration: CoreDuration.animationDuration,
        color: ColorsManager.primaryBlue,
        height: loadingState.value ? MediaQuery.of(context).size.height : 385.h,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: SizedBox(
            height: 256.h,
            child: SvgPicture.asset(
              CoreIconAssets.buildings,
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.fitWidth,
            ),
          ),
        ),
      ),
    );
  }
}
