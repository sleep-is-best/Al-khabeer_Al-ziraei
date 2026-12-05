import 'package:sqflite/sqflite.dart';
import '../database_service.dart';
import '../../models/ai_model.dart';

class AIModelRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<void> insertModel(AIModel model) async {
    final db = await _dbService.database;
    await db.insert('ai_models', model.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> insertModelClasses(List<AIModelClass> classes) async {
    final db = await _dbService.database;
    await db.transaction((txn) async {
      for (final cls in classes) {
        await txn.insert('ai_model_classes', cls.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
      }
    });
  }

  Future<AIModel?> getLatestModel() async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'ai_models',
      orderBy: 'installed_at DESC',
      limit: 1,
    );
    if (maps.isEmpty) return null;
    return AIModel.fromMap(maps.first);
  }

  Future<AIModelClass?> getClassByIndex(String modelId, int index) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'ai_model_classes',
      where: 'model_id = ? AND class_index = ?',
      whereArgs: [modelId, index],
    );
    if (maps.isEmpty) return null;
    return AIModelClass.fromMap(maps.first);
  }
}
