import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import '../../../core/database/repositories/repository_providers.dart';
import '../../../core/models/medicine.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/botanical_background.dart';
import '../../../core/widgets/animated_pressable.dart';
import '../../diagnosis/providers/diagnosis_providers.dart';
import 'widgets/multi_select_dialog.dart';
import '../../../core/models/plant.dart';
import '../../../core/models/disease.dart';
import '../../library/providers/library_providers.dart';
import '../providers/admin_providers.dart';

class AddMedicinePage extends ConsumerStatefulWidget {
  const AddMedicinePage({super.key});

  @override
  ConsumerState<AddMedicinePage> createState() => _AddMedicinePageState();
}

class _AddMedicinePageState extends ConsumerState<AddMedicinePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameArController = TextEditingController();
  final _nameEnController = TextEditingController();
  final _activeIngredientController = TextEditingController();
  final _dosageController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _tradeNameArController = TextEditingController();
  final _tradeNameEnController = TextEditingController();
  final _manufacturerController = TextEditingController();
  final _formulationController = TextEditingController();
  final _concentrationController = TextEditingController();
  final _methodController = TextEditingController();
  final _intervalController = TextEditingController();
  final _phiController = TextEditingController();
  
  final List<String> _selectedPlantIds = [];
  final List<String> _selectedDiseaseIds = [];

  File? _selectedImage;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkLostData();
    });
  }

  Future<void> _checkLostData() async {
    final imageService = ref.read(imageServiceProvider);
    final lostImage = await imageService.retrieveLostData();
    if (lostImage != null && mounted) {
      setState(() => _selectedImage = lostImage);
    }
  }

  Future<void> _pickImage() async {
    try {
      final imageService = ref.read(imageServiceProvider);
      final image = await imageService.pickImage(ImageSource.gallery);
      if (image != null) {
        setState(() => _selectedImage = image);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error picking image: $e")),
        );
      }
    }
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final plantsAsync = ref.watch(plantListProvider);
    final diseasesAsync = ref.watch(diseaseListProvider);
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    
    try {
      String? imagePath;
      if (_selectedImage != null) {
        final imageService = ref.read(imageServiceProvider);
        imagePath = await imageService.saveImageToLocal(_selectedImage!);
      }

      final medicineId = const Uuid().v4();
      final medicine = Medicine(
        id: medicineId,
        genericNameAr: _nameArController.text,
        genericNameEn: _nameEnController.text,
        activeIngredient: _activeIngredientController.text.isEmpty ? null : _activeIngredientController.text,
        tradeNameAr: _tradeNameArController.text.isEmpty ? null : _tradeNameArController.text,
        tradeNameEn: _tradeNameEnController.text.isEmpty ? null : _tradeNameEnController.text,
        manufacturer: _manufacturerController.text.isEmpty ? null : _manufacturerController.text,
        formulation: _formulationController.text.isEmpty ? null : _formulationController.text,
        concentration: _concentrationController.text.isEmpty ? null : _concentrationController.text,
        applicationMethod: _methodController.text.isEmpty ? null : _methodController.text,
        dosageInformation: _dosageController.text.isEmpty ? null : _dosageController.text,
        applicationInterval: _intervalController.text.isEmpty ? null : _intervalController.text,
        preHarvestInterval: _phiController.text.isEmpty ? null : _phiController.text,
        description: _descriptionController.text.isEmpty ? null : _descriptionController.text,
        imagePath: imagePath,
        source: 'admin_system',
      );

      final repo = ref.read(medicineRepositoryProvider);
      await repo.insertMedicine(medicine);

      // Link to selected plants
      for (final plantId in _selectedPlantIds) {
        await repo.linkMedicineToUsage(medicineId: medicineId, plantId: plantId, usageType: 'plant_specific');
      }

      // Link to selected diseases
      for (final diseaseId in _selectedDiseaseIds) {
        await repo.linkMedicineToUsage(medicineId: medicineId, diseaseId: diseaseId, usageType: 'disease_treatment');
      }

      if (mounted) {
        ref.invalidate(auditLogsProvider);
        ref.invalidate(medicineListProvider);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.adminSuccessAdd)),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("${l10n.adminErrorSave}: $e")),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final plantsAsync = ref.watch(plantListProvider);
    final diseasesAsync = ref.watch(diseaseListProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.adminAddMedication, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.forestGreen)),
        backgroundColor: Colors.transparent,
      ),
      body: BotanicalBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: AnimatedPressable(
                    onPressed: _pickImage,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.botanicalGreen.withValues(alpha: 0.2)),
                      ),
                      child: _selectedImage != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.file(
                                _selectedImage!, 
                                fit: BoxFit.cover,
                                cacheWidth: 300,
                              ),
                            )
                          : const Icon(Icons.add_a_photo_rounded, size: 40, color: AppColors.botanicalGreen),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                _buildTextField(
                  label: l10n.adminMedicineScientificName,
                  controller: _nameArController,
                  validator: (v) => v!.isEmpty ? "الحقل مطلوب" : null,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminMedicineGenericNameEn,
                  controller: _nameEnController,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminMedicineActiveIngredient,
                  controller: _activeIngredientController,
                  icon: Icons.biotech_rounded,
                ),
                const SizedBox(height: 20),
                Text(l10n.adminAffectedPlants, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.forestGreen)),
                const SizedBox(height: 8),
                plantsAsync.when(
                  data: (plants) => InkWell(
                    onTap: () async {
                      final result = await showDialog<List<String>>(
                        context: context,
                        builder: (context) => MultiSelectDialog<Plant>(
                          title: l10n.adminAffectedPlants,
                          items: plants,
                          initialSelectedIds: _selectedPlantIds,
                          labelBuilder: (p) => p.nameAr,
                          idBuilder: (p) => p.id,
                        ),
                      );
                      if (result != null) {
                        setState(() {
                          _selectedPlantIds.clear();
                          _selectedPlantIds.addAll(result);
                        });
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.botanicalGreen.withValues(alpha: 0.2)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: _selectedPlantIds.isEmpty
                                ? Text(l10n.adminSelectPlant, style: TextStyle(color: Colors.grey.shade600))
                                : Wrap(
                                    spacing: 8,
                                    children: _selectedPlantIds.map((id) {
                                      final plant = plants.firstWhere((p) => p.id == id);
                                      return Chip(
                                        label: Text(plant.nameAr, style: const TextStyle(fontSize: 12)),
                                        onDeleted: () => setState(() => _selectedPlantIds.remove(id)),
                                      );
                                    }).toList(),
                                  ),
                          ),
                          const Icon(Icons.arrow_drop_down, color: AppColors.botanicalGreen),
                        ],
                      ),
                    ),
                  ),
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Text("Error loading plants: $e"),
                ),
                const SizedBox(height: 20),
                Text(l10n.adminDiseases, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.forestGreen)),
                const SizedBox(height: 8),
                diseasesAsync.when(
                  data: (diseases) => InkWell(
                    onTap: () async {
                      final result = await showDialog<List<String>>(
                        context: context,
                        builder: (context) => MultiSelectDialog<Disease>(
                          title: l10n.adminDiseases,
                          items: diseases,
                          initialSelectedIds: _selectedDiseaseIds,
                          labelBuilder: (d) => d.nameAr,
                          idBuilder: (d) => d.id,
                        ),
                      );
                      if (result != null) {
                        setState(() {
                          _selectedDiseaseIds.clear();
                          _selectedDiseaseIds.addAll(result);
                        });
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.botanicalGreen.withValues(alpha: 0.2)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: _selectedDiseaseIds.isEmpty
                                ? Text(l10n.adminManageDiseaseDetails, style: TextStyle(color: Colors.grey.shade600))
                                : Wrap(
                                    spacing: 8,
                                    children: _selectedDiseaseIds.map((id) {
                                      final disease = diseases.firstWhere((d) => d.id == id);
                                      return Chip(
                                        label: Text(disease.nameAr, style: const TextStyle(fontSize: 12)),
                                        onDeleted: () => setState(() => _selectedDiseaseIds.remove(id)),
                                      );
                                    }).toList(),
                                  ),
                          ),
                          const Icon(Icons.arrow_drop_down, color: AppColors.botanicalGreen),
                        ],
                      ),
                    ),
                  ),
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Text("Error loading diseases: $e"),
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminMedicineTradeNameAr,
                  controller: _tradeNameArController,
                  icon: Icons.label_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminMedicineTradeNameEn,
                  controller: _tradeNameEnController,
                  icon: Icons.label_outline_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminMedicineManufacturer,
                  controller: _manufacturerController,
                  icon: Icons.factory_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminMedicineFormulation,
                  controller: _formulationController,
                  icon: Icons.science_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminMedicineConcentration,
                  controller: _concentrationController,
                  icon: Icons.opacity_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminTreatmentMethod,
                  controller: _methodController,
                  icon: Icons.precision_manufacturing_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminTreatmentDosage,
                  controller: _dosageController,
                  icon: Icons.medication_liquid_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminTreatmentFrequency,
                  controller: _intervalController,
                  icon: Icons.update_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminMedicinePHI,
                  controller: _phiController,
                  icon: Icons.timer_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminDescription,
                  controller: _descriptionController,
                  maxLines: 5,
                  icon: Icons.description_rounded,
                ),
                const SizedBox(height: 40),
                AnimatedPressable(
                  onPressed: _isSaving ? null : _save,
                  child: Container(
                    width: double.infinity,
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    alignment: Alignment.center,
                    child: _isSaving 
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(l10n.adminSave, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    String? Function(String?)? validator,
    IconData? icon,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.forestGreen)),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          validator: validator,
          maxLines: maxLines,
          decoration: InputDecoration(
            prefixIcon: icon != null ? Icon(icon, color: AppColors.botanicalGreen) : null,
            filled: true,
            fillColor: Colors.white.withValues(alpha: 0.7),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppColors.botanicalGreen.withValues(alpha: 0.2)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppColors.botanicalGreen.withValues(alpha: 0.1)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: AppColors.botanicalGreen, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
