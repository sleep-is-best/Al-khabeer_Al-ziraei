import 'package:sqflite/sqflite.dart';
import 'agricultural_data.dart';

class DatabaseSeeder {
  static Future<void> seed(Database db) async {
    final batch = db.batch();

    // 1. Seed Initial Users
    batch.insert('users', {
      'id': 'admin_system',
      'username': 'admin',
      'display_name': 'الخبير الزراعي (النظام)',
      'role': 'admin',
      'password_hash': 'system_default',
      'account_status': 'active'
    }, conflictAlgorithm: ConflictAlgorithm.ignore);

    batch.insert('users', {
      'id': 'Amr',
      'username': 'amr_editor',
      'display_name': 'عمرو (محرر بيانات)',
      'role': 'editor',
      'password_hash': 'system_default',
      'account_status': 'active'
    }, conflictAlgorithm: ConflictAlgorithm.ignore);

    // 2. Seed Plants
    for (var plant in plantsSeedData) {
      batch.insert('plants', plant, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    // 3. Seed Diseases
    for (var disease in diseasesSeedData) {
      batch.insert('diseases', disease, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    // 4. Seed Plant-Disease Relationships
    for (var pd in plantDiseasesSeedData) {
      batch.insert('plant_diseases', pd, conflictAlgorithm: ConflictAlgorithm.ignore);
    }

    // 5. Seed Prevention Methods
    for (var prev in preventionMethodsSeedData) {
      batch.insert('prevention_methods', prev, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    // 6. Seed Disease Prevention Relationships
    for (var dp in diseasePreventionSeedData) {
      batch.insert('disease_prevention', dp, conflictAlgorithm: ConflictAlgorithm.ignore);
    }

    // 7. Seed Medicines
    for (var med in medicinesSeedData) {
      batch.insert('medicines', med, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    // 8. Seed Medicine Uses
    for (var mu in medicineUsesSeedData) {
      batch.insert('medicine_uses', mu, conflictAlgorithm: ConflictAlgorithm.ignore);
    }

    await batch.commit(noResult: true);
  }
}
