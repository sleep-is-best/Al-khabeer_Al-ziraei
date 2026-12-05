import 'package:flutter/material.dart';

import '../../l10n/generated/app_localizations.dart';

abstract final class AppRoutes {
  static const String onboarding = '/onboarding';
  static const String home = '/';
  static const String diagnose = '/diagnose';
  static const String library = '/library';
  static const String history = '/history';
  static const String assistant = '/assistant';
  static const String settings = '/settings';
  static const String admin = '/admin';
  static const String addPlant = '/admin/add-plant';
  static const String addDisease = '/admin/add-disease';
  static const String addTreatment = '/admin/add-treatment';
  static const String addPrevention = '/admin/add-prevention';
  static const String diseaseDetails = '/admin/disease-details';
  static const String addMedicine = '/admin/add-medicine';
  static const String manageContent = '/admin/manage';
}

/// Main navigation order. Settings sits outside the shell.
enum AppDestination {
  home(AppRoutes.home, Icons.home_outlined, Icons.home_rounded),
  diagnose(
    AppRoutes.diagnose,
    Icons.photo_camera_outlined,
    Icons.photo_camera,
  ),
  library(
    AppRoutes.library,
    Icons.local_florist_outlined,
    Icons.local_florist,
  ),
  history(AppRoutes.history, Icons.history, Icons.history),
  assistant(
    AppRoutes.assistant,
    Icons.chat_bubble_outline,
    Icons.chat_bubble,
  );

  const AppDestination(this.path, this.icon, this.selectedIcon);

  final String path;
  final IconData icon;
  final IconData selectedIcon;

  String label(AppLocalizations l10n) => switch (this) {
        AppDestination.home => l10n.navHome,
        AppDestination.diagnose => l10n.navDiagnose,
        AppDestination.library => l10n.navLibrary,
        AppDestination.history => l10n.navHistory,
        AppDestination.assistant => l10n.navAssistant,
      };
}
