import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/services/handle_run_time_errors.dart';
import 'package:grouport/core/widgets/dialog/show_acceptable_dialog.dart';
import 'package:grouport/features/customer_drive/presentation/widget/drive_request_view.dart';
import 'package:grouport/features/driver_trip/application/control/driver_trip_controller.dart';
import 'package:grouport/features/driver_trip/data/model/applied_user_model.dart';
import 'package:grouport/features/network/repository/api_requests_repository.dart';

class NotificationsHandler {
  Future<void> fcmNotificationDataHandler(
    RemoteMessage message, {
    bool isForeGroundMessage = false,
    bool notificationPressed = false,
    bool isInitial = false,
  }) async {
    try {
      if (kDebugMode) {
        print('firebase notification');
        print(message.data);
        print(jsonEncode(message.data));
      }
      if (message.data['customer_request'] != null) {
        if (Get.isRegistered<DriverTripController>(
            tag: ControllerTags.driverTripControllerTag)) {
          AppliedUserModel newUser = AppliedUserModel.fromJson(
            jsonDecode(message.data['customer_request']),
          );
          showAcceptAbleDialog(
            message: 'Confirm User: ${newUser.name},phone: ${newUser.phone}',
            agreeFunction: () {
              ApiRequestsRepository apiRequestsRepository =
                  ApiRequestsRepository();
              apiRequestsRepository.postRequest(
                apiPath: ApiUrls.sendConfirmToCustomerLink,
                hasListResponse: true,
                requestBody: {
                  'tripVsTripRequestId': newUser.tripVsTripRequest,
                },
              );
              final DriverTripController driverTripController =
                  Get.find(tag: ControllerTags.driverTripControllerTag);
              driverTripController.applyNewUser(newUser);
            },
          );
        }
      } else if (message.data['drop_user_phone'] != null) {
        if (Get.isRegistered<DriverTripController>(
            tag: ControllerTags.driverTripControllerTag)) {
          final DriverTripController driverTripController =
              Get.find(tag: ControllerTags.driverTripControllerTag);
          driverTripController.removeUserFromTrip(
            userPhoneNumber: message.data['drop_user_id'],
          );
        }
      } else if (message.data['confirm_result'] != null) {
        if (message.data['confirm_result'] == 0) {
          Get.until((route) => route.settings.name == '/HomeScreen');
        } else {
          Get.until((route) => route.settings.name == '/HomeScreen');
          showModalBottomSheet(
            context: Get.context!,
            backgroundColor: Colors.transparent,
            builder: (context) {
              return DriveRequestView(
                tripId: message.data['trip_id'],
                driverDetails: AppliedUserModel.fromJson(
                  jsonDecode(message.data['driver']),
                ),
              );
            },
          );
        }
      }
    } catch (error) {
      handleRuntimeExceptions(error);
    }
  }
}
