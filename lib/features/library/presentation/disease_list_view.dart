import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/library_providers.dart';
import '../../../core/preferences/app_preferences.dart';
import '../../../core/theme/app_metrics.dart';
import '../../../core/widgets/animated_pressable.dart';
import '../../../core/widgets/agricultural_card.dart';
import '../../../core/widgets/botanical_background.dart';
import 'disease_details_page.dart';

class DiseaseListView extends ConsumerWidget {
  const DiseaseListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final diseasesAsync = ref.watch(diseaseListProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isArabic = ref.watch(appPreferencesProvider).language == AppLanguage.arabic;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          isArabic ? 'الأمراض' : 'Diseases',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: BotanicalBackground(
        child: diseasesAsync.when(
          data: (diseases) => ListView.builder(
            padding: EdgeInsets.fromLTRB(
              16,
              MediaQuery.of(context).padding.top + 80,
              16,
              20
            ),
            physics: const BouncingScrollPhysics(),
            itemCount: diseases.length,
            itemBuilder: (context, index) {
              final disease = diseases[index];
              return AgriculturalCard(
                index: index,
                title: isArabic ? disease.nameAr : disease.nameEn,
                subtitle: disease.scientificName,
                imagePath: disease.primaryImagePath,
                icon: Icons.bug_report_rounded,
                color: Colors.red,
                heroTag: 'disease_img_${disease.id}',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DiseaseDetailsPage(disease: disease),
                    ),
                  );
                },
                bottom: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: _getSeverityColor(disease.severityLevel).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        disease.severityLevel ?? (isArabic ? 'غير معروف' : 'Unknown'),
                        style: TextStyle(
                          color: _getSeverityColor(disease.severityLevel),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          loading: () => Center(child: CircularProgressIndicator(color: colorScheme.primary)),
          error: (err, stack) => Center(child: Text('Error: $err')),
        ),
      ),
    );
  }

  Color _getSeverityColor(String? severity) {
    switch (severity?.toLowerCase()) {
      case 'critical': return Colors.red;
      case 'high': return Colors.orange;
      case 'moderate': return Colors.blue;
      default: return Colors.grey;
    }
  }
}
