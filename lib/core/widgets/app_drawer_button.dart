import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../constants/const_assets.dart';
import '../constants/const_colors.dart';

class AppDrawerButton extends StatelessWidget {
  const AppDrawerButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorsManager.blue50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
          onTap: () => Scaffold.of(context).openDrawer(),
          child: SvgPicture.asset(CoreIconAssets.menu)),
    );
  }
}
