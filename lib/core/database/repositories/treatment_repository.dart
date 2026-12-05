import 'package:sqflite/sqflite.dart';
import '../database_service.dart';
import '../../../core/models/disease_components.dart';

class TreatmentRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<List<Treatment>> getAllTreatments() async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query('treatments', orderBy: 'name_ar ASC');
    return List.generate(maps.length, (i) => Treatment.fromMap(maps[i]));
  }

  Future<Treatment?> getTreatmentById(String id) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'treatments',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return Treatment.fromMap(maps.first);
  }

  Future<void> updateTreatment(Treatment treatment) async {
    final db = await _dbService.database;
    await db.update(
      'treatments',
      treatment.toMap(),
      where: 'id = ?',
      whereArgs: [treatment.id],
    );
  }

  Future<void> deleteTreatment(String id) async {
    final db = await _dbService.database;
    await db.delete(
      'treatments',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> insertTreatment(Treatment treatment) async {
    final db = await _dbService.database;
    await db.insert(
      'treatments',
      treatment.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> linkTreatmentToDisease(String diseaseId, String treatmentId, {int priority = 0, String? notes}) async {
    final db = await _dbService.database;
    await db.insert('disease_treatments', {
      'disease_id': diseaseId,
      'treatment_id': treatmentId,
      'priority': priority,
      'application_notes': notes,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
