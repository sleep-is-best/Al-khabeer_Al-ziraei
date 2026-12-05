import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import '../../../core/database/repositories/repository_providers.dart';
import '../../../core/models/plant.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/botanical_background.dart';
import '../../../core/widgets/animated_pressable.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../diagnosis/providers/diagnosis_providers.dart';
import '../../library/providers/library_providers.dart';
import '../providers/admin_providers.dart';

class AddPlantPage extends ConsumerStatefulWidget {
  const AddPlantPage({super.key});

  @override
  ConsumerState<AddPlantPage> createState() => _AddPlantPageState();
}

class _AddPlantPageState extends ConsumerState<AddPlantPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameArController = TextEditingController();
  final _nameEnController = TextEditingController();
  final _scientificNameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _familyController = TextEditingController();
  final _originController = TextEditingController();
  final _localNamesController = TextEditingController();
  final _plantTypeController = TextEditingController();
  final _climateController = TextEditingController();
  final _soilController = TextEditingController();
  final _irrigationController = TextEditingController();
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
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    
    try {
      String? imagePath;
      if (_selectedImage != null) {
        final imageService = ref.read(imageServiceProvider);
        imagePath = await imageService.saveImageToLocal(_selectedImage!);
      }

      final newPlant = Plant(
        id: const Uuid().v4(),
        nameAr: _nameArController.text,
        nameEn: _nameEnController.text,
        scientificName: _scientificNameController.text.isEmpty ? null : _scientificNameController.text,
        description: _descriptionController.text.isEmpty ? null : _descriptionController.text,
        plantFamily: _familyController.text.isEmpty ? null : _familyController.text,
        origin: _originController.text.isEmpty ? null : _originController.text,
        localNames: _localNamesController.text.isEmpty ? null : _localNamesController.text,
        plantType: _plantTypeController.text.isEmpty ? null : _plantTypeController.text,
        suitableClimate: _climateController.text.isEmpty ? null : _climateController.text,
        suitableSoil: _soilController.text.isEmpty ? null : _soilController.text,
        irrigationRequirements: _irrigationController.text.isEmpty ? null : _irrigationController.text,
        imagePath: imagePath,
        source: 'admin_system',
      );

      if (!mounted) return;
      await ref.read(plantRepositoryProvider).insertPlant(newPlant);
      
      if (mounted) {
        ref.invalidate(statsProvider);
        ref.invalidate(auditLogsProvider);
        ref.invalidate(plantListProvider);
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
        title: Text(l10n.adminAddPlantTitle, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.forestGreen)),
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
                                cacheWidth: 300, // Optimization: Avoid loading full res for thumbnail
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
                  icon: Icons.eco_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminPlantNameEn,
                  controller: _nameEnController,
                  validator: (v) => v!.isEmpty ? "Required" : null,
                  icon: Icons.eco_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminScientificName,
                  controller: _scientificNameController,
                  icon: Icons.science_rounded,
                  isItalic: true,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminPlantFamily,
                  controller: _familyController,
                  icon: Icons.account_tree_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminOrigin,
                  controller: _originController,
                  icon: Icons.public_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminLocalNames,
                  controller: _localNamesController,
                  icon: Icons.label_important_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminPlantType,
                  controller: _plantTypeController,
                  icon: Icons.category_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminClimate,
                  controller: _climateController,
                  icon: Icons.wb_sunny_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminSoilType,
                  controller: _soilController,
                  icon: Icons.terrain_rounded,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: l10n.adminIrrigation,
                  controller: _irrigationController,
                  icon: Icons.water_drop_rounded,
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
