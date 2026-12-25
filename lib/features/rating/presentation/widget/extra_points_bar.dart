import 'package:grouport/core/ui.dart';

import 'extra_points_item.dart';

class ExtraPointsBar extends StatelessWidget {
  const ExtraPointsBar({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        final value = (index + 1) * 10;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 7),
          child: ExtraPointsItem(
            isSelected: selected == value,
            value: value,
            onTap: () => onChanged(value),
          ),
        );
      }),
    );
  }
}
