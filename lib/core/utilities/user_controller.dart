import 'dart:convert';

import 'package:get/get.dart';
import 'package:grouport/features/auth/domain/model/login_model.dart';
import 'package:grouport/features/intro_splash/presentation/screen/splash_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/const_prefs_keys.dart';
import 'firebase_messaging_services.dart';

class UserController extends GetxController {
  UserData? userData;

  Future<void> saveUserData(UserData userData) async {
    this.userData = userData;
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.setString(
      PreferencesKeys.userInfoKey,
      jsonEncode(userData.toJson()),
    );
    update();
  }

  Future<UserData?> getUserData() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String? userDataString = preferences.getString(PreferencesKeys.userInfoKey);
    if (userDataString != null) {
      userData = UserData.fromJson(jsonDecode(userDataString));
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
    String? token = userData?.apiToken;
    if (token != null) {
      return true;
    }
    return false;
  }

  Future<void> signOutUser() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.clear();
    userData = null;
    Get.offAll(() => const SplashScreen());
  }

  @override
  void onInit() {
    FirebaseMessagingServices messagingRepository = FirebaseMessagingServices();
    messagingRepository.initializeForegroundListeners();
    super.onInit();
  }
}
