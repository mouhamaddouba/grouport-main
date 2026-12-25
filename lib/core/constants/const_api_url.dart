class ApiUrls {
  static const String domainLink =
      'https://prices-store.stgtrading.de/groport/public/api';

  /// authentication
  static const String registerLink = '/register';
  static const String loginLink = '/login';
  static const String getDestinationsLink = '/get-city-destinations';
  static const String getUserInfoLink = '/get-user-info';

  /// driver
  static const String createTripLink = '/create-trip';
  static const String sendConfirmToCustomerLink = '/accept-customer-confirm';
  static const String startTripLink = '/get-trip-destinations-path';
  static const String tripsHistoryLink = '/get-trips-history';

  /// customer
  static const String setTripDestinationLink = '/create-trip-request';
  static const String getActiveTripsLink = '/get-drivers';
  static const String sendConfirmToDriverLink = '/send-confirm-to-driver';
  static const String dropFromTripLink = '/drop-from-trip';
  static const String rateDriver = '/rate-driver';

  /// demo servers only: queued push messages (Firebase on the real server)
  static const String pullNotificationsLink = '/pull-notifications';
}

/// Where the app gets its data from.
///
/// * By default (`USE_MOCK_API=true`) a demo backend runs inside the app and
///   answers the original API with the original JSON.
/// * `--dart-define=USE_MOCK_API=false` talks to the original server.
/// * `--dart-define=API_BASE_URL=http://10.0.2.2:8080` talks to the
///   standalone demo server in `backend/` (or any other server).
class ApiConfig {
  static const bool useMockApi = bool.fromEnvironment(
    'USE_MOCK_API',
    defaultValue: true,
  );

  static const String _baseUrlOverride = String.fromEnvironment('API_BASE_URL');

  static bool get usesCustomServer => _baseUrlOverride.isNotEmpty;

  static bool get usesInAppMock => useMockApi && !usesCustomServer;

  static String get baseUrl =>
      usesCustomServer ? _baseUrlOverride : ApiUrls.domainLink;

  /// Firebase pushes only come from the original server; the demo servers
  /// queue the same messages and the app collects them by polling.
  static bool get usesNotificationPolling => useMockApi || usesCustomServer;
}
