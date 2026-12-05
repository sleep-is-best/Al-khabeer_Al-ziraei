import '../database_service.dart';

class SearchResult {
  final String id;
  final String type;
  final String name_ar;
  final String name_en;
  final String? scientific_name;
  final String? description;

  SearchResult({
    required this.id,
    required this.type,
    required this.name_ar,
    required this.name_en,
    this.scientific_name,
    this.description,
  });
}

class SearchRepository {
  final DatabaseService _dbService = DatabaseService();

  Future<List<SearchResult>> search(String query) async {
    final db = await _dbService.database;
    if (query.isEmpty) return [];

    try {
      // Try FTS5 Search first
      final List<Map<String, dynamic>> maps = await db.rawQuery('''
        SELECT * FROM agricultural_search 
        WHERE agricultural_search MATCH ?
        ORDER BY rank
      ''', [query.trim().isEmpty ? '' : '${query.trim()}*']);

      return List.generate(maps.length, (i) {
        return SearchResult(
          id: maps[i]['entity_id'] as String,
          type: maps[i]['entity_type'] as String,
          name_ar: maps[i]['name_ar'] as String,
          name_en: maps[i]['name_en'] as String,
          scientific_name: maps[i]['scientific_name'] as String?,
          description: maps[i]['description'] as String?,
        );
      });
    } catch (e) {
      print('FTS5 search failed, falling back to LIKE: $e');
      return _fallbackSearch(query);
    }
  }

  Future<List<SearchResult>> _fallbackSearch(String query) async {
    final db = await _dbService.database;
    final searchTerm = '%$query%';
    
    final List<SearchResult> results = [];

    // Search Plants
    final plants = await db.query(
      'plants',
      where: 'name_ar LIKE ? OR name_en LIKE ? OR scientific_name LIKE ? OR description LIKE ?',
      whereArgs: [searchTerm, searchTerm, searchTerm, searchTerm],
    );
    results.addAll(plants.map((m) => SearchResult(
      id: m['id'] as String,
      type: 'plant',
      name_ar: m['name_ar'] as String,
      name_en: m['name_en'] as String,
      scientific_name: m['scientific_name'] as String?,
      description: m['description'] as String?,
    )));

    // Search Diseases
    final diseases = await db.query(
      'diseases',
      where: 'name_ar LIKE ? OR name_en LIKE ? OR scientific_name LIKE ? OR description LIKE ?',
      whereArgs: [searchTerm, searchTerm, searchTerm, searchTerm],
    );
    results.addAll(diseases.map((m) => SearchResult(
      id: m['id'] as String,
      type: 'disease',
      name_ar: m['name_ar'] as String,
      name_en: m['name_en'] as String,
      scientific_name: m['scientific_name'] as String?,
      description: m['description'] as String?,
    )));

    // Search Medicines
    final medicines = await db.query(
      'medicines',
      where: 'generic_name_ar LIKE ? OR generic_name_en LIKE ? OR active_ingredient LIKE ? OR description LIKE ?',
      whereArgs: [searchTerm, searchTerm, searchTerm, searchTerm],
    );
    results.addAll(medicines.map((m) => SearchResult(
      id: m['id'] as String,
      type: 'medicine',
      name_ar: m['generic_name_ar'] as String,
      name_en: m['generic_name_en'] as String,
      scientific_name: m['active_ingredient'] as String?,
      description: m['description'] as String?,
    )));

    return results;
  }
}
