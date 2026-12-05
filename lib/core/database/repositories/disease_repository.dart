import 'package:sqflite/sqflite.dart';
import '../database_service.dart';
import '../../../core/models/disease.dart';
import '../../../core/models/disease_components.dart';
import '../../../core/models/medicine.dart';

class DiseaseRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<List<Disease>> getAllDiseases() async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'diseases',
      where: 'is_active = 1',
      orderBy: 'name_ar ASC',
    );
    return List.generate(maps.length, (i) => Disease.fromMap(maps[i]));
  }

  Future<List<Disease>> getDiseasesByPlantId(String plantId) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.rawQuery('''
      SELECT d.* FROM diseases d
      JOIN plant_diseases pd ON d.id = pd.disease_id
      WHERE pd.plant_id = ? AND d.is_active = 1
    ''', [plantId]);
    return List.generate(maps.length, (i) => Disease.fromMap(maps[i]));
  }

  Future<Disease?> getDiseaseById(String id) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'diseases',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return Disease.fromMap(maps.first);
  }

  Future<List<DiseaseCause>> getCausesForDisease(String diseaseId) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'disease_causes',
      where: 'disease_id = ?',
      whereArgs: [diseaseId],
    );
    return List.generate(maps.length, (i) => DiseaseCause.fromMap(maps[i]));
  }

  Future<List<Symptom>> getSymptomsForDisease(String diseaseId) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.rawQuery('''
      SELECT s.* FROM symptoms s
      JOIN disease_symptoms ds ON s.id = ds.symptom_id
      WHERE ds.disease_id = ?
    ''', [diseaseId]);
    return List.generate(maps.length, (i) => Symptom.fromMap(maps[i]));
  }

  Future<List<Treatment>> getTreatmentsForDisease(String diseaseId) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.rawQuery('''
      SELECT t.* FROM treatments t
      JOIN disease_treatments dt ON t.id = dt.treatment_id
      WHERE dt.disease_id = ?
      ORDER BY dt.priority DESC
    ''', [diseaseId]);
    return List.generate(maps.length, (i) => Treatment.fromMap(maps[i]));
  }

  Future<List<PreventionMethod>> getPreventionMethodsForDisease(String diseaseId) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.rawQuery('''
      SELECT p.* FROM prevention_methods p
      JOIN disease_prevention dp ON p.id = dp.prevention_id
      WHERE dp.disease_id = ?
      ORDER BY dp.priority DESC
    ''', [diseaseId]);
    return List.generate(maps.length, (i) => PreventionMethod.fromMap(maps[i]));
  }

  Future<List<Medicine>> getMedicinesForDisease(String diseaseId) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.rawQuery('''
      SELECT DISTINCT m.* FROM medicines m
      JOIN medicine_uses mu ON m.id = mu.medicine_id
      WHERE mu.disease_id = ?
    ''', [diseaseId]);
    return List.generate(maps.length, (i) => Medicine.fromMap(maps[i]));
  }

  Future<void> updateDisease(Disease disease) async {
    final db = await _dbService.database;
    await db.update(
      'diseases',
      disease.toMap(),
      where: 'id = ?',
      whereArgs: [disease.id],
    );
  }

  Future<void> deleteDisease(String id) async {
    final db = await _dbService.database;
    await db.delete(
      'diseases',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> insertDisease(Disease disease, List<String> plantIds) async {
    final db = await _dbService.database;
    await db.transaction((txn) async {
      await txn.insert('diseases', disease.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
      for (var plantId in plantIds) {
        await txn.insert('plant_diseases', {
          'plant_id': plantId,
          'disease_id': disease.id,
        }, conflictAlgorithm: ConflictAlgorithm.ignore);
      }
    });
  }
}
