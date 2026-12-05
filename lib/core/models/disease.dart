class Disease {
  final String id;
  final String nameAr;
  final String nameEn;
  final String? scientificName;
  final String? diseaseCode;
  final String? description;
  final String? diseaseCategory;
  final String? severityLevel;
  final String? affectedPlantParts;
  final String? symptomsDescription;
  final String? favorableConditions;
  final String? transmissionMethod;
  final String? environmentalFactors;
  final String? diseaseDevelopment;
  final String? generalNotes;
  final String? primaryImagePath;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Disease({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    this.scientificName,
    this.diseaseCode,
    this.description,
    this.diseaseCategory,
    this.severityLevel,
    this.affectedPlantParts,
    this.symptomsDescription,
    this.favorableConditions,
    this.transmissionMethod,
    this.environmentalFactors,
    this.diseaseDevelopment,
    this.generalNotes,
    this.primaryImagePath,
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
  });

  factory Disease.fromMap(Map<String, dynamic> map) {
    return Disease(
      id: map['id'] as String,
      nameAr: map['name_ar'] as String,
      nameEn: map['name_en'] as String,
      scientificName: map['scientific_name'] as String?,
      diseaseCode: map['disease_code'] as String?,
      description: map['description'] as String?,
      diseaseCategory: map['disease_category'] as String?,
      severityLevel: map['severity_level'] as String?,
      affectedPlantParts: map['affected_plant_parts'] as String?,
      symptomsDescription: map['symptoms_description'] as String?,
      favorableConditions: map['favorable_conditions'] as String?,
      transmissionMethod: map['transmission_method'] as String?,
      environmentalFactors: map['environmental_factors'] as String?,
      diseaseDevelopment: map['disease_development'] as String?,
      generalNotes: map['general_notes'] as String?,
      primaryImagePath: map['primary_image_path'] as String?,
      isActive: (map['is_active'] as int?) == 1,
      createdAt: map['created_at'] != null ? DateTime.parse(map['created_at'] as String) : null,
      updatedAt: map['updated_at'] != null ? DateTime.parse(map['updated_at'] as String) : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name_ar': nameAr,
      'name_en': nameEn,
      'scientific_name': scientificName,
      'disease_code': diseaseCode,
      'description': description,
      'disease_category': diseaseCategory,
      'severity_level': severityLevel,
      'affected_plant_parts': affectedPlantParts,
      'symptoms_description': symptomsDescription,
      'favorable_conditions': favorableConditions,
      'transmission_method': transmissionMethod,
      'environmental_factors': environmentalFactors,
      'disease_development': diseaseDevelopment,
      'general_notes': generalNotes,
      'primary_image_path': primaryImagePath,
      'is_active': isActive ? 1 : 0,
      'updated_at': DateTime.now().toIso8601String(),
    };
  }
}
