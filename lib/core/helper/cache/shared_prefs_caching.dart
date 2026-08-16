import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsCaching {
  SharedPrefsCaching(this._prefs);

  final SharedPreferences _prefs;

  Future<bool> setString({required String key, required String value}) {
    return _prefs.setString(key, value);
  }

  String? getString({required String key}) {
    return _prefs.getString(key);
  }

  Future<bool> remove({required String key}) {
    return _prefs.remove(key);
  }

  Future<bool> clear() {
    return _prefs.clear();
  }
}
