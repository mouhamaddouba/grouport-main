import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:grouport/core/constants/const_assets.dart';
import 'package:grouport/core/constants/const_colors.dart';
import 'package:grouport/core/constants/const_durations.dart';
import 'package:grouport/core/widgets/general_app_actions_button.dart';
import 'package:grouport/core/widgets/page_indicator.dart';
import 'package:grouport/features/auth/presentation/screen/signin_screen.dart';

import '../../data/sources/intro_data.dart';
import '../../domain/dtos/intro_object.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  late final CarouselController carouselController;
  late final List<IntroObject> introData;
  int carouselIndex = 0;

  @override
  void initState() {
    carouselController = CarouselController();
    introData = IntroData.getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: CarouselSlider(
                carouselController: carouselController,
                options: CarouselOptions(
                  onPageChanged: (index, reason) {
                    setState(() {
                      carouselIndex = index;
                    });
                  },
                  height: 700.h,
                  viewportFraction: 1,
                  enableInfiniteScroll: false,
                  scrollPhysics: const BouncingScrollPhysics(),
                ),
                items: introData.map((item) {
                  return Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 70.h),
                        child: SvgPicture.asset(item.icon, width: 278.w),
                      ),
                      Text(
                        item.title,
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                      Padding(padding: EdgeInsets.only(bottom: 12.h)),
                      SizedBox(
                        width: 200.w,
                        child: Text(
                          item.subtitle,
                          style: Theme.of(context).textTheme.bodyLarge,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 35.h, horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  AnimatedOpacity(
                    duration: CoreDuration.animationDuration,
                    opacity: carouselIndex > 0 ? 1 : 0,
                    child: GeneralAppActionsButton(
                      iconPath: CoreIconAssets.arrowLeft,
                      color: ColorsManager.blue50,
                      onTap: () {
                        carouselController.previousPage();
                      },
                      width: 50,
                    ),
                  ),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 6.w)),
                  Hero(
                    tag: 'signInButton',
                    child: GeneralAppActionsButton(
                      iconPath: CoreIconAssets.arrowRight,
                      color: ColorsManager.primaryBlue,
                      onTap: () {
                        if (carouselIndex < introData.length - 1) {
                          carouselController.nextPage(
                            duration: CoreDuration.animationDuration,
                          );
                        } else {
                          Get.to(() => const SignInScreen());
                        }
                      },
                      width: 50,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: PageIndicator(
                currentPageIndex: carouselIndex,
                totalScreens: introData.length,
                indicatorColor: ColorsManager.primaryBlue,
                backgroundColor: ColorsManager.lightGrey,
                animationDuration: CoreDuration.animationDuration,
                width: 90.w,
                indicatorHeight: 8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
