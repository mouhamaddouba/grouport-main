import 'package:firebase_messaging/firebase_messaging.dart';
import '../../../../features/notifications/applications/service/notification_handler.dart';

/// background notifications handler must be top level function
@pragma("vm:entry-point")
Future<void> handleBackgroundMessage(RemoteMessage message) async {
  NotificationsHandler notificationsHandler = NotificationsHandler();
  notificationsHandler.fcmNotificationDataHandler(message);
}

class FirebaseMessagingServices {
  NotificationsHandler notificationsHandler = NotificationsHandler();

  void initializeForegroundListeners() {
    FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);

    /// on foreground message
    FirebaseMessaging.onMessage.listen(
      (RemoteMessage message) {
        notificationsHandler.fcmNotificationDataHandler(
          message,
          isForeGroundMessage: true,
          notificationPressed: true,
        );
      },
    );

    /// app opened from the notification, app in background
    FirebaseMessaging.onMessageOpenedApp.listen(
      (message) async {
        await notificationsHandler.fcmNotificationDataHandler(
          message,
          notificationPressed: true,
        );
      },
    );
  }

  Future<String?> getFCMToken() async {
    return await FirebaseMessaging.instance.getToken();
  }
}
