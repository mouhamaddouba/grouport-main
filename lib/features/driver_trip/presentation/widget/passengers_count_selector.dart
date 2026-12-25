import 'package:flutter/material.dart';
import 'package:grouport/core/constants/const_colors.dart';

class PassengerCountSelector extends StatefulWidget {
  const PassengerCountSelector(
      {super.key, required this.currentIndex, required this.onChange});
  final int currentIndex;
  final Function onChange;

  @override
  State<PassengerCountSelector> createState() => _PassengerCountSelectorState();
}

class _PassengerCountSelectorState extends State<PassengerCountSelector> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: List.generate(
          4,
          (index) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Container(
              decoration: BoxDecoration(
                color: widget.currentIndex == index
                    ? ColorsManager.primaryBlue
                    : ColorsManager.lighterGrey,
                borderRadius: BorderRadius.circular(12),
              ),
              child: InkWell(
                onTap: () => widget.onChange(index),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text(
                    (index + 1).toString(),
                    style: TextStyle(
                      color: widget.currentIndex == index
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
