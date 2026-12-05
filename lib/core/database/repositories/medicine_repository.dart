import 'package:sqflite/sqflite.dart';
import '../database_service.dart';
import '../../../core/models/medicine.dart';

class MedicineRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<List<Medicine>> getAllMedicines() async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query('medicines', orderBy: 'generic_name_ar ASC');
    return List.generate(maps.length, (i) => Medicine.fromMap(maps[i]));
  }

  Future<Medicine?> getMedicineById(String id) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'medicines',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return Medicine.fromMap(maps.first);
  }

  Future<List<Medicine>> getMedicinesForTreatment(String treatmentId) async {
    // Treatments table was removed in V4
    return [];
  }

  Future<List<Medicine>> getMedicinesForPrevention(String preventionId) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.rawQuery('''
      SELECT m.* FROM medicines m
      JOIN medicine_uses mu ON m.id = mu.medicine_id
      WHERE mu.prevention_id = ?
    ''', [preventionId]);
    return List.generate(maps.length, (i) => Medicine.fromMap(maps[i]));
  }

  Future<void> insertMedicine(Medicine medicine) async {
    final db = await _dbService.database;
    await db.insert('medicines', medicine.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> updateMedicine(Medicine medicine) async {
    final db = await _dbService.database;
    await db.update(
      'medicines',
      medicine.toMap(),
      where: 'id = ?',
      whereArgs: [medicine.id],
    );
  }

  Future<void> deleteMedicine(String id) async {
    final db = await _dbService.database;
    await db.delete(
      'medicines',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> linkMedicineToDisease(String diseaseId, String medicineId) async {
    final db = await _dbService.database;
    await db.insert('medicine_uses', {
      'id': 'mu_${DateTime.now().millisecondsSinceEpoch}_$medicineId',
      'medicine_id': medicineId,
      'disease_id': diseaseId,
      'usage_type': 'curative',
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> linkMedicineToUsage({
    required String medicineId,
    String? diseaseId,
    String? plantId,
    String? preventionId,
    String? usageType,
  }) async {
    final db = await _dbService.database;
    await db.insert('medicine_uses', {
      'medicine_id': medicineId,
      'disease_id': diseaseId,
      'plant_id': plantId,
      'prevention_id': preventionId,
      'usage_type': usageType,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
