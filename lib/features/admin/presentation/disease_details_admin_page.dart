import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/repositories/repository_providers.dart';
import '../../../core/models/disease.dart';
import '../../../core/models/disease_components.dart';
import '../../../core/models/medicine.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/botanical_background.dart';
import '../../../core/widgets/animated_pressable.dart';
import '../../library/providers/library_providers.dart';
import '../providers/admin_providers.dart';
import 'widgets/multi_select_dialog.dart';

class DiseaseDetailsAdminPage extends ConsumerStatefulWidget {
  final String diseaseId;
  const DiseaseDetailsAdminPage({super.key, required this.diseaseId});

  @override
  ConsumerState<DiseaseDetailsAdminPage> createState() => _DiseaseDetailsAdminPageState();
}

class _DiseaseDetailsAdminPageState extends ConsumerState<DiseaseDetailsAdminPage> {
  
  Future<void> _linkPrevention(String preventionId) async {
    await ref.read(preventionRepositoryProvider).linkPreventionToDisease(widget.diseaseId, preventionId);
    setState(() {});
  }

  Future<void> _linkPreventions(List<String> preventionIds) async {
    final repo = ref.read(preventionRepositoryProvider);
    for (final id in preventionIds) {
      await repo.linkPreventionToDisease(widget.diseaseId, id);
    }
    setState(() {});
  }

  Future<void> _linkSymptom(String symptomId) async {
    // Legacy mapping: Symptoms are now in symptoms_description field of Disease
    setState(() {});
  }

  Future<void> _linkSymptoms(List<String> symptomIds) async {
    // Legacy mapping: Symptoms are now in symptoms_description field of Disease
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final diseaseRepo = ref.watch(diseaseRepositoryProvider);
    final preventionRepo = ref.watch(preventionRepositoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.adminManageDiseaseDetails, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.forestGreen)),
        backgroundColor: Colors.transparent,
      ),
      body: BotanicalBackground(
        child: FutureBuilder<Disease?>(
          future: diseaseRepo.getDiseaseById(widget.diseaseId),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
            final disease = snapshot.data!;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(disease.nameAr, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.forestGreen)),
                  const SizedBox(height: 20),
                  
                  const SizedBox(height: 30),
                  _buildSectionHeader(l10n.adminPrevention, () => _showMultiPicker<PreventionMethod>(
                    context, 
                    l10n.adminPrevention,
                    ref.watch(preventionListProvider).value ?? [],
                    (items) => _linkPreventions(items),
                  )),
                  FutureBuilder<List<PreventionMethod>>(
                    future: diseaseRepo.getPreventionMethodsForDisease(widget.diseaseId),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) return const SizedBox();
                      return Column(
                        children: snapshot.data!.map((p) => ListTile(
                          title: Text(p.nameAr),
                          trailing: const Icon(Icons.check_circle, color: AppColors.botanicalGreen),
                        )).toList(),
                      );
                    },
                  ),

                  const SizedBox(height: 30),
                  _buildSectionHeader(l10n.adminMedications, () => _showMultiPicker<Medicine>(
                    context,
                    l10n.adminMedications,
                    ref.watch(medicineListProvider).value ?? [],
                    (items) => _linkMedicines(items),
                  )),
                  FutureBuilder<List<Medicine>>(
                    future: diseaseRepo.getMedicinesForDisease(widget.diseaseId),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) return const SizedBox();
                      return Column(
                        children: snapshot.data!.map((m) => ListTile(
                          title: Text(m.genericNameAr),
                          trailing: const Icon(Icons.check_circle, color: AppColors.botanicalGreen),
                        )).toList(),
                      );
                    },
                  ),

                  const SizedBox(height: 30),
                  _buildSectionHeader(l10n.adminSymptoms, () => {}),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(disease.symptomsDescription ?? '', style: const TextStyle(fontSize: 16)),
                  ),

                  const SizedBox(height: 30),
                  _buildSectionHeader(l10n.adminAffectedParts, () => {}),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(disease.causesDescription ?? '', style: const TextStyle(fontSize: 16)),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _linkMedicines(List<String> medicineIds) async {
    final repo = ref.read(medicineRepositoryProvider);
    for (final id in medicineIds) {
      await repo.linkMedicineToDisease(widget.diseaseId, id);
    }
    setState(() {});
  }

  Widget _buildSectionHeader(String title, VoidCallback onAdd) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.forestGreen)),
        IconButton(onPressed: onAdd, icon: const Icon(Icons.add_link, color: AppColors.botanicalGreen)),
      ],
    );
  }

  void _showMultiPicker<T>(BuildContext context, String title, List<T> items, Function(List<String>) onSelect) async {
    final result = await showDialog<List<String>>(
      context: context,
      builder: (context) => MultiSelectDialog<T>(
        title: title,
        items: items,
        initialSelectedIds: [],
        labelBuilder: (item) {
          if (item is Medicine) return item.genericNameAr;
          return (item as dynamic).nameAr;
        },
        idBuilder: (item) => (item as dynamic).id,
      ),
    );
    if (result != null && result.isNotEmpty) {
      onSelect(result);
    }
  }

  void _showPicker<T>(BuildContext context, String title, Future<List<T>> future, Function(dynamic) onSelect) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Expanded(
              child: FutureBuilder<List<T>>(
                future: future,
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                  return ListView.builder(
                    itemCount: snapshot.data!.length,
                    itemBuilder: (context, index) {
                      final item = snapshot.data![index];
                      return ListTile(
                        title: Text((item as dynamic).nameAr),
                        onTap: () {
                          onSelect(item);
                          Navigator.pop(context);
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
