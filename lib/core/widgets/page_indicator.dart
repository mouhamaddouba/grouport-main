import 'package:flutter/material.dart';

class PageIndicator extends StatelessWidget {
  final int currentPageIndex;
  final int totalScreens;
  final Color indicatorColor;
  final Color backgroundColor;
  final double width;
  final double indicatorHeight;
  final Duration animationDuration;
  final double borderRadius;

  const PageIndicator({
    super.key,
    required this.currentPageIndex,
    required this.totalScreens,
    this.indicatorColor = Colors.blue,
    this.backgroundColor = Colors.grey,
    this.width = 50.0,
    this.indicatorHeight = 10.0,
    this.borderRadius = 25,
    this.animationDuration = const Duration(milliseconds: 300),
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            color: backgroundColor,
          ),
          width: width,
          height: indicatorHeight,
        ),
        AnimatedPositioned(
          duration: animationDuration,
          left: (currentPageIndex / totalScreens) * (width),
          child: Container(
            width: width / totalScreens,
            height: indicatorHeight,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              color: indicatorColor,
            ),
          ),
        ),
      ],
    );
  }
}
