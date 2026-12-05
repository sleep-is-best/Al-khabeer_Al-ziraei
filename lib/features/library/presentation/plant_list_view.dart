import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/library_providers.dart';
import '../../../core/preferences/app_preferences.dart';
import '../../../core/theme/app_metrics.dart';
import '../../../core/widgets/animated_pressable.dart';

import '../../../core/widgets/agricultural_card.dart';
import '../../../core/widgets/botanical_background.dart';
import 'plant_details_page.dart';

class PlantListView extends ConsumerWidget {
  const PlantListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plantsAsync = ref.watch(plantListProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isArabic = ref.watch(appPreferencesProvider).language == AppLanguage.arabic;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          isArabic ? 'النباتات' : 'Plants',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: BotanicalBackground(
        child: plantsAsync.when(
          data: (plants) => ListView.builder(
            padding: EdgeInsets.fromLTRB(
              16,
              MediaQuery.of(context).padding.top + 80,
              16,
              20
            ),
            physics: const BouncingScrollPhysics(),
            itemCount: plants.length,
            itemBuilder: (context, index) {
              final plant = plants[index];
              return AgriculturalCard(
                index: index,
                title: isArabic ? plant.nameAr : plant.nameEn,
                subtitle: plant.scientificName,
                imagePath: plant.imagePath,
                icon: Icons.spa_rounded,
                heroTag: 'plant_img_${plant.id}',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PlantDetailsPage(plant: plant),
                    ),
                  );
                },
                bottom: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        isArabic ? "معلومات نباتية" : "Botanical Info",
                        style: TextStyle(
                          color: colorScheme.primary,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(Icons.circle, size: 4, color: colorScheme.onSurface.withValues(alpha: 0.1)),
                    const SizedBox(width: 8),
                    Text(
                      isArabic ? "أصناف محلية" : "Local Species",
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.4),
                        fontSize: 11,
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
}
