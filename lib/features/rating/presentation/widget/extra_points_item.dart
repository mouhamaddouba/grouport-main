import 'package:flutter/material.dart';
import 'package:grouport/core/constants/const_colors.dart';

class ExtraPointsItem extends StatelessWidget {
  const ExtraPointsItem(
      {super.key, required this.isSelected, required this.value});
  final bool isSelected;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(200),
        ),
        color: isSelected ? ColorsManager.primaryBlue : ColorsManager.lightGrey,
      ),
      child: Center(
        child: Text(
          value.toString(),
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
