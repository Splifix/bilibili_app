import 'package:shared_preferences/shared_preferences.dart';

class StorageUtil {
  static late final SharedPreferences _prefs;

  // 在 main.dart 中初始化
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // 存取 Token
  static Future<bool> setToken(String token) => _prefs.setString('token', token);
  static String getToken() => _prefs.getString('token') ?? '';
  
  // 清除数据（退出登录时用）
  static Future<bool> clear() => _prefs.clear();
}