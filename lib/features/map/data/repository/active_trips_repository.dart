import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/core/services/handle_run_time_errors.dart';
import 'package:grouport/features/map/data/model/active_trips_model.dart';
import 'package:grouport/features/network/repository/api_requests_repository.dart';

class ActiveTripsRepository {
  Future<ActiveTripsModel?> loadActiveTrips() async {
    ApiRequestsRepository apiRequestsRepository = ApiRequestsRepository();
    Map<String, dynamic>? response = await apiRequestsRepository.getRequest(
      apiPath: ApiUrls.getActiveTripsLink,
      hasListResponse: true,
    );

    if (response == null) return null;
    try {
      return ActiveTripsModel.fromJson(response);
    } catch (runtimeException) {
      handleRuntimeExceptions(runtimeException);
      return null;
    }
  }
}
