import 'package:sqflite/sqflite.dart';
import '../database_service.dart';
import '../../../core/models/disease_components.dart';

class SymptomRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<List<Symptom>> getAllSymptoms() async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query('symptoms', orderBy: 'name_ar ASC');
    return List.generate(maps.length, (i) => Symptom.fromMap(maps[i]));
  }

  Future<void> updateSymptom(Symptom symptom) async {
    final db = await _dbService.database;
    await db.update(
      'symptoms',
      symptom.toMap(),
      where: 'id = ?',
      whereArgs: [symptom.id],
    );
  }

  Future<void> deleteSymptom(String id) async {
    final db = await _dbService.database;
    await db.delete(
      'symptoms',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> insertSymptom(Symptom symptom) async {
    final db = await _dbService.database;
    await db.insert(
      'symptoms',
      symptom.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> linkSymptomToDisease(String diseaseId, String symptomId, {String? notes}) async {
    final db = await _dbService.database;
    await db.insert('disease_symptoms', {
      'disease_id': diseaseId,
      'symptom_id': symptomId,
      'additional_notes': notes,
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
  }
}
