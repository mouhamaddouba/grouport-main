class ApiUrls {
  static const String domainLink =
      'https://prices-store.stgtrading.de/groport/public/api';

  /// authentication
  static const String registerLink = '/register';
  static const String loginLink = '/login';
  static const String getDestinationsLink = '/get-city-destinations';

  /// driver
  static const String createTripLink = '/create-trip';
  static const String sendConfirmToCustomerLink = '/accept-customer-confirm';
  static const String startTripLink = '/get-trip-destinations-path';

  /// customer
  static const String setTripDestinationLink = '/create-trip-request';
  static const String getActiveTripsLink = '/get-drivers';
  static const String sendConfirmToDriverLink = '/send-confirm-to-driver';
  static const String dropFromTripLink = '/drop-from-trip';
  static const String rateDriver = '/rate-driver';
}
