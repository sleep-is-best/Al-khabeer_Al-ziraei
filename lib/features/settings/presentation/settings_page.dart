import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/preferences/app_preferences.dart';
import '../../../core/theme/app_metrics.dart';
import '../../../core/widgets/botanical_background.dart';
import '../../../core/widgets/animated_pressable.dart';
import '../../../l10n/generated/app_localizations.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final preferences = ref.watch(appPreferencesProvider);
    final notifier = ref.read(appPreferencesProvider.notifier);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          l10n.settingsTitle,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: BotanicalBackground(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            kToolbarHeight + AppSpacing.xl,
            AppSpacing.lg,
            AppSpacing.xxl,
          ),
          physics: const BouncingScrollPhysics(),
          children: [
            _FadeInStaggered(
              index: 0,
              child: _SettingsGroup(
                title: l10n.settingsLanguage,
                icon: Icons.language_rounded,
                children: [
                  _OptionTile(
                    label: l10n.languageEnglish,
                    selected: preferences.language == AppLanguage.english,
                    onTap: () => notifier.setLanguage(AppLanguage.english),
                  ),
                  _OptionTile(
                    label: l10n.languageArabic,
                    selected: preferences.language == AppLanguage.arabic,
                    onTap: () => notifier.setLanguage(AppLanguage.arabic),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            _FadeInStaggered(
              index: 1,
              child: _SettingsGroup(
                title: l10n.settingsTheme,
                icon: Icons.palette_rounded,
                children: [
                  _OptionTile(
                    label: l10n.themeSystem,
                    selected: preferences.theme == AppThemePreference.system,
                    onTap: () => notifier.setTheme(AppThemePreference.system),
                  ),
                  _OptionTile(
                    label: l10n.themeLight,
                    selected: preferences.theme == AppThemePreference.light,
                    onTap: () => notifier.setTheme(AppThemePreference.light),
                  ),
                  _OptionTile(
                    label: l10n.themeDark,
                    selected: preferences.theme == AppThemePreference.dark,
                    onTap: () => notifier.setTheme(AppThemePreference.dark),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            _FadeInStaggered(
              index: 2,
              child: _SettingsGroup(
                title: l10n.settingsInfoTitle,
                icon: Icons.info_outline_rounded,
                children: [
                  ListTile(
                    title: Text(
                      l10n.settingsVersion,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: colorScheme.primary.withValues(alpha: 0.2)),
                      ),
                      child: Text(
                        "V 2.0.0",
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  _OptionTile(
                    label: l10n.settingsResetOnboarding,
                    selected: false,
                    onTap: () async {
                      final store = ref.read(sharedPreferencesProvider);
                      await store.setBool('preferences.onboarding_completed', false);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Row(
                              children: [
                                Icon(Icons.refresh_rounded, color: colorScheme.primary, size: 20),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    l10n.settingsResetOnboardingSuccess,
                                    style: const TextStyle(fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ],
                            ),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: colorScheme.surfaceContainerHighest,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            margin: const EdgeInsets.all(AppSpacing.lg),
                          ),
                        );
                      }
                    },
                  ),
                  _OptionTile(
                    label: l10n.settingsAdminPanel,
                    selected: false,
                    onTap: () => context.push(AppRoutes.admin),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 60),
            _FadeInStaggered(
              index: 3,
              child: Center(
                child: Opacity(
                  opacity: 0.6,
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: colorScheme.primary.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.eco_rounded, color: colorScheme.primary, size: 32),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10n.appName,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.primary,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "PREMIUM EDITION",
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colorScheme.onSurface.withValues(alpha: 0.5),
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsGroup extends StatelessWidget {
  const _SettingsGroup({required this.title, required this.icon, required this.children});

  final String title;
  final IconData icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, right: 8, bottom: 12),
          child: Row(
            children: [
              Icon(icon, size: 20, color: colorScheme.primary),
              const SizedBox(width: 12),
              Text(
                title.toUpperCase(),
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: colorScheme.shadow.withValues(alpha: 0.05),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
            border: Border.all(color: colorScheme.outline.withValues(alpha: 0.1)),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Column(
              children: [
                for (int i = 0; i < children.length; i++) ...[
                  children[i],
                  if (i < children.length - 1)
                    Divider(
                      height: 1,
                      indent: 20,
                      endIndent: 20,
                      color: colorScheme.outline.withValues(alpha: 0.05),
                    ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AnimatedPressable(
      onPressed: onTap,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        title: Text(
          label,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: selected ? FontWeight.bold : FontWeight.w500,
            color: selected ? colorScheme.primary : colorScheme.onSurface,
          ),
        ),
        trailing: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: selected
              ? Icon(Icons.check_circle_rounded, color: colorScheme.primary, key: const ValueKey('selected'))
              : Icon(Icons.chevron_right_rounded, color: colorScheme.onSurface.withValues(alpha: 0.3), key: const ValueKey('unselected')),
        ),
      ),
    );
  }
}

class _FadeInStaggered extends StatelessWidget {
  final Widget child;
  final int index;

  const _FadeInStaggered({
    required this.child,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutQuart,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 30 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: child,
          ),
        );
      },
      // Adding a simple delay based on index
      child: Padding(
        padding: EdgeInsets.only(top: index == 0 ? 0 : 0),
        child: child,
      ),
    );
  }
}
