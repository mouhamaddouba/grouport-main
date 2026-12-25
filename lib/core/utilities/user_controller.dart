import 'dart:convert';

import 'package:get/get.dart';
import 'package:grouport/core/constants/const_api_url.dart';
import 'package:grouport/features/auth/domain/model/login_model.dart';
import 'package:grouport/features/intro_splash/presentation/screen/splash_screen.dart';
import 'package:grouport/features/network/repository/api_requests_repository.dart';
import 'package:grouport/features/notifications/applications/service/notification_poller.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/const_prefs_keys.dart';
import 'firebase_messaging_services.dart';

class UserController extends GetxController {
  UserData? userData;

  final NotificationPoller _poller = NotificationPoller();

  Future<void> saveUserData(UserData userData) async {
    this.userData = userData;
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      PreferencesKeys.userInfoKey,
      jsonEncode(userData.toJson()),
    );
    _poller.start();
    update();
  }

  Future<UserData?> getUserData() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    final String? userDataString = preferences.getString(
      PreferencesKeys.userInfoKey,
    );
    if (userDataString != null) {
      userData = UserData.fromJson(jsonDecode(userDataString));
      update();
      return userData;
    }
    update();
    return null;
  }

  /// check if there is a saved user data on device
  /// if an API token exists returns [true]
  /// and if it doesn't exist returns [false]
  Future<bool> checkUserToken() async {
    await getUserData();
    final String? token = userData?.apiToken;
    if (token != null) {
      _poller.start();
      return true;
    }
    return false;
  }

  /// Reloads points, rating and car details from the server.
  /// Servers without this endpoint simply keep the saved data.
  Future<void> refreshUserInfo() async {
    if (userData == null) return;
    final response = await ApiRequestsRepository().getRequest(
      apiPath: ApiUrls.getUserInfoLink,
      silent: true,
    );
    if (response == null || response['name'] == null) return;
    final fresh = UserData.fromJson({
      ...response,
      'api_token': userData?.apiToken,
    });
    await saveUserData(fresh);
  }

  Future<void> signOutUser() async {
    _poller.stop();
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    final bool? dark = preferences.getBool(PreferencesKeys.isDarkModeActiveKey);
    await preferences.remove(PreferencesKeys.userInfoKey);
    await preferences.remove(PreferencesKeys.apiTokenKey);
    if (dark != null) {
      await preferences.setBool(PreferencesKeys.isDarkModeActiveKey, dark);
    }
    userData = null;
    update();
    Get.offAll(() => const SplashScreen());
  }

  @override
  void onInit() {
    if (!ApiConfig.usesNotificationPolling) {
      FirebaseMessagingServices().initializeForegroundListeners();
    }
    super.onInit();
  }

  /// Stops collecting demo push messages (used by tests).
  void stopNotifications() => _poller.stop();

  /// Collects due demo push messages right away (used by tests).
  Future<void> pollNotificationsNow() => _poller.pollNow();

  @override
  void onClose() {
    _poller.stop();
    super.onClose();
  }
}
