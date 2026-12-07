import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:agricultural_expert/core/database/database_service.dart';
import 'package:agricultural_expert/core/database/agricultural_data.dart';

void main() {
  // Initialize FFI for sqflite
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  group('Database Seeding & FTS5 Tests', () {
    late DatabaseService dbService;

    setUp(() {
      dbService = DatabaseService();
    });

    test('Database should seed successfully and FTS5 should be functional', () async {
      final db = await dbService.database;

      // Check stats
      final stats = await dbService.getDatabaseStats();
      print('Database Stats: $stats');

      expect(stats['plants'], plantsSeedData.length);
      expect(stats['diseases'], diseasesSeedData.length);
      expect(stats['medicines'], medicinesSeedData.length);

      // Test FTS5 search
      // Using 'القمح' (Wheat) as a test query for Arabic
      final results = await db.rawQuery(
        "SELECT * FROM agricultural_search WHERE agricultural_search MATCH 'القمح' ORDER BY rank"
      );

      print('Search results for "القمح": ${results.length}');
      for (var row in results) {
        print('Found: ${row['name_ar']} (${row['entity_type']})');
      }

      expect(results.isNotEmpty, true);
    });
  });
}
