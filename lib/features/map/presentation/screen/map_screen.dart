import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/features/map/presentation/widget/map_screen_footer.dart';

import '../../application/control/map_controller.dart';
import '../widget/app_map_view.dart';
import '../widget/map_bottom_panel.dart';
import '../widget/map_screen_header.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key, this.dockHeight = 0});

  /// Height of the floating navigation dock under the map, if any.
  final double dockHeight;

  @override
  Widget build(BuildContext context) {
    final bottomSafe = MediaQuery.of(context).padding.bottom;
    return GetBuilder<MapController>(
      init: MapController(),
      tag: ControllerTags.mapControllerTag,
      builder: (controller) {
        final panelSpace = 230.0 + dockHeight + bottomSafe;
        return Stack(
          children: [
            Positioned.fill(
              child: AppMapView(
                controller: controller,
                bottomInset: panelSpace - 40,
              ),
            ),
            const MapScreenHeader(),
            PositionedDirectional(
              end: 16,
              bottom: panelSpace - 10,
              child: MapScreenFooter(mapController: controller),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: dockHeight + bottomSafe,
              child: MapBottomPanel(controller: controller),
            ),
          ],
        );
      },
    );
  }
}
