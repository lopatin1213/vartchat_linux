import 'package:shared_preferences/shared_preferences.dart';

/// Linux-версия бэкенда: пакет flutter_secure_storage не подключён.
///
/// На Linux плагин тянет libsecret/glib и даёт несовместимость glibc при
/// запуске на целевых машинах, поэтому здесь используется SharedPreferences.
class TokenStorageBackend {
  static Future<void> write(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  static Future<String?> read(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  static Future<void> delete(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }
}
