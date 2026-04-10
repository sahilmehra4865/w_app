import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {
  SharedPrefs._();

  static SharedPreferences? prefs;

  static String token = "token";
  static String username = "username";
  static String userId = "userId";
  static String userEmail = "userEmail";
  static String isLogin = "isLogin";
  static String isDarkTheme = "isDarkTheme";

  static void clearPrefs() {
    prefs?.remove(token);
    prefs?.remove(userEmail);
    prefs?.remove(userId);
    prefs?.remove(username);
    prefs?.remove(isLogin);
  }
}
