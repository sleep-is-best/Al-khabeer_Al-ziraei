import 'package:sqflite/sqflite.dart';
import '../database_service.dart';

class Source {
  final String id;
  final String title;
  final String? url;
  final String? author;

  const Source({
    required this.id,
    required this.title,
    this.url,
    this.author,
  });

  factory Source.fromMap(Map<String, dynamic> map) {
    return Source(
      id: map['id'] as String,
      title: map['title'] as String,
      url: map['url'] as String?,
      author: map['author'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'url': url,
      'author': author,
    };
  }
}

class SourceRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<void> insertSource(Source source) async {
    final db = await _dbService.database;
    await db.insert('sources', source.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Source>> getDiseaseSources(String diseaseId) async {
    final db = await _dbService.database;
    final List<Map<String, dynamic>> maps = await db.rawQuery('''
      SELECT s.* FROM sources s
      JOIN disease_sources ds ON s.id = ds.source_id
      WHERE ds.disease_id = ?
    ''', [diseaseId]);
    return maps.map((m) => Source.fromMap(m)).toList();
  }

  Future<void> linkDiseaseSource(String diseaseId, String sourceId) async {
    final db = await _dbService.database;
    await db.insert('disease_sources', {
      'disease_id': diseaseId,
      'source_id': sourceId,
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
  }
}
