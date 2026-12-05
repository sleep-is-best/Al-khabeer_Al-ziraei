class DiseaseCause {
  final String id;
  final String diseaseId;
  final String nameAr;
  final String nameEn;
  final String? scientificName;
  final String? causeType;
  final String? description;
  final String? environmentalConditions;
  final String? transmissionInformation;
  final String? imagePath;

  const DiseaseCause({
    required this.id,
    required this.diseaseId,
    required this.nameAr,
    required this.nameEn,
    this.scientificName,
    this.causeType,
    this.description,
    this.environmentalConditions,
    this.transmissionInformation,
    this.imagePath,
  });

  factory DiseaseCause.fromMap(Map<String, dynamic> map) {
    return DiseaseCause(
      id: map['id'] as String,
      diseaseId: map['disease_id'] as String,
      nameAr: map['cause_name_ar'] as String,
      nameEn: map['cause_name_en'] as String,
      scientificName: map['scientific_name'] as String?,
      causeType: map['cause_type'] as String?,
      description: map['description'] as String?,
      environmentalConditions: map['environmental_conditions'] as String?,
      transmissionInformation: map['transmission_information'] as String?,
      imagePath: map['image_path'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'disease_id': diseaseId,
      'cause_name_ar': nameAr,
      'cause_name_en': nameEn,
      'scientific_name': scientificName,
      'cause_type': causeType,
      'description': description,
      'environmental_conditions': environmentalConditions,
      'transmission_information': transmissionInformation,
      'image_path': imagePath,
      'updated_at': DateTime.now().toIso8601String(),
    };
  }
}

class Symptom {
  final String id;
  final String nameAr;
  final String nameEn;
  final String? description;
  final String? affectedPlantPart;
  final String? severity;
  final String? imagePath;

  const Symptom({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    this.description,
    this.affectedPlantPart,
    this.severity,
    this.imagePath,
  });

  factory Symptom.fromMap(Map<String, dynamic> map) {
    return Symptom(
      id: map['id'] as String,
      nameAr: map['name_ar'] as String,
      nameEn: map['name_en'] as String,
      description: map['description'] as String?,
      affectedPlantPart: map['affected_plant_part'] as String?,
      severity: map['severity'] as String?,
      imagePath: map['image_path'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name_ar': nameAr,
      'name_en': nameEn,
      'description': description,
      'affected_plant_part': affectedPlantPart,
      'severity': severity,
      'image_path': imagePath,
      'updated_at': DateTime.now().toIso8601String(),
    };
  }
}

class Treatment {
  final String id;
  final String nameAr;
  final String nameEn;
  final String? treatmentType;
  final String? description;
  final String? mechanism;
  final String? applicationMethod;
  final String? recommendedTiming;
  final String? dosage;
  final String? frequency;
  final String? expectedResults;
  final String? precautions;
  final String? safetyInfo;
  final String? imagePath;
  final String? source;

  const Treatment({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    this.treatmentType,
    this.description,
    this.mechanism,
    this.applicationMethod,
    this.recommendedTiming,
    this.dosage,
    this.frequency,
    this.expectedResults,
    this.precautions,
    this.safetyInfo,
    this.imagePath,
    this.source,
  });

  factory Treatment.fromMap(Map<String, dynamic> map) {
    return Treatment(
      id: map['id'] as String,
      nameAr: map['name_ar'] as String,
      nameEn: map['name_en'] as String,
      treatmentType: map['treatment_type'] as String?,
      description: map['description'] as String?,
      mechanism: map['treatment_mechanism'] as String?,
      applicationMethod: map['application_method'] as String?,
      recommendedTiming: map['recommended_timing'] as String?,
      dosage: map['dosage_information'] as String?,
      frequency: map['frequency'] as String?,
      expectedResults: map['expected_results'] as String?,
      precautions: map['precautions'] as String?,
      safetyInfo: map['safety_information'] as String?,
      imagePath: map['image_path'] as String?,
      source: map['source'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name_ar': nameAr,
      'name_en': nameEn,
      'treatment_type': treatmentType,
      'description': description,
      'treatment_mechanism': mechanism,
      'application_method': applicationMethod,
      'recommended_timing': recommendedTiming,
      'dosage_information': dosage,
      'frequency': frequency,
      'expected_results': expectedResults,
      'precautions': precautions,
      'safety_information': safetyInfo,
      'image_path': imagePath,
      'source': source,
      'updated_at': DateTime.now().toIso8601String(),
    };
  }
}

class PreventionMethod {
  final String id;
  final String nameAr;
  final String nameEn;
  final String? preventionType;
  final String? description;
  final String? implementationSteps;
  final String? recommendedTiming;
  final String? frequency;
  final String? precautions;
  final String? imagePath;
  final String? source;

  const PreventionMethod({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    this.preventionType,
    this.description,
    this.implementationSteps,
    this.recommendedTiming,
    this.frequency,
    this.precautions,
    this.imagePath,
    this.source,
  });

  factory PreventionMethod.fromMap(Map<String, dynamic> map) {
    return PreventionMethod(
      id: map['id'] as String,
      nameAr: map['name_ar'] as String,
      nameEn: map['name_en'] as String,
      preventionType: map['prevention_type'] as String?,
      description: map['description'] as String?,
      implementationSteps: map['implementation_steps'] as String?,
      recommendedTiming: map['recommended_timing'] as String?,
      frequency: map['frequency'] as String?,
      precautions: map['precautions'] as String?,
      imagePath: map['image_path'] as String?,
      source: map['source'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name_ar': nameAr,
      'name_en': nameEn,
      'prevention_type': preventionType,
      'description': description,
      'implementation_steps': implementationSteps,
      'recommended_timing': recommendedTiming,
      'frequency': frequency,
      'precautions': precautions,
      'image_path': imagePath,
      'source': source,
      'updated_at': DateTime.now().toIso8601String(),
    };
  }
}
