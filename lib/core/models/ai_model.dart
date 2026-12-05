class AIModel {
  final String id;
  final String version;
  final String? filePath;
  final double? accuracy;
  final DateTime installedAt;

  const AIModel({
    required this.id,
    required this.version,
    this.filePath,
    this.accuracy,
    required this.installedAt,
  });

  factory AIModel.fromMap(Map<String, dynamic> map) {
    return AIModel(
      id: map['id'] as String,
      version: map['version'] as String,
      filePath: map['file_path'] as String?,
      accuracy: map['accuracy'] as double?,
      installedAt: DateTime.parse(map['installed_at'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'version': version,
      'file_path': filePath,
      'accuracy': accuracy,
      'installed_at': installedAt.toIso8601String(),
    };
  }
}

class AIModelClass {
  final String id;
  final String modelId;
  final int classIndex;
  final String? diseaseId;
  final String labelEn;
  final String labelAr;

  const AIModelClass({
    required this.id,
    required this.modelId,
    required this.classIndex,
    this.diseaseId,
    required this.labelEn,
    required this.labelAr,
  });

  factory AIModelClass.fromMap(Map<String, dynamic> map) {
    return AIModelClass(
      id: map['id'] as String,
      modelId: map['model_id'] as String,
      classIndex: map['class_index'] as int,
      diseaseId: map['disease_id'] as String?,
      labelEn: map['label_en'] as String,
      labelAr: map['label_ar'] as String,
    );
  }

  String getLabel(String lang) => lang == 'ar' ? labelAr : labelEn;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'model_id': modelId,
      'class_index': classIndex,
      'disease_id': diseaseId,
      'label_en': labelEn,
      'label_ar': labelAr,
    };
  }
}
