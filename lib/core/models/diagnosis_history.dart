class DiagnosisSession {
  final String id;
  final String? userId;
  final String imagePath;
  final String? modelId;
  final DateTime createdAt;
  final int? feedbackRating;
  final String? feedbackNotes;
  final List<DiagnosisPrediction> predictions;

  const DiagnosisSession({
    required this.id,
    this.userId,
    required this.imagePath,
    this.modelId,
    required this.createdAt,
    this.feedbackRating,
    this.feedbackNotes,
    this.predictions = const [],
  });

  factory DiagnosisSession.fromMap(Map<String, dynamic> map, {List<DiagnosisPrediction> predictions = const []}) {
    return DiagnosisSession(
      id: map['id'] as String,
      userId: map['user_id'] as String?,
      imagePath: map['image_path'] as String,
      modelId: map['model_id'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
      feedbackRating: map['feedback_rating'] as int?,
      feedbackNotes: map['feedback_notes'] as String?,
      predictions: predictions,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'image_path': imagePath,
      'model_id': modelId,
      'created_at': createdAt.toIso8601String(),
      'feedback_rating': feedbackRating,
      'feedback_notes': feedbackNotes,
    };
  }
}

class DiagnosisPrediction {
  final String id;
  final String sessionId;
  final String? diseaseId;
  final double confidence;
  final int? classIndex;
  final String? diseaseName; // Joined from disease_translations

  const DiagnosisPrediction({
    required this.id,
    required this.sessionId,
    this.diseaseId,
    required this.confidence,
    this.classIndex,
    this.diseaseName,
  });

  factory DiagnosisPrediction.fromMap(Map<String, dynamic> map) {
    return DiagnosisPrediction(
      id: map['id'] as String,
      sessionId: map['session_id'] as String,
      diseaseId: map['disease_id'] as String?,
      confidence: (map['confidence'] as num).toDouble(),
      classIndex: map['class_index'] as int?,
      diseaseName: map['disease_name'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'session_id': sessionId,
      'disease_id': diseaseId,
      'confidence': confidence,
      'class_index': classIndex,
    };
  }
}
