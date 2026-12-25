import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/core/services/handle_run_time_errors.dart';
import 'package:grouport/features/network/repository/api_requests_repository.dart';

import '../model/trip_history_model.dart';

class TripsHistoryRepository {
  Future<List<TripHistoryItem>?> loadHistory() async {
    final response = await ApiRequestsRepository().getRequest(
      apiPath: ApiUrls.tripsHistoryLink,
      hasListResponse: true,
      silent: true,
    );
    if (response == null || response['response'] is! List) return null;
    try {
      return (response['response'] as List)
          .map((e) => TripHistoryItem.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } catch (runtimeException) {
      handleRuntimeExceptions(runtimeException);
      return null;
    }
  }
}
