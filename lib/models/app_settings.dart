class AppSettings {
  const AppSettings({
    this.id,
    required this.language,
    required this.theme,
    required this.notificationsEnabled,
    required this.preferredUnit,
  });

  final int? id;
  final String language;
  final String theme;
  final bool notificationsEnabled;
  final String preferredUnit;

  factory AppSettings.defaults() {
    return const AppSettings(
      id: 1,
      language: 'mr',
      theme: 'light',
      notificationsEnabled: true,
      preferredUnit: 'kg',
    );
  }

  factory AppSettings.fromMap(Map<String, dynamic> map) {
    return AppSettings(
      id: map['id'] as int?,
      language: map['language'] as String? ?? 'mr',
      theme: map['theme'] as String? ?? 'light',
      notificationsEnabled: (map['notifications_enabled'] as int? ?? 1) == 1,
      preferredUnit: map['preferred_unit'] as String? ?? 'kg',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'language': language,
      'theme': theme,
      'notifications_enabled': notificationsEnabled ? 1 : 0,
      'preferred_unit': preferredUnit,
    };
  }

  AppSettings copyWith({
    int? id,
    String? language,
    String? theme,
    bool? notificationsEnabled,
    String? preferredUnit,
  }) {
    return AppSettings(
      id: id ?? this.id,
      language: language ?? this.language,
      theme: theme ?? this.theme,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      preferredUnit: preferredUnit ?? this.preferredUnit,
    );
  }
}
