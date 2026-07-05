class SettingsModel {
  final bool pushNotifications;
  final bool emailNotifications;
  final bool darkMode;
  final String language;

  SettingsModel({
    this.pushNotifications = true,
    this.emailNotifications = false,
    this.darkMode = false,
    this.language = 'English',
  });

  SettingsModel copyWith({
    bool? pushNotifications,
    bool? emailNotifications,
    bool? darkMode,
    String? language,
  }) {
    return SettingsModel(
      pushNotifications: pushNotifications ?? this.pushNotifications,
      emailNotifications: emailNotifications ?? this.emailNotifications,
      darkMode: darkMode ?? this.darkMode,
      language: language ?? this.language,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'pushNotifications': pushNotifications,
      'emailNotifications': emailNotifications,
      'darkMode': darkMode,
      'language': language,
    };
  }

  factory SettingsModel.fromMap(Map<String, dynamic> map) {
    return SettingsModel(
      pushNotifications: map['pushNotifications'] ?? true,
      emailNotifications: map['emailNotifications'] ?? false,
      darkMode: map['darkMode'] ?? false,
      language: map['language'] ?? 'English',
    );
  }
}
