import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/medicine.dart';
import '../../../core/preferences/app_preferences.dart';
import '../../../core/widgets/details/agricultural_details_scaffold.dart';

class MedicineDetailsPage extends ConsumerWidget {
  final Medicine medicine;

  const MedicineDetailsPage({super.key, required this.medicine});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final language = ref.watch(appPreferencesProvider).language;
    final isArabic = language == AppLanguage.arabic;
    
    final medicineName = isArabic ? medicine.genericNameAr : medicine.genericNameEn;
    final tradeName = isArabic ? medicine.tradeNameAr : medicine.tradeNameEn;
    
    return AgriculturalDetailsScaffold(
      title: medicineName,
      subtitle: tradeName != null ? (isArabic ? "الاسم التجاري: $tradeName" : "Trade Name: $tradeName") : null,
      imageUrl: medicine.imagePath,
      fallbackIcon: Icons.medication_rounded,
      heroTag: 'medicine_img_${medicine.id}',
      content: [
        if (medicine.description != null)
          DetailSection(
            title: isArabic ? "الوصف" : "Description",
            child: Text(
              medicine.description!,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
            ),
          ),

        DetailSection(
          title: isArabic ? "معلومات سريعة" : "Quick Info",
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              if (medicine.medicineType != null)
                DetailInfoChip(
                  label: isArabic ? "النوع: ${medicine.medicineType}" : "Type: ${medicine.medicineType}",
                  color: Colors.blue,
                  icon: Icons.category_rounded,
                ),
              if (medicine.concentration != null)
                DetailInfoChip(
                  label: isArabic ? "التركيز: ${medicine.concentration}" : "Conc: ${medicine.concentration}",
                  color: Colors.teal,
                  icon: Icons.opacity_rounded,
                ),
            ],
          ),
        ),

        if (medicine.activeIngredient != null)
          DetailSection(
            title: isArabic ? "المادة الفعالة" : "Active Ingredient",
            child: DetailInfoRow(icon: Icons.science_rounded, text: medicine.activeIngredient!),
          ),

        if (medicine.modeOfAction != null)
          DetailSection(
            title: isArabic ? "آلية التأثير" : "Mode of Action",
            child: DetailInfoRow(icon: Icons.bolt_rounded, text: medicine.modeOfAction!),
          ),

        if (medicine.targetPestsOrDiseases != null)
          DetailSection(
            title: isArabic ? "الآفات أو الأمراض المستهدفة" : "Target Pests/Diseases",
            child: DetailInfoRow(icon: Icons.track_changes_rounded, text: medicine.targetPestsOrDiseases!),
          ),

        if (medicine.applicationMethod != null)
          DetailSection(
            title: isArabic ? "طريقة الاستخدام" : "Application Method",
            child: DetailInfoRow(icon: Icons.handyman_rounded, text: medicine.applicationMethod!),
          ),

        if (medicine.dosageInformation != null)
          DetailSection(
            title: isArabic ? "معلومات الجرعة" : "Dosage Information",
            child: DetailInfoRow(icon: Icons.straighten_rounded, text: medicine.dosageInformation!),
          ),

        if (medicine.preHarvestInterval != null)
          DetailSection(
            title: isArabic ? "فترة الأمان قبل الحصاد (PHI)" : "Pre-Harvest Interval (PHI)",
            child: DetailInfoRow(icon: Icons.timer_rounded, text: medicine.preHarvestInterval!),
          ),

        if (medicine.safetyPrecautions != null)
          DetailSection(
            title: isArabic ? "احتياطات السلامة" : "Safety Precautions",
            child: DetailInfoRow(icon: Icons.gpp_maybe_rounded, text: medicine.safetyPrecautions!),
          ),
      ],
    );
  }
}
