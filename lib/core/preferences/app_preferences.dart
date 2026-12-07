import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Overridden in main() with the instance loaded at startup, so preference
/// reads stay synchronous.
final sharedPreferencesProvider = Provider<SharedPreferences>((_) {
  throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in ProviderScope.',
  );
});

enum AppThemePreference { system, light, dark }

extension AppThemePreferenceMode on AppThemePreference {
  ThemeMode get themeMode => switch (this) {
        AppThemePreference.system => ThemeMode.system,
        AppThemePreference.light => ThemeMode.light,
        AppThemePreference.dark => ThemeMode.dark,
      };
}

enum AppLanguage {
  arabic(code: 'ar');

  const AppLanguage({required this.code});

  final String code;

  Locale get locale => Locale(code);
}

class AppPreferences {
  const AppPreferences({
    required this.theme,
    required this.language,
    required this.isOnboardingCompleted,
  });

  final AppThemePreference theme;
  final AppLanguage language;
  final bool isOnboardingCompleted;

  AppPreferences copyWith({
    AppThemePreference? theme,
    AppLanguage? language,
    bool? isOnboardingCompleted,
  }) {
    return AppPreferences(
      theme: theme ?? this.theme,
      language: language ?? this.language,
      isOnboardingCompleted: isOnboardingCompleted ?? this.isOnboardingCompleted,
    );
  }
}

class AppPreferencesNotifier extends Notifier<AppPreferences> {
  static const _themeKey = 'preferences.theme';
  static const _languageKey = 'preferences.language';
  static const _onboardingKey = 'preferences.onboarding_completed';

  @override
  AppPreferences build() {
    final store = ref.watch(sharedPreferencesProvider);
    return AppPreferences(
      theme: _themeFromStorage(store.getString(_themeKey)),
      language: _languageFromStorage(store.getString(_languageKey)),
      isOnboardingCompleted: store.getBool(_onboardingKey) ?? false,
    );
  }

  Future<void> setTheme(AppThemePreference theme) async {
    state = state.copyWith(theme: theme);
    await ref.read(sharedPreferencesProvider).setString(_themeKey, theme.name);
  }

  Future<void> setLanguage(AppLanguage language) async {
    state = state.copyWith(language: language);
    await ref
        .read(sharedPreferencesProvider)
        .setString(_languageKey, language.code);
  }

  Future<void> completeOnboarding() async {
    state = state.copyWith(isOnboardingCompleted: true);
    await ref.read(sharedPreferencesProvider).setBool(_onboardingKey, true);
  }
}

final appPreferencesProvider =
    NotifierProvider<AppPreferencesNotifier, AppPreferences>(
  AppPreferencesNotifier.new,
);

AppThemePreference _themeFromStorage(String? stored) {
  return AppThemePreference.values.firstWhere(
    (theme) => theme.name == stored,
    orElse: () => AppThemePreference.system,
  );
}

/// Uses the saved choice when there is one. Always returns Arabic.
AppLanguage _languageFromStorage(String? stored) {
  return AppLanguage.arabic;
}
