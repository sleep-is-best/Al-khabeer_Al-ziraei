import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/repositories/repository_providers.dart';
import '../../../core/models/disease.dart';
import '../../../core/models/disease_components.dart';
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
  
  Future<void> _linkTreatment(String treatmentId) async {
    await ref.read(treatmentRepositoryProvider).linkTreatmentToDisease(widget.diseaseId, treatmentId);
    setState(() {});
  }

  Future<void> _linkTreatments(List<String> treatmentIds) async {
    final repo = ref.read(treatmentRepositoryProvider);
    for (final id in treatmentIds) {
      await repo.linkTreatmentToDisease(widget.diseaseId, id);
    }
    setState(() {});
  }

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
    await ref.read(symptomRepositoryProvider).linkSymptomToDisease(widget.diseaseId, symptomId);
    setState(() {});
  }

  Future<void> _linkSymptoms(List<String> symptomIds) async {
    final repo = ref.read(symptomRepositoryProvider);
    for (final id in symptomIds) {
      await repo.linkSymptomToDisease(widget.diseaseId, id);
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final diseaseRepo = ref.watch(diseaseRepositoryProvider);
    final treatmentRepo = ref.watch(treatmentRepositoryProvider);
    final preventionRepo = ref.watch(preventionRepositoryProvider);
    final symptomRepo = ref.watch(symptomRepositoryProvider);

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
                  
                  _buildSectionHeader(l10n.adminTreatments, () => _showMultiPicker<Treatment>(
                    context, 
                    l10n.adminTreatments, 
                    ref.watch(treatmentListProvider).value ?? [],
                    (items) => _linkTreatments(items),
                  )),
                  FutureBuilder<List<Treatment>>(
                    future: diseaseRepo.getTreatmentsForDisease(widget.diseaseId),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) return const SizedBox();
                      return Column(
                        children: snapshot.data!.map((t) => ListTile(
                          title: Text(t.nameAr),
                          trailing: const Icon(Icons.check_circle, color: AppColors.botanicalGreen),
                        )).toList(),
                      );
                    },
                  ),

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
                  _buildSectionHeader(l10n.adminSymptoms, () => _showMultiPicker<Symptom>(
                    context, 
                    l10n.adminSymptoms,
                    ref.watch(symptomListProvider).value ?? [],
                    (items) => _linkSymptoms(items),
                  )),
                  FutureBuilder<List<Symptom>>(
                    future: diseaseRepo.getSymptomsForDisease(widget.diseaseId),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) return const SizedBox();
                      return Column(
                        children: snapshot.data!.map((s) => ListTile(
                          title: Text(s.nameAr),
                          trailing: const Icon(Icons.check_circle, color: AppColors.botanicalGreen),
                        )).toList(),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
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
        labelBuilder: (item) => (item as dynamic).nameAr,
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
