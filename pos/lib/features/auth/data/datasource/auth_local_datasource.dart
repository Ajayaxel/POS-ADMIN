import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthLocalDataSource {
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> saveUniqueId(String uniqueId);
  Future<String?> getUniqueId();
  Future<void> clearAll();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String _tokenKey = 'auth_token';
  static const String _uniqueIdKey = 'unique_id';

  AuthLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<void> saveToken(String token) async {
    await sharedPreferences.setString(_tokenKey, token);
  }

  @override
  Future<String?> getToken() async {
    return sharedPreferences.getString(_tokenKey);
  }

  @override
  Future<void> saveUniqueId(String uniqueId) async {
    await sharedPreferences.setString(_uniqueIdKey, uniqueId);
  }

  @override
  Future<String?> getUniqueId() async {
    return sharedPreferences.getString(_uniqueIdKey);
  }

  @override
  Future<void> clearAll() async {
    await sharedPreferences.remove(_tokenKey);
    await sharedPreferences.remove(_uniqueIdKey);
  }
}
