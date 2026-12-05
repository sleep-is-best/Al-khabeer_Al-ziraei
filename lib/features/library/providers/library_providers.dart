import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/repositories/repository_providers.dart';
import '../../../core/models/plant.dart';
import '../../../core/models/disease.dart';
import '../../../core/models/disease_components.dart';
import '../../../core/models/medicine.dart';

final plantListProvider = FutureProvider<List<Plant>>((ref) async {
  final repo = ref.watch(plantRepositoryProvider);
  return repo.getAllPlants();
});

final diseaseListProvider = FutureProvider<List<Disease>>((ref) async {
  final repo = ref.watch(diseaseRepositoryProvider);
  return repo.getAllDiseases();
});

final symptomListProvider = FutureProvider<List<Symptom>>((ref) async {
  final repo = ref.watch(symptomRepositoryProvider);
  return repo.getAllSymptoms();
});

final treatmentListProvider = FutureProvider<List<Treatment>>((ref) async {
  final repo = ref.watch(treatmentRepositoryProvider);
  return repo.getAllTreatments();
});

final preventionListProvider = FutureProvider<List<PreventionMethod>>((ref) async {
  final repo = ref.watch(preventionRepositoryProvider);
  return repo.getAllPreventionMethods();
});

final preventionMethodProvider = FutureProvider.family<PreventionMethod?, String>((ref, id) async {
  final repo = ref.watch(preventionRepositoryProvider);
  return repo.getPreventionById(id);
});

final medicineListProvider = FutureProvider<List<Medicine>>((ref) async {
  final repo = ref.watch(medicineRepositoryProvider);
  return repo.getAllMedicines();
});

final diseasesByPlantProvider = FutureProvider.family<List<Disease>, String>((ref, plantId) async {
  final repo = ref.watch(diseaseRepositoryProvider);
  return repo.getDiseasesByPlantId(plantId);
});

final diseaseCausesProvider = FutureProvider.family<List<DiseaseCause>, String>((ref, diseaseId) async {
  final repo = ref.watch(diseaseRepositoryProvider);
  return repo.getCausesForDisease(diseaseId);
});

final diseaseSymptomsProvider = FutureProvider.family<List<Symptom>, String>((ref, diseaseId) async {
  final repo = ref.watch(diseaseRepositoryProvider);
  return repo.getSymptomsForDisease(diseaseId);
});

final diseaseTreatmentsProvider = FutureProvider.family<List<Treatment>, String>((ref, diseaseId) async {
  final repo = ref.watch(diseaseRepositoryProvider);
  return repo.getTreatmentsForDisease(diseaseId);
});

final diseasePreventionProvider = FutureProvider.family<List<PreventionMethod>, String>((ref, diseaseId) async {
  final repo = ref.watch(diseaseRepositoryProvider);
  return repo.getPreventionMethodsForDisease(diseaseId);
});

final diseaseMedicinesProvider = FutureProvider.family<List<Medicine>, String>((ref, diseaseId) async {
  final repo = ref.watch(diseaseRepositoryProvider);
  return repo.getMedicinesForDisease(diseaseId);
});

final affectedPlantsProvider = FutureProvider.family<List<Plant>, String>((ref, diseaseId) async {
  final repo = ref.watch(plantRepositoryProvider);
  return repo.getPlantsByDiseaseId(diseaseId);
});
