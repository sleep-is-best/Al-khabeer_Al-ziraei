import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/preferences/app_preferences.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/widgets/botanical_background.dart';
import '../../../core/widgets/animated_pressable.dart';
import '../../../l10n/generated/app_localizations.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final List<OnboardingItem> items = [
      OnboardingItem(
        title: l10n.onboardingWelcomeTitle,
        description: l10n.onboardingWelcomeBody,
        icon: Icons.eco_rounded,
        color: colorScheme.primary,
      ),
      OnboardingItem(
        title: l10n.onboardingDiagnoseTitle,
        description: l10n.onboardingDiagnoseBody,
        icon: Icons.document_scanner_rounded,
        color: colorScheme.secondary,
      ),
      OnboardingItem(
        title: l10n.onboardingAssistantTitle,
        description: l10n.onboardingAssistantBody,
        icon: Icons.chat_rounded,
        color: colorScheme.tertiary,
      ),
      OnboardingItem(
        title: l10n.onboardingLibraryTitle,
        description: l10n.onboardingLibraryBody,
        icon: Icons.menu_book_rounded,
        color: colorScheme.primary,
      ),
    ];

    return Scaffold(
      body: BotanicalBackground(
        child: Stack(
          children: [
            PageView.builder(
              controller: _controller,
              onPageChanged: (index) => setState(() => _currentPage = index),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _AnimatedOnboardingIcon(item: item),
                      const SizedBox(height: 60),
                      _FadeInDelayed(
                        delay: const Duration(milliseconds: 200),
                        child: Text(
                          item.title,
                          style: theme.textTheme.displaySmall?.copyWith(
                            color: colorScheme.onSurface,
                            fontWeight: FontWeight.bold,
                            letterSpacing: -0.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 24),
                      _FadeInDelayed(
                        delay: const Duration(milliseconds: 400),
                        child: Text(
                          item.description,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: colorScheme.onSurface.withValues(alpha: 0.7),
                            height: 1.6,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            // Footer
            Positioned(
              bottom: 60,
              left: 40,
              right: 40,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      items.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: _currentPage == index ? 24 : 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? colorScheme.primary
                              : colorScheme.primary.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: _currentPage == items.length - 1
                        ? AnimatedPressable(
                            onPressed: () {
                              ref.read(appPreferencesProvider.notifier).completeOnboarding();
                              context.go(AppRoutes.home);
                            },
                            child: Container(
                              width: double.infinity,
                              height: 56,
                              decoration: BoxDecoration(
                                color: colorScheme.primary,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: colorScheme.primary.withValues(alpha: 0.3),
                                    blurRadius: 12,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                l10n.onboardingActionStart,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                onPressed: () {
                                  ref.read(appPreferencesProvider.notifier).completeOnboarding();
                                  context.go(AppRoutes.home);
                                },
                                child: Text(
                                  l10n.onboardingActionSkip,
                                  style: TextStyle(
                                    color: colorScheme.onSurface.withValues(alpha: 0.5),
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              AnimatedPressable(
                                onPressed: () {
                                  _controller.nextPage(
                                    duration: const Duration(milliseconds: 600),
                                    curve: Curves.easeInOutQuart,
                                  );
                                },
                                child: Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: colorScheme.primary,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: colorScheme.primary.withValues(alpha: 0.3),
                                        blurRadius: 8,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ],
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedOnboardingIcon extends StatefulWidget {
  final OnboardingItem item;
  const _AnimatedOnboardingIcon({required this.item});

  @override
  State<_AnimatedOnboardingIcon> createState() => _AnimatedOnboardingIconState();
}

class _AnimatedOnboardingIconState extends State<_AnimatedOnboardingIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, 15 * _controller.value),
          child: Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: widget.item.color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: widget.item.color.withValues(alpha: 0.05),
                  blurRadius: 40,
                  spreadRadius: 10,
                ),
              ],
            ),
            child: Icon(
              widget.item.icon,
              size: 100,
              color: widget.item.color,
            ),
          ),
        );
      },
    );
  }
}

class _FadeInDelayed extends StatelessWidget {
  final Widget child;
  final Duration delay;

  const _FadeInDelayed({
    required this.child,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

class OnboardingItem {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  OnboardingItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}
