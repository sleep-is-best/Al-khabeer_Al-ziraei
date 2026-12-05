import 'package:sqflite/sqflite.dart';
import 'database_service.dart';
import 'agricultural_data.dart';

class DatabaseSeeder {
  static Future<void> seed(Database db) async {
    // 1. Seed Default Admin User
    await db.insert('users', {
      'id': 'admin_system',
      'username': 'admin',
      'display_name': 'الخبير الزراعي (النظام)',
      'role': 'admin',
      'password_hash': 'system_default',
      'account_status': 'active'
    }, conflictAlgorithm: ConflictAlgorithm.ignore);

    // 2. Seed Plants
    for (var plant in AgriculturalData.plants) {
      await db.insert('plants', plant, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    // 3. Seed Diseases
    for (var disease in AgriculturalData.diseases) {
      await db.insert('diseases', disease, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    // 4. Seed Plant-Disease Relationships
    for (var pd in AgriculturalData.plantDiseases) {
      await db.insert('plant_diseases', pd, conflictAlgorithm: ConflictAlgorithm.ignore);
    }

    // 5. Seed Prevention Methods
    for (var prev in AgriculturalData.preventionMethods) {
      await db.insert('prevention_methods', prev, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    // 6. Seed Disease Prevention Relationships
    for (var dp in AgriculturalData.diseasePrevention) {
      await db.insert('disease_prevention', dp, conflictAlgorithm: ConflictAlgorithm.ignore);
    }

    // 7. Seed Medicines
    for (var med in AgriculturalData.medicines) {
      await db.insert('medicines', med, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    // 8. Seed Medicine Uses
    for (var mu in AgriculturalData.medicineUses) {
      await db.insert('medicine_uses', mu, conflictAlgorithm: ConflictAlgorithm.ignore);
    }
  }
}
