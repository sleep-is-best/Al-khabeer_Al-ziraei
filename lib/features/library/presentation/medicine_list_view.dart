import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/library_providers.dart';
import '../../../core/preferences/app_preferences.dart';
import '../../../core/theme/app_metrics.dart';
import '../../../core/widgets/animated_pressable.dart';
import '../../../core/widgets/agricultural_card.dart';
import '../../../core/widgets/botanical_background.dart';
import 'medicine_details_page.dart';

class MedicineListView extends ConsumerWidget {
  const MedicineListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final medicinesAsync = ref.watch(medicineListProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isArabic = ref.watch(appPreferencesProvider).language == AppLanguage.arabic;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          isArabic ? 'الادوية و المبيدات' : 'Pesticides Library',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: BotanicalBackground(
        child: medicinesAsync.when(
          data: (medicines) => ListView.builder(
            padding: EdgeInsets.fromLTRB(
              16,
              MediaQuery.of(context).padding.top + 80,
              16,
              20
            ),
            physics: const BouncingScrollPhysics(),
            itemCount: medicines.length,
            itemBuilder: (context, index) {
              final med = medicines[index];
              return AgriculturalCard(
                index: index,
                title: isArabic ? (med.tradeNameAr ?? med.genericNameAr) : (med.tradeNameEn ?? med.genericNameEn),
                subtitle: med.activeIngredient,
                icon: Icons.medication_rounded,
                color: Colors.blue,
                heroTag: 'medicine_img_${med.id}',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MedicineDetailsPage(medicine: med)),
                  );
                },
                bottom: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (med.targetPestsOrDiseases != null)
                      Text(
                        med.targetPestsOrDiseases!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _InfoChip(
                          label: med.medicineType ?? (isArabic ? 'مبيد' : 'Medicine'),
                          icon: Icons.category_outlined,
                          color: Colors.blue,
                        ),
                        if (med.preHarvestInterval != null)
                          _InfoChip(
                            label: isArabic ? 'فترة الأمان: ${med.preHarvestInterval}' : 'PHI: ${med.preHarvestInterval}',
                            icon: Icons.timer_outlined,
                            color: Colors.orange,
                          ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
          loading: () => Center(child: CircularProgressIndicator(color: colorScheme.primary)),
          error: (err, stack) => Center(child: Text(isArabic ? 'حدث خطأ في تحميل البيانات' : 'Error loading data')),
        ),
      ),
    );
  }
}


class _InfoChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;

  const _InfoChip({required this.label, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.5),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
