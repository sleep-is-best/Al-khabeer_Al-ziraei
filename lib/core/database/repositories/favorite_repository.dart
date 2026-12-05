import '../database_service.dart';

enum FavoriteType { plant, disease }

class FavoriteRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<void> addFavorite(String targetId, FavoriteType type, {String? userId}) async {
    final db = await _dbService.database;
    await db.insert('favorites', {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'user_id': userId,
      'target_id': targetId,
      'target_type': type.name,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<void> removeFavorite(String targetId, {String? userId}) async {
    final db = await _dbService.database;
    await db.delete(
      'favorites',
      where: 'target_id = ? AND (user_id = ? OR user_id IS NULL)',
      whereArgs: [targetId, userId],
    );
  }

  Future<bool> isFavorite(String targetId, {String? userId}) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'favorites',
      where: 'target_id = ? AND (user_id = ? OR user_id IS NULL)',
      whereArgs: [targetId, userId],
    );
    return maps.isNotEmpty;
  }

  Future<List<String>> getFavoriteIds(FavoriteType type, {String? userId}) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'favorites',
      where: 'target_type = ? AND (user_id = ? OR user_id IS NULL)',
      whereArgs: [type.name, userId],
    );
    return maps.map((m) => m['target_id'] as String).toList();
  }
}
