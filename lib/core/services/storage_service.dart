import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  const StorageService();

  Future<String?> readString(String key) async =>
      (await SharedPreferences.getInstance()).getString(key);

  Future<bool> writeString(String key, String value) async =>
      (await SharedPreferences.getInstance()).setString(key, value);

  Future<List<String>?> readStringList(String key) async =>
      (await SharedPreferences.getInstance()).getStringList(key);

  Future<bool> writeStringList(String key, List<String> value) async =>
      (await SharedPreferences.getInstance()).setStringList(key, value);

  Future<bool> remove(String key) async =>
      (await SharedPreferences.getInstance()).remove(key);
}

