import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/widgets/customer_details_container.dart';
import 'package:grouport/core/widgets/user_avatar.dart';
import 'package:grouport/features/driver_trip/application/control/driver_trip_controller.dart';

class AppliedPassengersList extends StatefulWidget {
  const AppliedPassengersList({super.key});

  @override
  State<AppliedPassengersList> createState() => _AppliedPassengersListState();
}

class _AppliedPassengersListState extends State<AppliedPassengersList> {
  int selectedUserIndex = 0;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DriverTripController>(
      tag: ControllerTags.driverTripControllerTag,
      builder: (driverTripController) {
        if (driverTripController.appliedUsers.isEmpty) {
          return const Center(
            child: Text(
              'No users Yet',
            ),
          );
        }

        return Column(
          children: [
            Row(
              children: List.generate(
                driverTripController.appliedUsers.length,
                (index) => InkWell(
                  onTap: () => setState(() {
                    selectedUserIndex = index;
                  }),
                  child: Column(
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: UserAvatar(),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Text(
                          driverTripController.appliedUsers[index].name,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: CustomerDetailsContainer(
                userInfo: driverTripController.appliedUsers[selectedUserIndex],
              ),
            ),
          ],
        );
      },
    );
  }
}
