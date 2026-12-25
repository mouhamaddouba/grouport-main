import 'dart:convert';

import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/motion/soft_sheet.dart';
import 'package:grouport/core/services/handle_run_time_errors.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/core/widgets/app_toast.dart';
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
    await handleData(message.data.map((key, value) => MapEntry(key, '$value')));
  }

  /// Handles one push message; [data] has the same keys whether it came from
  /// Firebase or from a demo server.
  Future<void> handleData(Map<String, String> data) async {
    try {
      if (kDebugMode) debugPrint('notification: ${jsonEncode(data)}');

      if (data['customer_request'] != null) {
        _onCustomerRequest(data['customer_request']!);
      } else if (data['drop_user_phone'] != null) {
        if (Get.isRegistered<DriverTripController>(
          tag: ControllerTags.driverTripControllerTag,
        )) {
          final DriverTripController driverTripController = Get.find(
            tag: ControllerTags.driverTripControllerTag,
          );
          driverTripController.removeUserFromTrip(
            userPhoneNumber: data['drop_user_phone']!,
          );
        }
      } else if (data['rating_result'] != null) {
        final rating = jsonDecode(data['rating_result']!) as Map;
        showAppToast(
          locale.tr(
            AppLocales.driveStatus,
            namedArgs: {
              'stars': '${rating['stars']}',
              'points': '${rating['points']}',
              'passenger': '${rating['passenger']}',
            },
          ),
          title: locale.tr(AppLocales.congrats),
          kind: ToastKind.reward,
        );
        if (Get.isRegistered<UserController>(
          tag: ControllerTags.userControllerTag,
        )) {
          final UserController userController = Get.find(
            tag: ControllerTags.userControllerTag,
          );
          userController.refreshUserInfo();
        }
      } else if (data['confirm_result'] != null) {
        Get.until((route) => route.settings.name == '/HomeScreen');
        if (data['confirm_result'] == '0') {
          showAppToast(locale.tr(AppLocales.driverDeclined));
        } else {
          final driver = AppliedUserModel.fromJson(jsonDecode(data['driver']!));
          showSoftSheet(
            isDismissible: false,
            enableDrag: false,
            builder: (context) => DriveRequestView(
              tripId: int.parse(data['trip_id']!),
              driverDetails: driver,
            ),
          );
        }
      }
    } catch (error) {
      handleRuntimeExceptions(error);
    }
  }

  void _onCustomerRequest(String payload) {
    if (!Get.isRegistered<DriverTripController>(
      tag: ControllerTags.driverTripControllerTag,
    )) {
      return;
    }
    final AppliedUserModel newUser = AppliedUserModel.fromJson(
      jsonDecode(payload),
    );
    showAcceptAbleDialog(
      user: newUser,
      agreeFunction: () {
        ApiRequestsRepository().postRequest(
          apiPath: ApiUrls.sendConfirmToCustomerLink,
          hasListResponse: true,
          requestBody: {'tripVsTripRequestId': newUser.tripVsTripRequest},
        );
        final DriverTripController driverTripController = Get.find(
          tag: ControllerTags.driverTripControllerTag,
        );
        driverTripController.applyNewUser(newUser);
      },
    );
  }
}
