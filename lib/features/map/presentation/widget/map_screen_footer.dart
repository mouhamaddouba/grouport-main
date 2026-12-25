import 'package:flutter/material.dart';
import 'package:grouport/core/constants/const_colors.dart';
import 'package:grouport/features/map/application/control/map_controller.dart';

class MapScreenFooter extends StatelessWidget {
  const MapScreenFooter({super.key, required this.mapController});
  final MapController mapController;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingActionButton(
          onPressed: () => mapController.getUserLocation(),
          backgroundColor: ColorsManager.blue50,
          child: const Icon(Icons.my_location_sharp, color: Colors.black),
        ),
      ],
    );
  }
}
