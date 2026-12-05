import '../database_service.dart';
import '../../models/diagnosis_history.dart';

class HistoryRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<void> saveSession(DiagnosisSession session) async {
    final db = await _dbService.database;
    final topPrediction = session.predictions.isNotEmpty ? session.predictions.first : null;
    
    await db.insert('diagnosis_history', {
      'id': session.id,
      'user_id': session.userId,
      'image_path': session.imagePath,
      'disease_id': topPrediction?.diseaseId,
      'confidence': topPrediction?.confidence,
      'class_index': topPrediction?.classIndex,
      'feedback_rating': session.feedbackRating,
      'feedback_notes': session.feedbackNotes,
      'created_at': session.createdAt.toIso8601String(),
    });
  }

  Future<List<DiagnosisSession>> getAllHistory(String languageCode) async {
    final db = await _dbService.database;
    final nameColumn = languageCode == 'ar' ? 'name_ar' : 'name_en';
    
    final List<Map<String, dynamic>> maps = await db.rawQuery('''
      SELECT dh.*, d.$nameColumn as disease_name
      FROM diagnosis_history dh
      LEFT JOIN diseases d ON dh.disease_id = d.id
      ORDER BY dh.created_at DESC
    ''');
    
    return maps.map((map) {
      final prediction = DiagnosisPrediction(
        id: map['id'] as String, // Use same ID for single prediction record
        sessionId: map['id'] as String,
        diseaseId: map['disease_id'] as String?,
        confidence: (map['confidence'] as num?)?.toDouble() ?? 0.0,
        classIndex: map['class_index'] as int?,
        diseaseName: map['disease_name'] as String?,
      );
      
      return DiagnosisSession.fromMap(map, predictions: [prediction]);
    }).toList();
  }

  Future<void> deleteSession(String id) async {
    final db = await _dbService.database;
    await db.delete(
      'diagnosis_history',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
