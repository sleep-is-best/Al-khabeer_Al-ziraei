import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/library_providers.dart';
import '../../../core/preferences/app_preferences.dart';
import '../../../core/widgets/details/agricultural_details_scaffold.dart';

class PreventionDetailsPage extends ConsumerWidget {
  final String preventionId;

  const PreventionDetailsPage({super.key, required this.preventionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final preventionAsync = ref.watch(preventionMethodProvider(preventionId));
    final isArabic = ref.watch(appPreferencesProvider).language == AppLanguage.arabic;

    return preventionAsync.when(
      data: (prevention) {
        if (prevention == null) {
          return Scaffold(body: Center(child: Text(isArabic ? 'لم يتم العثور على البيانات' : 'Data not found')));
        }
        return AgriculturalDetailsScaffold(
          title: isArabic ? prevention.nameAr : prevention.nameEn,
          subtitle: prevention.preventionType,
          imageUrl: prevention.imagePath,
          fallbackIcon: Icons.shield_rounded,
          heroTag: 'prevention_img_$preventionId',
          content: [
            if (prevention.description != null)
              DetailSection(
                title: isArabic ? 'الوصف' : 'Description',
                child: Text(
                  prevention.description!,
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
                ),
              ),
            
            if (prevention.implementationSteps != null)
              DetailSection(
                title: isArabic ? 'خطوات التنفيذ' : 'Implementation Steps',
                child: DetailInfoRow(icon: Icons.list_rounded, text: prevention.implementationSteps!),
              ),

            if (prevention.recommendedTiming != null)
              DetailSection(
                title: isArabic ? 'التوقيت الموصى به' : 'Recommended Timing',
                child: DetailInfoRow(icon: Icons.timer_rounded, text: prevention.recommendedTiming!),
              ),

            if (prevention.frequency != null)
              DetailSection(
                title: isArabic ? 'التكرار' : 'Frequency',
                child: DetailInfoRow(icon: Icons.repeat_rounded, text: prevention.frequency!),
              ),

            if (prevention.precautions != null)
              DetailSection(
                title: isArabic ? 'الاحتياطات' : 'Precautions',
                child: DetailInfoRow(icon: Icons.warning_amber_rounded, text: prevention.precautions!),
              ),
          ],
        );
      },
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (err, stack) => Scaffold(body: Center(child: Text('Error: $err'))),
    );
  }
}
