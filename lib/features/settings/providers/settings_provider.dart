import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/settings_model.dart';
import '../services/settings_service.dart';

final settingsServiceProvider = Provider((ref) => SettingsService());

class SettingsNotifier extends Notifier<SettingsModel> {
  @override
  SettingsModel build() {
    // Return default settings; async loading will update state
    _loadSettings();
    return SettingsModel();
  }

  Future<void> _loadSettings() async {
    state = await ref.read(settingsServiceProvider).getSettings();
  }

  Future<void> togglePushNotifications(bool value) async {
    state = state.copyWith(pushNotifications: value);
    await ref.read(settingsServiceProvider).updateSettings(state);
  }

  Future<void> toggleEmailNotifications(bool value) async {
    state = state.copyWith(emailNotifications: value);
    await ref.read(settingsServiceProvider).updateSettings(state);
  }

  Future<void> toggleDarkMode(bool value) async {
    state = state.copyWith(darkMode: value);
    await ref.read(settingsServiceProvider).updateSettings(state);
  }

  Future<void> setLanguage(String language) async {
    state = state.copyWith(language: language);
    await ref.read(settingsServiceProvider).updateSettings(state);
  }
}

final settingsProvider = NotifierProvider<SettingsNotifier, SettingsModel>(() {
  return SettingsNotifier();
});
