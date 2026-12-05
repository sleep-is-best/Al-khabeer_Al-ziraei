import '../database_service.dart';
import '../../models/media.dart';

class MediaRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<void> insertMedia(MediaFile media) async {
    final db = await _dbService.database;
    await db.insert('media_files', media.toMap());
  }

  Future<MediaFile?> getMediaById(String id) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'media_files',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return MediaFile.fromMap(maps.first);
  }

  Future<void> linkDiseaseMedia(String diseaseId, String mediaId, {bool isRepresentative = false}) async {
    final db = await _dbService.database;
    await db.insert('disease_media', {
      'disease_id': diseaseId,
      'media_id': mediaId,
      'is_representative': isRepresentative ? 1 : 0,
    });
  }

  Future<List<MediaFile>> getDiseaseMedia(String diseaseId) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.rawQuery('''
      SELECT mf.* FROM media_files mf
      JOIN disease_media dm ON mf.id = dm.media_id
      WHERE dm.disease_id = ?
    ''', [diseaseId]);
    return maps.map((m) => MediaFile.fromMap(m)).toList();
  }
}
