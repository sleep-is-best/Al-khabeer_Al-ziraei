class Plant {
  final String id;
  final String nameAr;
  final String nameEn;
  final String? scientificName;
  final String? localNames;
  final String? description;
  final String? plantFamily;
  final String? plantType;
  final String? origin;
  final String? suitableClimate;
  final String? suitableSoil;
  final String? irrigationRequirements;
  final String? cultivationInformation;
  final String? generalNotes;
  final String? imagePath;
  final bool isActive;
  final String? source;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Plant({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    this.scientificName,
    this.localNames,
    this.description,
    this.plantFamily,
    this.plantType,
    this.origin,
    this.suitableClimate,
    this.suitableSoil,
    this.irrigationRequirements,
    this.cultivationInformation,
    this.generalNotes,
    this.imagePath,
    this.isActive = true,
    this.source,
    this.createdAt,
    this.updatedAt,
  });

  factory Plant.fromMap(Map<String, dynamic> map) {
    return Plant(
      id: map['id'] as String,
      nameAr: map['name_ar'] as String,
      nameEn: map['name_en'] as String,
      scientificName: map['scientific_name'] as String?,
      localNames: map['local_names'] as String?,
      description: map['description'] as String?,
      plantFamily: map['plant_family'] as String?,
      plantType: map['plant_type'] as String?,
      origin: map['origin'] as String?,
      suitableClimate: map['suitable_climate'] as String?,
      suitableSoil: map['suitable_soil'] as String?,
      irrigationRequirements: map['irrigation_requirements'] as String?,
      cultivationInformation: map['cultivation_information'] as String?,
      generalNotes: map['general_notes'] as String?,
      imagePath: map['image_path'] as String?,
      isActive: (map['is_active'] as int?) == 1,
      source: map['source'] as String?,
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
      'local_names': localNames,
      'description': description,
      'plant_family': plantFamily,
      'plant_type': plantType,
      'origin': origin,
      'suitable_climate': suitableClimate,
      'suitable_soil': suitableSoil,
      'irrigation_requirements': irrigationRequirements,
      'cultivation_information': cultivationInformation,
      'general_notes': generalNotes,
      'image_path': imagePath,
      'is_active': isActive ? 1 : 0,
      'source': source,
      'updated_at': DateTime.now().toIso8601String(),
    };
  }
}
