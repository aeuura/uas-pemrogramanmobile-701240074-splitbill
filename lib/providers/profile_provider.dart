import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileProvider extends ChangeNotifier {
  static const _key = 'user_name';
  String name = '';

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      name = prefs.getString(_key) ?? '';
      notifyListeners();
    } catch (e) {
      debugPrint('Gagal memuat nama: $e');
    }
  }

  Future<void> setName(String value) async {
    name = value.trim();
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, name);
    } catch (e) {
      debugPrint('Gagal menyimpan nama: $e');
    }
  }
}