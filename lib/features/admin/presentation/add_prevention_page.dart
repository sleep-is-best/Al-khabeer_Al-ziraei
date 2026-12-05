import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import '../../../core/database/repositories/repository_providers.dart';
import '../../../core/models/disease_components.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/botanical_background.dart';
import '../../../core/widgets/animated_pressable.dart';
import '../../diagnosis/providers/diagnosis_providers.dart';
import '../../library/providers/library_providers.dart';
import '../providers/admin_providers.dart';
import 'widgets/multi_select_dialog.dart';

class AddPreventionPage extends ConsumerStatefulWidget {
  const AddPreventionPage({super.key});

  @override
  ConsumerState<AddPreventionPage> createState() => _AddPreventionPageState();
}

class _AddPreventionPageState extends ConsumerState<AddPreventionPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameArController = TextEditingController();
  final _nameEnController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _stepsController = TextEditingController();
  final _typeController = TextEditingController();
  final _timingController = TextEditingController();
  final _frequencyController = TextEditingController();
  final _precautionsController = TextEditingController();
  
  File? _selectedImage;
  bool _isSaving = false;
  List<String> _selectedDiseaseIds = [];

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
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    
    try {
      String? imagePath;
      if (_selectedImage != null) {
        final imageService = ref.read(imageServiceProvider);
        imagePath = await imageService.saveImageToLocal(_selectedImage!);
      }

      final method = PreventionMethod(
        id: const Uuid().v4(),
        nameAr: _nameArController.text,
        nameEn: _nameEnController.text,
        preventionType: _typeController.text.isEmpty ? null : _typeController.text,
        description: _descriptionController.text.isEmpty ? null : _descriptionController.text,
        implementationSteps: _stepsController.text.isEmpty ? null : _stepsController.text,
        recommendedTiming: _timingController.text.isEmpty ? null : _timingController.text,
        frequency: _frequencyController.text.isEmpty ? null : _frequencyController.text,
        precautions: _precautionsController.text.isEmpty ? null : _precautionsController.text,
        imagePath: imagePath,
        source: 'admin_system',
      );

      await ref.read(preventionRepositoryProvider).insertPrevention(method);

      for (final diseaseId in _selectedDiseaseIds) {
        await ref.read(preventionRepositoryProvider).linkPreventionToDisease(diseaseId, method.id);
      }

      if (mounted) {
        ref.invalidate(auditLogsProvider);
        ref.invalidate(preventionListProvider);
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

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.adminAddPrevention, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.forestGreen)),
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
                  label: l10n.adminPlantNameAr,
                  controller: _nameArController,
                  validator: (v) => v!.isEmpty ? "الحقل مطلوب" : null,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminPlantNameEn,
                  controller: _nameEnController,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminPreventionType,
                  controller: _typeController,
                  icon: Icons.category_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminTreatmentTiming,
                  controller: _timingController,
                  icon: Icons.timer_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminTreatmentFrequency,
                  controller: _frequencyController,
                  icon: Icons.update_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminPrecautions,
                  controller: _precautionsController,
                  icon: Icons.warning_amber_rounded,
                  maxLines: 2,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminPreventionSteps,
                  controller: _stepsController,
                  maxLines: 3,
                  icon: Icons.list_alt_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminDescription,
                  controller: _descriptionController,
                  maxLines: 5,
                  icon: Icons.description_rounded,
                ),
                const SizedBox(height: 20),
                _buildDiseaseSelector(),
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

  Widget _buildDiseaseSelector() {
    final diseasesAsync = ref.watch(diseaseListProvider);
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.adminDiseases, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.forestGreen)),
        const SizedBox(height: 8),
        InkWell(
          onTap: () async {
            final diseases = diseasesAsync.value ?? [];
            final result = await showDialog<List<String>>(
              context: context,
              builder: (context) => MultiSelectDialog(
                title: l10n.adminDiseases,
                items: diseases,
                initialSelectedIds: _selectedDiseaseIds,
                labelBuilder: (d) => d.nameAr,
                idBuilder: (d) => d.id,
              ),
            );
            if (result != null) {
              setState(() => _selectedDiseaseIds = result);
            }
          },
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.botanicalGreen.withValues(alpha: 0.2)),
            ),
            child: Row(
              children: [
                const Icon(Icons.bug_report_rounded, color: AppColors.botanicalGreen),
                const SizedBox(width: 12),
                Expanded(
                  child: _selectedDiseaseIds.isEmpty
                      ? Text(l10n.adminSelectDiseases, style: TextStyle(color: Colors.grey[600]))
                      : Wrap(
                          spacing: 8,
                          children: _selectedDiseaseIds.map((id) {
                            final disease = diseasesAsync.value?.firstWhere((d) => d.id == id);
                            return Chip(
                              label: Text(disease?.nameAr ?? id, style: const TextStyle(fontSize: 12)),
                              onDeleted: () => setState(() => _selectedDiseaseIds.remove(id)),
                              backgroundColor: AppColors.botanicalGreen.withValues(alpha: 0.1),
                            );
                          }).toList(),
                        ),
                ),
                const Icon(Icons.arrow_drop_down, color: AppColors.botanicalGreen),
              ],
            ),
          ),
        ),
      ],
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
