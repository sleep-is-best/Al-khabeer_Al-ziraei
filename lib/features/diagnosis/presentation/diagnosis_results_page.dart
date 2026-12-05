import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/diagnosis_history.dart';
import '../../../core/widgets/animated_pressable.dart';
import '../../../core/widgets/details/agricultural_details_scaffold.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../core/database/repositories/repository_providers.dart';
import '../../../core/preferences/app_preferences.dart';
import '../../library/presentation/disease_details_page.dart';

class DiagnosisResultsPage extends ConsumerWidget {
  final DiagnosisSession session;

  const DiagnosisResultsPage({super.key, required this.session});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isArabic = ref.watch(appPreferencesProvider).language == AppLanguage.arabic;
    final topPrediction = session.predictions.isNotEmpty ? session.predictions.first : null;

    return AgriculturalDetailsScaffold(
      title: l10n.navDiagnose,
      imageUrl: session.imagePath,
      imageFile: File(session.imagePath),
      heroTag: 'history_img_${session.id}',
      subtitle: topPrediction?.diseaseName ?? (isArabic ? 'صحي / غير معروف' : 'Healthy / Unknown'),
      subtitleWidget: _ConfidenceBadge(confidence: topPrediction?.confidence ?? 0),
      content: [
        DetailSection(
          title: l10n.resultsTitle,
          trailing: Text(
            l10n.formatDate(session.createdAt),
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.5),
              fontWeight: FontWeight.bold,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.resultsAnalysis(topPrediction?.diseaseName ?? '...'),
                style: theme.textTheme.bodyLarge?.copyWith(
                  height: 1.6, 
                  color: colorScheme.onSurface.withValues(alpha: 0.8),
                ),
              ),
              if (topPrediction?.diseaseId != null) ...[
                const SizedBox(height: 24),
                AnimatedPressable(
                  onPressed: () async {
                    final disease = await ref.read(diseaseRepositoryProvider).getDiseaseById(topPrediction!.diseaseId!);
                    if (disease != null && context.mounted) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => DiseaseDetailsPage(disease: disease)),
                      );
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [colorScheme.primary, colorScheme.primary.withValues(alpha: 0.8)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: colorScheme.primary.withValues(alpha: 0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.menu_book_rounded, color: Colors.white, size: 20),
                        const SizedBox(width: 12),
                        Text(
                          isArabic ? "عرض التفاصيل والعلاج" : "View Details & Treatment",
                          style: const TextStyle(
                            color: Colors.white, 
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        DetailSection(
          title: l10n.resultsActionsTitle,
          child: Column(
            children: [
              _ActionItem(
                icon: Icons.water_drop_rounded,
                title: l10n.resultsActionWaterTitle,
                subtitle: l10n.resultsActionWaterBody,
                color: Colors.blue,
              ),
              _ActionItem(
                icon: Icons.wb_sunny_rounded,
                title: l10n.resultsActionSunTitle,
                subtitle: l10n.resultsActionSunBody,
                color: Colors.orange,
              ),
              _ActionItem(
                icon: Icons.health_and_safety_rounded,
                title: l10n.resultsActionSafetyTitle,
                subtitle: l10n.resultsActionSafetyBody,
                color: colorScheme.primary,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        AnimatedPressable(
          onPressed: () => Navigator.pop(context),
          child: Container(
            width: double.infinity,
            height: 64,
            decoration: BoxDecoration(
              color: colorScheme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: colorScheme.primary.withValues(alpha: 0.15)),
            ),
            alignment: Alignment.center,
            child: Text(
              l10n.resultsBack,
              style: TextStyle(
                color: colorScheme.primary, 
                fontWeight: FontWeight.bold, 
                fontSize: 16,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ConfidenceBadge extends StatelessWidget {
  final double confidence;
  const _ConfidenceBadge({required this.confidence});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final percentage = (confidence * 100).toStringAsFixed(1);
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.verified_rounded, color: Colors.white, size: 16),
          const SizedBox(width: 8),
          Text(
            l10n.resultsConfidence(percentage),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  const _ActionItem({required this.icon, required this.title, required this.subtitle, required this.color});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.5, 
                    color: colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FadeInStaggered extends StatelessWidget {
  final Widget child;
  final int index;

  const _FadeInStaggered({required this.child, required this.index});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 600 + (index * 100)),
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
