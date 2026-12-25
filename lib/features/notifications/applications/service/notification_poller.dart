import 'dart:async';

import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/features/network/repository/api_requests_repository.dart';

import 'notification_handler.dart';

/// Collects queued push messages from the demo servers.
///
/// The original server sends these through Firebase Cloud Messaging; the demo
/// servers keep them in a queue, so the app asks for them every moment.
class NotificationPoller {
  NotificationPoller({this.interval = const Duration(milliseconds: 1600)});

  final Duration interval;
  final NotificationsHandler _handler = NotificationsHandler();
  Timer? _timer;
  bool _busy = false;

  bool get isRunning => _timer != null;

  void start() {
    if (!ApiConfig.usesNotificationPolling || _timer != null) return;
    _timer = Timer.periodic(interval, (_) => pollNow());
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  Future<void> pollNow() async {
    if (_busy) return;
    _busy = true;
    try {
      final response = await ApiRequestsRepository().getRequest(
        apiPath: ApiUrls.pullNotificationsLink,
        hasListResponse: true,
        silent: true,
      );
      final list = response?['response'];
      if (list is List) {
        for (final item in list) {
          if (item is Map && item['data'] is Map) {
            await _handler.handleData(
              (item['data'] as Map).map((k, v) => MapEntry('$k', '$v')),
            );
          }
        }
      }
    } finally {
      _busy = false;
    }
  }
}
