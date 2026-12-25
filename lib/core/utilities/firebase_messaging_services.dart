import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:grouport/core/services/handle_run_time_errors.dart';

import '../../../../features/notifications/applications/service/notification_handler.dart';

/// background notifications handler must be top level function
@pragma("vm:entry-point")
Future<void> handleBackgroundMessage(RemoteMessage message) async {
  NotificationsHandler notificationsHandler = NotificationsHandler();
  notificationsHandler.fcmNotificationDataHandler(message);
}

class FirebaseMessagingServices {
  NotificationsHandler notificationsHandler = NotificationsHandler();

  static bool get isReady {
    try {
      return Firebase.apps.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  void initializeForegroundListeners() {
    if (!isReady) return;
    try {
      FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);

      /// on foreground message
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        notificationsHandler.fcmNotificationDataHandler(
          message,
          isForeGroundMessage: true,
          notificationPressed: true,
        );
      });

      /// app opened from the notification, app in background
      FirebaseMessaging.onMessageOpenedApp.listen((message) async {
        await notificationsHandler.fcmNotificationDataHandler(
          message,
          notificationPressed: true,
        );
      });
    } catch (exception) {
      handleRuntimeExceptions(exception);
    }
  }

  Future<String?> getFCMToken() async {
    if (!isReady) return null;
    try {
      // ignore: deprecated_member_use
      return await FirebaseMessaging.instance.getToken();
    } catch (exception) {
      handleRuntimeExceptions(exception);
      return null;
    }
  }
}
