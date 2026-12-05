import 'package:sqflite/sqflite.dart';
import '../database_service.dart';
import '../../../core/models/disease_components.dart';

class PreventionRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<List<PreventionMethod>> getAllPreventionMethods() async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query('prevention_methods', orderBy: 'name_ar ASC');
    return List.generate(maps.length, (i) => PreventionMethod.fromMap(maps[i]));
  }

  Future<PreventionMethod?> getPreventionById(String id) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'prevention_methods',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return PreventionMethod.fromMap(maps.first);
  }

  Future<void> updatePrevention(PreventionMethod method) async {
    final db = await _dbService.database;
    await db.update(
      'prevention_methods',
      method.toMap(),
      where: 'id = ?',
      whereArgs: [method.id],
    );
  }

  Future<void> deletePrevention(String id) async {
    final db = await _dbService.database;
    await db.delete(
      'prevention_methods',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> insertPrevention(PreventionMethod method) async {
    final db = await _dbService.database;
    await db.insert(
      'prevention_methods',
      method.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> linkPreventionToDisease(String diseaseId, String preventionId, {int priority = 0, String? notes}) async {
    final db = await _dbService.database;
    await db.insert('disease_prevention', {
      'disease_id': diseaseId,
      'prevention_id': preventionId,
      'priority': priority,
      'additional_notes': notes,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
