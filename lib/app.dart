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
      onGenerateTitle: (context) => 'الخبير الزراعي',
      routerConfig: router,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: buildAppTheme(brightness: Brightness.light, locale: const Locale('ar')),
      darkTheme: buildAppTheme(brightness: Brightness.dark, locale: const Locale('ar')),
      themeMode: preferences.theme.themeMode,
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
    );
  }
}
