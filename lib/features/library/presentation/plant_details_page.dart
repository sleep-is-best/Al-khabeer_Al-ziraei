import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/plant.dart';
import '../../../core/preferences/app_preferences.dart';
import '../providers/library_providers.dart';
import '../../../core/widgets/agricultural_card.dart';
import '../../../core/widgets/details/agricultural_details_scaffold.dart';
import 'disease_details_page.dart';

class PlantDetailsPage extends ConsumerWidget {
  final Plant plant;

  const PlantDetailsPage({super.key, required this.plant});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final language = ref.watch(appPreferencesProvider).language;
    final isArabic = language == AppLanguage.arabic;
    final diseasesAsync = ref.watch(diseasesByPlantProvider(plant.id));
    
    return AgriculturalDetailsScaffold(
      title: isArabic ? plant.nameAr : plant.nameEn,
      subtitle: plant.scientificName,
      imageUrl: plant.imagePath,
      fallbackIcon: Icons.spa_rounded,
      heroTag: 'plant_img_${plant.id}',
      content: [
        if (plant.description != null)
          DetailSection(
            title: isArabic ? "الوصف النباتي" : "Botanical Description",
            child: Text(
              plant.description!,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
            ),
          ),
        
        if (plant.plantFamily != null)
          DetailSection(
            title: isArabic ? "الفصيلة النباتية" : "Plant Family",
            child: DetailInfoRow(icon: Icons.account_tree_rounded, text: plant.plantFamily!),
          ),

        if (plant.suitableClimate != null)
          DetailSection(
            title: isArabic ? "المناخ المناسب" : "Suitable Climate",
            child: DetailInfoRow(icon: Icons.wb_sunny_rounded, text: plant.suitableClimate!),
          ),

        if (plant.suitableSoil != null)
          DetailSection(
            title: isArabic ? "التربة المناسبة" : "Suitable Soil",
            child: DetailInfoRow(icon: Icons.terrain_rounded, text: plant.suitableSoil!),
          ),

        if (plant.irrigationRequirements != null)
          DetailSection(
            title: isArabic ? "احتياجات الري" : "Irrigation",
            child: DetailInfoRow(icon: Icons.water_drop_rounded, text: plant.irrigationRequirements!),
          ),

        DetailSection(
          title: isArabic ? "الأمراض الشائعة" : "Common Diseases",
          child: diseasesAsync.when(
            data: (diseases) => diseases.isEmpty
              ? Text(
                  isArabic ? "لا توجد أمراض مسجلة لهذا النبات حالياً." : "No diseases recorded for this plant yet.",
                  style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                )
              : ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: diseases.length,
                  itemBuilder: (context, index) {
                    final disease = diseases[index];
                    return AgriculturalCard(
                      index: index,
                      title: isArabic ? disease.nameAr : disease.nameEn,
                      subtitle: disease.severityLevel,
                      imagePath: disease.primaryImagePath,
                      icon: Icons.bug_report_rounded,
                      color: Colors.red,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DiseaseDetailsPage(disease: disease),
                          ),
                        );
                      },
                    );
                  },
                ),
            loading: () => const Center(child: Padding(
              padding: EdgeInsets.all(20.0),
              child: CircularProgressIndicator(),
            )),
            error: (err, stack) => Text('Error: $err'),
          ),
        ),
      ],
    );
  }
}
