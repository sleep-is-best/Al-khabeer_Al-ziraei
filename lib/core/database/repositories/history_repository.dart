import '../database_service.dart';
import '../../models/diagnosis_history.dart';

class HistoryRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<void> saveSession(DiagnosisSession session) async {
    final db = await _dbService.database;
    await db.transaction((txn) async {
      await txn.insert('diagnosis_sessions', session.toMap());

      for (final prediction in session.predictions) {
        await txn.insert('diagnosis_predictions', prediction.toMap());
      }
    });
  }

  Future<List<DiagnosisSession>> getAllHistory(String languageCode) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'diagnosis_sessions',
      orderBy: 'created_at DESC',
    );
    
    final List<DiagnosisSession> historyList = [];
    for (final map in maps) {
      final predictions = await _getPredictions(map['id'] as String, languageCode);
      historyList.add(DiagnosisSession.fromMap(map, predictions: predictions));
    }
    return historyList;
  }

  Future<List<DiagnosisPrediction>> _getPredictions(String sessionId, String languageCode) async {
    final db = await _dbService.database;
    final nameColumn = languageCode == 'ar' ? 'name_ar' : 'name_en';
    final List<Map<String, dynamic>> maps = await db.rawQuery('''
      SELECT dp.*, d.$nameColumn as disease_name
      FROM diagnosis_predictions dp
      LEFT JOIN diseases d ON dp.disease_id = d.id
      WHERE dp.session_id = ?
      ORDER BY dp.confidence DESC
    ''', [sessionId]);
    return maps.map((m) => DiagnosisPrediction.fromMap(m)).toList();
  }

  Future<void> deleteSession(String id) async {
    final db = await _dbService.database;
    await db.delete(
      'diagnosis_sessions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
