import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grouport/core/widgets/app_drawer_button.dart';

class MapScreenHeader extends StatelessWidget {
  const MapScreenHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(bottom: 25.h, top: 10),
              child: const AppDrawerButton(),
            ),
          ],
        ),
      ),
    );
  }
}
