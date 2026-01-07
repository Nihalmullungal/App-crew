import 'package:app_crew/domain/login_model/login_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppConstants {
  static bool? isLogin;
  static String? userId;
  static String? userName;
  static const String id = "ID";
  static const String login = "LOGIN";
  static const String name = "NAME";
  static Future<void> setSharedPreferences(LoginModel model) async {
    final shared = await SharedPreferences.getInstance();
    shared.setBool(login, true);
    shared.setString(id, model.userId ?? "");
    shared.setString(name, model.userName ?? "User");
    await getSharedPreferences();
  }

  static Future<void> getSharedPreferences() async {
    final shared = await SharedPreferences.getInstance();
    isLogin = shared.getBool(login);
    userId = shared.getString(id);
    userName = shared.getString(name);
  }

  static Future<void> removeSharedPreferences() async {
    final shared = await SharedPreferences.getInstance();
    shared.clear();
    isLogin = null;
    userId = null;
    userName = null;
  }
}
