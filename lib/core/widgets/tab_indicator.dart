import 'package:flutter/material.dart';

class TabIndicator extends StatelessWidget {
  final Color indicatorColor;
  final Color backgroundColor;
  final double width;
  final double indicatorHeight;
  final double? indicatorWidth;
  final Duration animationDuration;
  final double borderRadius;
  final AlignmentDirectional alignment;

  const TabIndicator({
    super.key,
    required this.alignment,
    this.indicatorColor = Colors.blue,
    this.backgroundColor = Colors.grey,
    this.width = 50.0,
    this.indicatorHeight = 10.0,
    this.indicatorWidth,
    this.borderRadius = 25,
    this.animationDuration = const Duration(milliseconds: 300),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        color: backgroundColor,
      ),
      width: width,
      child: AnimatedAlign(
        duration: animationDuration,
        alignment: alignment,
        child: Container(
          width: indicatorWidth,
          height: indicatorHeight,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            color: indicatorColor,
          ),
        ),
      ),
    );
  }
}
