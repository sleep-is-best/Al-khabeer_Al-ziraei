import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/generated/app_localizations.dart';
import '../layout/app_breakpoints.dart';
import '../routing/app_routes.dart';
import '../routing/app_router.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    const destinations = AppDestination.values;
    final foundIndex = destinations.indexWhere((d) {
      if (d.path == '/') return location == '/';
      return location.startsWith(d.path);
    });
    final selectedIndex = foundIndex < 0 ? 0 : foundIndex;
    final width = MediaQuery.sizeOf(context).width;

    void onSelected(int index) {
      // تفريغ الملاح الداخلي للعودة لصفحة البداية في القسم
      final shellState = shellNavigatorKey.currentState;
      if (shellState != null) {
        while (shellState.canPop()) {
          shellState.pop();
        }
      }
      context.go(destinations[index].path);
    }

    if (width < AppBreakpoints.compact) {
      return Scaffold(
        body: child,
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: theme.brightness == Brightness.dark ? 0.3 : 0.05),
                blurRadius: 20,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: NavigationBar(
            height: 75,
            elevation: 0,
            selectedIndex: selectedIndex,
            onDestinationSelected: onSelected,
            backgroundColor: colorScheme.surface,
            indicatorColor: colorScheme.primary.withValues(alpha: 0.1),
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            destinations: [
              for (final destination in destinations)
                NavigationDestination(
                  icon: Icon(destination.icon, color: colorScheme.onSurface.withValues(alpha: 0.5)),
                  selectedIcon: Icon(destination.selectedIcon, color: colorScheme.primary),
                  label: destination.label(l10n),
                ),
            ],
          ),
        ),
      );
    }

    final extended = width >= AppBreakpoints.expanded;
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: selectedIndex,
            onDestinationSelected: onSelected,
            extended: extended,
            backgroundColor: colorScheme.surface,
            indicatorColor: colorScheme.primary.withValues(alpha: 0.1),
            labelType: extended
                ? NavigationRailLabelType.none
                : NavigationRailLabelType.all,
            unselectedIconTheme: IconThemeData(color: colorScheme.onSurface.withValues(alpha: 0.5)),
            selectedIconTheme: IconThemeData(color: colorScheme.primary),
            unselectedLabelTextStyle: theme.textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.5),
            ),
            selectedLabelTextStyle: theme.textTheme.labelMedium?.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
            destinations: [
              for (final destination in destinations)
                NavigationRailDestination(
                  icon: Icon(destination.icon),
                  selectedIcon: Icon(destination.selectedIcon),
                  label: Text(destination.label(l10n)),
                ),
            ],
          ),
          VerticalDivider(width: 1, color: colorScheme.outline.withValues(alpha: 0.1)),
          Expanded(child: child),
        ],
      ),
    );
  }
}
