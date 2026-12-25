import 'package:flutter/material.dart';

import 'extra_points_item.dart';

class ExtraPointsBar extends StatefulWidget {
  const ExtraPointsBar({super.key});

  @override
  State<ExtraPointsBar> createState() => _ExtraPointsBarState();
}

class _ExtraPointsBarState extends State<ExtraPointsBar> {
  int selectedItemIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(
        3,
        (index) => InkWell(
          onTap: () => setState(() => selectedItemIndex = index),
          child: ExtraPointsItem(
            isSelected: selectedItemIndex == index,
            value: (index + 1) * 10,
          ),
        ),
      ),
    );
  }
}
