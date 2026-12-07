import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import 'package:go_router/go_router.dart';
import '../../../core/database/repositories/repository_providers.dart';
import '../../../core/models/disease.dart';
import '../../../core/routing/app_routes.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../diagnosis/providers/diagnosis_providers.dart';
import '../../library/providers/library_providers.dart';
import '../../../core/preferences/app_preferences.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/botanical_background.dart';
import '../../../core/widgets/animated_pressable.dart';
import '../providers/admin_providers.dart';
import '../../../core/models/plant.dart';
import 'widgets/multi_select_dialog.dart';

class AddDiseasePage extends ConsumerStatefulWidget {
  const AddDiseasePage({super.key});

  @override
  ConsumerState<AddDiseasePage> createState() => _AddDiseasePageState();
}

class _AddDiseasePageState extends ConsumerState<AddDiseasePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameArController = TextEditingController();
  final _nameEnController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _scientificNameController = TextEditingController();
  final _symptomsDescriptionController = TextEditingController();
  final _categoryController = TextEditingController();
  final _partsController = TextEditingController();
  final _conditionsController = TextEditingController();
  final _causesDescriptionController = TextEditingController();
  final _transmissionController = TextEditingController();
  String _selectedSeverity = 'medium';
  final List<String> _selectedPlantIds = [];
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
          SnackBar(content: Text("خطأ في اختيار الصورة: $e")),
        );
      }
    }
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    if (!_formKey.currentState!.validate()) return;
    if (_selectedPlantIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.adminSelectPlant)),
      );
      return;
    }

    setState(() => _isSaving = true);
    
    try {
      String? imagePath;
      if (_selectedImage != null) {
        final imageService = ref.read(imageServiceProvider);
        imagePath = await imageService.saveImageToLocal(_selectedImage!);
      }

      final diseaseId = const Uuid().v4();

      final newDisease = Disease(
        id: diseaseId,
        nameAr: _nameArController.text,
        nameEn: _nameEnController.text,
        scientificName: _scientificNameController.text.isEmpty ? null : _scientificNameController.text,
        description: _descriptionController.text.isEmpty ? null : _descriptionController.text,
        diseaseCategory: _categoryController.text.isEmpty ? null : _categoryController.text,
        severityLevel: _selectedSeverity,
        affectedPlantParts: _partsController.text.isEmpty ? null : _partsController.text,
        symptomsDescription: _symptomsDescriptionController.text.isEmpty ? null : _symptomsDescriptionController.text,
        causesDescription: _causesDescriptionController.text.isEmpty ? null : _causesDescriptionController.text,
        favorableConditions: _conditionsController.text.isEmpty ? null : _conditionsController.text,
        transmissionMethod: _transmissionController.text.isEmpty ? null : _transmissionController.text,
        primaryImagePath: imagePath,
        source: 'admin_system',
      );

      if (!mounted) return;
      await ref.read(diseaseRepositoryProvider).insertDisease(newDisease, _selectedPlantIds);

      if (mounted) {
        ref.invalidate(statsProvider);
        ref.invalidate(auditLogsProvider);
        ref.invalidate(diseaseListProvider);
        ref.invalidate(diseasesByPlantProvider);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.adminSuccessAdd)),
        );
        GoRouter.of(context).pushReplacement('${AppRoutes.diseaseDetails}/$diseaseId');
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
    final language = ref.watch(appPreferencesProvider).language;
    final isArabic = language == AppLanguage.arabic;
    final plantsAsync = ref.watch(plantListProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.adminAddDiseaseTitle, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.forestGreen)),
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
                  label: l10n.adminDiseaseNameAr,
                  controller: _nameArController,
                  validator: (v) => v!.isEmpty ? "الحقل مطلوب" : null,
                  icon: Icons.bug_report_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: "الاسم التقني (اختياري)",
                  controller: _nameEnController,
                  icon: Icons.bug_report_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminScientificName,
                  controller: _scientificNameController,
                  icon: Icons.science_rounded,
                  isItalic: true,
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
                  error: (e, _) => Text("خطأ في تحميل النباتات: $e"),
                ),
                const SizedBox(height: 20),
                Text(l10n.adminSeverity, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.forestGreen)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.botanicalGreen.withValues(alpha: 0.2)),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedSeverity,
                      isExpanded: true,
                      items: [
                        {'val': 'low', 'label': 'منخفض'},
                        {'val': 'medium', 'label': 'متوسط'},
                        {'val': 'high', 'label': 'عالي'},
                        {'val': 'critical', 'label': 'حرج'},
                      ].map((s) => DropdownMenuItem(
                        value: s['val'] as String,
                        child: Text(s['label'] as String),
                      )).toList(),
                      onChanged: (val) => setState(() => _selectedSeverity = val!),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminDiseaseCategory,
                  controller: _categoryController,
                  icon: Icons.category_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminAffectedParts,
                  controller: _partsController,
                  icon: Icons.settings_input_component_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminFavorableConditions,
                  controller: _conditionsController,
                  icon: Icons.thermostat_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminTransmission,
                  controller: _transmissionController,
                  icon: Icons.transcribe_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminSymptoms,
                  controller: _symptomsDescriptionController,
                  maxLines: 3,
                  icon: Icons.visibility_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: "الأسباب",
                  controller: _causesDescriptionController,
                  maxLines: 3,
                  icon: Icons.info_outline_rounded,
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
                      boxShadow: [
                        BoxShadow(color: AppColors.botanicalGreen.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 5)),
                      ],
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
    bool isItalic = false,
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
          style: TextStyle(fontStyle: isItalic ? FontStyle.italic : FontStyle.normal),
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
