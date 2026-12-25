import 'package:get/get.dart';
import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/core/constants/const_controller_tags.dart';
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/services/handle_run_time_errors.dart';
import 'package:grouport/core/ui.dart';
import 'package:grouport/core/utilities/firebase_messaging_services.dart';
import 'package:grouport/core/utilities/user_controller.dart';
import 'package:grouport/core/widgets/dialog/show_dialog.dart';
import 'package:grouport/features/auth/domain/model/login_model.dart';
import 'package:grouport/features/network/repository/api_requests_repository.dart';

enum AuthModes { signUp, signIn }

enum UserType { customer, driver }

class LoginRepository {
  Future<bool> loginUser({
    required String userName,
    required String password,
    required String userPhoneNumber,
    required AuthModes authMode,
    required UserType userType,
  }) async {
    final FirebaseMessagingServices messagingRepository =
        FirebaseMessagingServices();
    final String? fcmToken = await messagingRepository.getFCMToken();

    /// make API request
    final ApiRequestsRepository apiRequestsRepository = ApiRequestsRepository();
    final Map<String, dynamic>? response = await apiRequestsRepository
        .postRequest(
          apiPath: authMode == AuthModes.signUp
              ? ApiUrls.registerLink
              : ApiUrls.loginLink,
          hasAuthentication: false,
          requestBody: authMode == AuthModes.signUp
              ? {
                  'name': userName,
                  'phone': userPhoneNumber,
                  'type': userType.name,
                  'password': password,
                  'fcm_token': fcmToken,
                }
              : {
                  'phone': userPhoneNumber,
                  'password': password,
                  'fcm_token': fcmToken,
                },
          onException: (errorCode) {
            switch (authMode) {
              case AuthModes.signUp:
                if (errorCode == 403) {
                  showAppDialog(
                    AppLocales.accountExistsMessage,
                    icon: Icons.person_search_rounded,
                  );
                }
                break;
              case AuthModes.signIn:
                if (errorCode == 404) {
                  showAppDialog(
                    AppLocales.accountNotFoundMessage,
                    icon: Icons.person_search_rounded,
                  );
                }
                break;
            }
          },
        );

    /// parse received data
    try {
      if (response == null) return false;
      final UserData userData = UserData.fromJson(response);
      final UserController userController = Get.find(
        tag: ControllerTags.userControllerTag,
      );
      await userController.saveUserData(userData);
      return true;
    } catch (runtimeException) {
      handleRuntimeExceptions(runtimeException);
      return false;
    }
  }
}
