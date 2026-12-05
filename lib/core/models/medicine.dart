class Medicine {
  final String id;
  final String genericNameAr;
  final String genericNameEn;
  final String? activeIngredient;
  final String? tradeNameAr;
  final String? tradeNameEn;
  final String? manufacturer;
  final String? formulation;
  final String? concentration;
  final String? medicineType;
  final String? modeOfAction;
  final String? targetPestsOrDiseases;
  final String? applicationMethod;
  final String? dosageInformation;
  final String? applicationInterval;
  final String? safetyPrecautions;
  final String? protectiveEquipment;
  final String? preHarvestInterval;
  final String? storageConditions;
  final String? registrationInformation;
  final String? description;
  final String? imagePath;
  final String? source;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Medicine({
    required this.id,
    required this.genericNameAr,
    required this.genericNameEn,
    this.activeIngredient,
    this.tradeNameAr,
    this.tradeNameEn,
    this.manufacturer,
    this.formulation,
    this.concentration,
    this.medicineType,
    this.modeOfAction,
    this.targetPestsOrDiseases,
    this.applicationMethod,
    this.dosageInformation,
    this.applicationInterval,
    this.safetyPrecautions,
    this.protectiveEquipment,
    this.preHarvestInterval,
    this.storageConditions,
    this.registrationInformation,
    this.description,
    this.imagePath,
    this.source,
    this.createdAt,
    this.updatedAt,
  });

  factory Medicine.fromMap(Map<String, dynamic> map) {
    return Medicine(
      id: map['id'] as String,
      genericNameAr: map['generic_name_ar'] as String,
      genericNameEn: map['generic_name_en'] as String,
      activeIngredient: map['active_ingredient'] as String?,
      tradeNameAr: map['trade_name_ar'] as String?,
      tradeNameEn: map['trade_name_en'] as String?,
      manufacturer: map['manufacturer'] as String?,
      formulation: map['formulation'] as String?,
      concentration: map['concentration'] as String?,
      medicineType: map['medicine_type'] as String?,
      modeOfAction: map['mode_of_action'] as String?,
      targetPestsOrDiseases: map['target_pests_or_diseases'] as String?,
      applicationMethod: map['application_method'] as String?,
      dosageInformation: map['dosage_information'] as String?,
      applicationInterval: map['application_interval'] as String?,
      safetyPrecautions: map['safety_precautions'] as String?,
      protectiveEquipment: map['protective_equipment'] as String?,
      preHarvestInterval: map['pre_harvest_interval'] as String?,
      storageConditions: map['storage_conditions'] as String?,
      registrationInformation: map['registration_information'] as String?,
      description: map['description'] as String?,
      imagePath: map['image_path'] as String?,
      source: map['source'] as String?,
      createdAt: map['created_at'] != null ? DateTime.parse(map['created_at'] as String) : null,
      updatedAt: map['updated_at'] != null ? DateTime.parse(map['updated_at'] as String) : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'generic_name_ar': genericNameAr,
      'generic_name_en': genericNameEn,
      'active_ingredient': activeIngredient,
      'trade_name_ar': tradeNameAr,
      'trade_name_en': tradeNameEn,
      'manufacturer': manufacturer,
      'formulation': formulation,
      'concentration': concentration,
      'medicine_type': medicineType,
      'mode_of_action': modeOfAction,
      'target_pests_or_diseases': targetPestsOrDiseases,
      'application_method': applicationMethod,
      'dosage_information': dosageInformation,
      'application_interval': applicationInterval,
      'safety_precautions': safetyPrecautions,
      'protective_equipment': protectiveEquipment,
      'pre_harvest_interval': preHarvestInterval,
      'storage_conditions': storageConditions,
      'registration_information': registrationInformation,
      'description': description,
      'image_path': imagePath,
      'source': source,
      'updated_at': DateTime.now().toIso8601String(),
    };
  }
}
