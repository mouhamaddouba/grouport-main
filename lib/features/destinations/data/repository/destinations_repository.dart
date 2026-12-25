import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/core/services/handle_run_time_errors.dart';
import 'package:grouport/features/network/repository/api_requests_repository.dart';

import '../model/destinations_model.dart';

class DestinationsRepository {
  Future<DestinationsModel?> getDestinations() async {
    ApiRequestsRepository apiRequestsRepository = ApiRequestsRepository();
    Map<String, dynamic>? response = await apiRequestsRepository.getRequest(
      apiPath: ApiUrls.getDestinationsLink,
      hasListResponse: true,
    );

    if (response == null) return null;
    try {
      return DestinationsModel.fromJson(response);
    } catch (runtimeException) {
      handleRuntimeExceptions(runtimeException);
      return null;
    }
  }
}
