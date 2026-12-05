import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/preferences/app_preferences.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'l10n/generated/app_localizations.dart';

class AgriculturalExpertApp extends ConsumerWidget {
  const AgriculturalExpertApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferences = ref.watch(appPreferencesProvider);
    final router = ref.watch(appRouterProvider);
    final locale = preferences.language.locale;

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) =>
          AppLocalizations.of(context).appName,
      routerConfig: router,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: buildAppTheme(brightness: Brightness.light, locale: locale),
      darkTheme: buildAppTheme(brightness: Brightness.dark, locale: locale),
      themeMode: preferences.theme.themeMode,
    );
  }
}
