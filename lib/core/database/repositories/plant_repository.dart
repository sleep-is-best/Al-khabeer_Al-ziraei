import 'package:sqflite/sqflite.dart';
import '../database_service.dart';
import '../../../core/models/plant.dart';

class PlantRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<List<Plant>> getAllPlants() async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'plants',
      where: 'is_active = 1',
      orderBy: 'name_ar ASC',
    );
    return List.generate(maps.length, (i) => Plant.fromMap(maps[i]));
  }

  Future<Plant?> getPlantById(String id) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'plants',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return Plant.fromMap(maps.first);
  }

  Future<void> insertPlant(Plant plant) async {
    final db = await _dbService.database;
    await db.insert(
      'plants',
      plant.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updatePlant(Plant plant) async {
    final db = await _dbService.database;
    await db.update(
      'plants',
      plant.toMap(),
      where: 'id = ?',
      whereArgs: [plant.id],
    );
  }

  Future<void> deletePlant(String id) async {
    final db = await _dbService.database;
    await db.delete(
      'plants',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<Plant>> getPlantsByDiseaseId(String diseaseId) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.rawQuery('''
      SELECT p.* FROM plants p
      JOIN plant_diseases pd ON p.id = pd.plant_id
      WHERE pd.disease_id = ? AND p.is_active = 1
    ''', [diseaseId]);
    return List.generate(maps.length, (i) => Plant.fromMap(maps[i]));
  }
}
