import 'package:grouport/core/ui.dart';
import 'package:grouport/core/widgets/general_back_button.dart';
import 'package:grouport/features/map/application/control/map_controller.dart';

class MapScreenFooter extends StatelessWidget {
  const MapScreenFooter({super.key, required this.mapController});
  final MapController mapController;

  @override
  Widget build(BuildContext context) {
    return RoundIconButton(
      icon: Icons.near_me_rounded,
      size: 50,
      onTap: () => mapController.getUserLocation(),
    );
  }
}
