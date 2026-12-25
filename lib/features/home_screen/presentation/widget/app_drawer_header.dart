import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_colors.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/utilities/user_controller.dart';

import 'points_container.dart';

class AppDrawerHeader extends StatelessWidget {
  const AppDrawerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 475.w,
      height: 300.h,
      color: ColorsManager.primaryBlue,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          child: GetBuilder<UserController>(
            tag: ControllerTags.userControllerTag,
            builder: (userController) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (userController.userData?.image != null)
                    CircleAvatar(
                      child: CachedNetworkImage(
                        imageUrl: 'userController.userData!.image!',
                      ),
                    ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: Text(
                      userController.userData!.name.capitalizeFirst!,
                      style: Theme.of(context)
                          .textTheme
                          .headlineLarge
                          ?.copyWith(color: Colors.white),
                    ),
                  ),
                  if (userController.userData?.points != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: PointsContainer(
                        userController: userController,
                      ),
                    )
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
