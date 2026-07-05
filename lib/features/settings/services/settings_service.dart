import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/settings_model.dart';
import '../repository/settings_repository.dart';

class SettingsService implements SettingsRepository {
  static const String _settingsKey = 'user_settings';

  @override
  Future<SettingsModel> getSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final settingsJson = prefs.getString(_settingsKey);
    if (settingsJson != null) {
      return SettingsModel.fromMap(json.decode(settingsJson));
    }
    return SettingsModel();
  }

  @override
  Future<void> updateSettings(SettingsModel settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_settingsKey, json.encode(settings.toMap()));
  }
}
