import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskmanager/Data/Model/UserModel.dart';

class AuthController {
  static String? AccessToken;
  static UserModel? user;

  static Future<void> SaveData(String token, UserModel userModel) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.setString("token", token);
    preferences.setString('user', jsonEncode(userModel.toJSON()));
    AccessToken = token;
    user = userModel;
  }

  static Future<void> SetData() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String? token = preferences.getString("token");
    String? userData = preferences.getString("user");
    user = UserModel.fromJson(jsonDecode(userData!));
    AccessToken=token;
  }

  static Future<bool> IsLogin() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String? token = preferences.getString("token");
    if (token != null) {
      await SetData();
      return true;
    } else {
      return false;
    }
  }

  static Future<void> ClearToken() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.clear();
  }
}
