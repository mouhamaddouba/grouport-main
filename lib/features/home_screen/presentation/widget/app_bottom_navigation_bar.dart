import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/constants/const_assets.dart';
import 'package:grouport/core/constants/const_colors.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

class AppBottomNavigationBar extends StatelessWidget {
  const AppBottomNavigationBar(
      {super.key, required this.currentIndex, required this.onTap});
  final int currentIndex;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    Color? getIconColor(int iconIndex) {
      if (iconIndex == currentIndex) {
        return ColorsManager.primaryBlue;
      }
      return null;
    }

    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: SalomonBottomBar(
          backgroundColor: Colors.white,
          selectedItemColor: ColorsManager.primaryBlue,
          currentIndex: currentIndex,
          itemPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          itemShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          onTap: (index) => onTap(index),
          items: [
            /// Home
            SalomonBottomBarItem(
              icon: SvgPicture.asset(
                CoreIconAssets.map,
                color: getIconColor(0),
              ),
              title: Text(locale.tr(AppLocales.home)),
            ),

            /// Statistics
            SalomonBottomBarItem(
              icon: SvgPicture.asset(
                CoreIconAssets.statistics,
                color: getIconColor(1),
              ),
              title: Text(locale.tr(AppLocales.statisticsScreenTitle)),
            ),

            /// Profile
            SalomonBottomBarItem(
              icon: SvgPicture.asset(
                CoreIconAssets.profile,
                color: getIconColor(2),
              ),
              title: Text(locale.tr(AppLocales.profile)),
            ),
          ],
        ),
      ),
    );
  }
}
