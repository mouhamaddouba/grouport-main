import 'package:grouport/core/ui.dart';

import 'general_back_button.dart';

class AppDrawerButton extends StatelessWidget {
  const AppDrawerButton({super.key});

  @override
  Widget build(BuildContext context) {
    return RoundIconButton(
      icon: Icons.notes_rounded,
      onTap: () => Scaffold.of(context).openDrawer(),
    );
  }
}
