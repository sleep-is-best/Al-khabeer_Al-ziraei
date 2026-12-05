import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/library_providers.dart';
import '../../../core/models/disease.dart';
import '../../../core/models/disease_components.dart';
import '../../../core/models/medicine.dart';
import '../../../core/models/plant.dart';
import '../../../core/preferences/app_preferences.dart';
import '../../../core/widgets/agricultural_card.dart';
import '../../../core/widgets/details/agricultural_details_scaffold.dart';
import 'medicine_details_page.dart';
import 'plant_details_page.dart';
import 'prevention_details_page.dart';

class DiseaseDetailsPage extends ConsumerWidget {
  final Disease disease;

  const DiseaseDetailsPage({super.key, required this.disease});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final language = ref.watch(appPreferencesProvider).language;
    final isArabic = language == AppLanguage.arabic;
    
    final medicinesAsync = ref.watch(diseaseMedicinesProvider(disease.id));
    final preventionAsync = ref.watch(diseasePreventionProvider(disease.id));
    final affectedPlantsAsync = ref.watch(affectedPlantsProvider(disease.id));

    return AgriculturalDetailsScaffold(
      title: isArabic ? disease.nameAr : disease.nameEn,
      subtitle: disease.scientificName,
      imageUrl: disease.primaryImagePath,
      fallbackIcon: Icons.bug_report_rounded,
      heroTag: 'disease_img_${disease.id}',
      content: [
        if (disease.description != null)
          DetailSection(
            title: isArabic ? "الوصف" : "Description",
            child: Text(
              disease.description!,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
            ),
          ),

        DetailSection(
          title: isArabic ? "معلومات إضافية" : "Additional Information",
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              if (disease.severityLevel != null)
                DetailInfoChip(
                  label: isArabic ? "الخطورة: ${disease.severityLevel}" : "Severity: ${disease.severityLevel}",
                  color: Colors.orange,
                  icon: Icons.warning_amber_rounded,
                ),
              if (disease.diseaseCategory != null)
                DetailInfoChip(
                  label: isArabic ? "الفئة: ${disease.diseaseCategory}" : "Category: ${disease.diseaseCategory}",
                  color: Colors.blue,
                  icon: Icons.category_rounded,
                ),
            ],
          ),
        ),
        
        if (disease.diseaseDevelopment != null)
          DetailSection(
            title: isArabic ? "تطور المرض" : "Disease Development",
            child: DetailInfoRow(icon: Icons.trending_up_rounded, text: disease.diseaseDevelopment!),
          ),

        if (disease.favorableConditions != null)
          DetailSection(
            title: isArabic ? "الظروف الملائمة" : "Favorable Conditions",
            child: DetailInfoRow(icon: Icons.wb_sunny_rounded, text: disease.favorableConditions!),
          ),

        if (disease.symptomsDescription != null)
          DetailSection(
            title: isArabic ? "الأعراض" : "Symptoms",
            child: DetailInfoRow(icon: Icons.visibility_rounded, text: disease.symptomsDescription!),
          ),

        if (disease.causesDescription != null)
          DetailSection(
            title: isArabic ? "الأسباب" : "Causes",
            child: DetailInfoRow(icon: Icons.info_outline_rounded, text: disease.causesDescription!),
          ),

        // Affected Plants
        _buildAsyncSection<Plant>(
          context,
          title: isArabic ? "المحاصيل المتأثرة" : "Affected Plants",
          asyncValue: affectedPlantsAsync,
          isArabic: isArabic,
          itemBuilder: (plant, index) => AgriculturalCard(
            index: index,
            title: isArabic ? plant.nameAr : plant.nameEn,
            subtitle: plant.scientificName,
            imagePath: plant.imagePath,
            icon: Icons.spa_rounded,
            color: Colors.green,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PlantDetailsPage(plant: plant)),
            ),
          ),
        ),

        // Prevention
        _buildAsyncSection<PreventionMethod>(
          context,
          title: isArabic ? "طرق الوقاية" : "Prevention",
          asyncValue: preventionAsync,
          isArabic: isArabic,
          itemBuilder: (method, index) => AgriculturalCard(
            index: index,
            title: isArabic ? method.nameAr : method.nameEn,
            subtitle: method.preventionType,
            imagePath: method.imagePath,
            icon: Icons.shield_rounded,
            color: Colors.teal,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PreventionDetailsPage(preventionId: method.id),
              ),
            ),
          ),
        ),

        // Related Pesticides
        _buildAsyncSection<Medicine>(
          context,
          title: isArabic ? "المبيدات المرتبطة" : "Related Pesticides",
          asyncValue: medicinesAsync,
          isArabic: isArabic,
          itemBuilder: (medicine, index) => AgriculturalCard(
            index: index,
            title: isArabic ? (medicine.tradeNameAr ?? medicine.genericNameAr) : (medicine.tradeNameEn ?? medicine.genericNameEn),
            subtitle: isArabic ? "المادة الفعالة: ${medicine.activeIngredient ?? medicine.genericNameAr}" : "Active Ingredient: ${medicine.activeIngredient ?? medicine.genericNameEn}",
            imagePath: medicine.imagePath,
            icon: Icons.medication_rounded,
            color: Colors.blue,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MedicineDetailsPage(medicine: medicine)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAsyncSection<T>(
    BuildContext context, {
    required String title,
    required AsyncValue<List<T>> asyncValue,
    required bool isArabic,
    required Widget Function(T, int) itemBuilder,
  }) {
    return asyncValue.when(
      data: (items) {
        if (items.isEmpty) return const SizedBox.shrink();
        return DetailSection(
          title: title,
          child: ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            itemBuilder: (context, index) => itemBuilder(items[index], index),
          ),
        );
      },
      loading: () => const Center(child: Padding(
        padding: EdgeInsets.all(20.0),
        child: CircularProgressIndicator(),
      )),
      error: (err, stack) => Text('Error: $err'),
    );
  }
}
