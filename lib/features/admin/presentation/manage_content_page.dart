import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/botanical_background.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../library/providers/library_providers.dart';
import '../../../core/database/repositories/repository_providers.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routing/app_routes.dart';

class ManageContentPage extends ConsumerWidget {
  final String type; // 'plants', 'diseases', 'medicines'
  const ManageContentPage({super.key, required this.type});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    
    String title = '';
    AsyncValue<List<dynamic>> provider;
    
    switch (type) {
      case 'plants':
        title = l10n.adminPlants;
        provider = ref.watch(plantListProvider);
        break;
      case 'diseases':
        title = l10n.adminDiseases;
        provider = ref.watch(diseaseListProvider);
        break;
      case 'medicines':
        title = l10n.adminAddMedication;
        provider = ref.watch(medicineListProvider);
        break;
      default:
        title = 'Manage';
        provider = const AsyncValue.data([]);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.forestGreen)),
        backgroundColor: Colors.transparent,
      ),
      body: BotanicalBackground(
        child: provider.when(
          data: (items) => ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: ListTile(
                  title: Text(item.nameAr ?? item.genericNameAr ?? ''),
                  subtitle: Text(item.nameEn ?? item.genericNameEn ?? ''),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () => _confirmDelete(context, ref, item),
                  ),
                  onTap: () {
                    if (type == 'diseases') {
                      context.push('/admin/disease-details/${item.id}');
                    }
                  },
                ),
              );
            },
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Error: $e')),
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, WidgetRef ref, dynamic item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد الحذف'),
        content: Text('هل أنت متأكد من حذف "${item.nameAr ?? item.genericNameAr}"؟'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await _deleteItem(ref, item.id);
            },
            child: const Text('حذف', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteItem(WidgetRef ref, String id) async {
    switch (type) {
      case 'plants':
        await ref.read(plantRepositoryProvider).deletePlant(id);
        ref.invalidate(plantListProvider);
        break;
      case 'diseases':
        await ref.read(diseaseRepositoryProvider).deleteDisease(id);
        ref.invalidate(diseaseListProvider);
        break;
      case 'medicines':
        await ref.read(medicineRepositoryProvider).deleteMedicine(id);
        ref.invalidate(medicineListProvider);
        break;
    }
  }
}
