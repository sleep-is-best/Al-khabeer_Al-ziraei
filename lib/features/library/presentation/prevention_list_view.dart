import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/library_providers.dart';
import '../../../core/preferences/app_preferences.dart';
import '../../../core/theme/app_metrics.dart';
import '../../../core/widgets/animated_pressable.dart';

import '../../../core/widgets/agricultural_card.dart';
import '../../../core/widgets/botanical_background.dart';
import 'prevention_details_page.dart';

class PreventionListView extends ConsumerWidget {
  const PreventionListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preventionAsync = ref.watch(preventionListProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isArabic = ref.watch(appPreferencesProvider).language == AppLanguage.arabic;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          isArabic ? 'طرق الوقاية' : 'Prevention Methods',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: BotanicalBackground(
        child: preventionAsync.when(
          data: (methods) => ListView.builder(
            padding: EdgeInsets.fromLTRB(
              16,
              MediaQuery.of(context).padding.top + 80,
              16,
              20
            ),
            physics: const BouncingScrollPhysics(),
            itemCount: methods.length,
            itemBuilder: (context, index) {
              final method = methods[index];
              return AgriculturalCard(
                index: index,
                title: isArabic ? method.nameAr : method.nameEn,
                subtitle: method.preventionType ?? (isArabic ? 'وقاية' : 'Prevention'),
                imagePath: method.imagePath,
                icon: Icons.shield_rounded,
                color: Colors.teal,
                heroTag: 'prevention_img_${method.id}',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PreventionDetailsPage(preventionId: method.id),
                    ),
                  );
                },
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
