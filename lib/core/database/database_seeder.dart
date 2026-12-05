import 'package:sqflite/sqflite.dart';
import 'database_service.dart';

class DatabaseSeeder {
  static Future<void> seed() async {
    final db = await DatabaseService().database;

    // Check if seeded
    final count = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM plant_categories'),
    );
    if (count != null && count > 0) return;

    await db.transaction((txn) async {
      // 1. Plant Categories
      await txn.insert('plant_categories', {'id': 'cat_fruits'});
      await txn.insert('plant_category_translations', {
        'category_id': 'cat_fruits',
        'language_code': 'en',
        'name': 'Fruits',
        'description': 'Edible fruits from trees or plants.'
      });
      await txn.insert('plant_category_translations', {
        'category_id': 'cat_fruits',
        'language_code': 'ar',
        'name': 'الفواكه',
        'description': 'الفواكه الصالحة للأكل من الأشجار أو النباتات.'
      });

      // 2. Plants
      await txn.insert('plants', {
        'id': 'plant_tomato',
        'category_id': 'cat_fruits',
        'scientific_name': 'Solanum lycopersicum'
      });
      await txn.insert('plant_translations', {
        'plant_id': 'plant_tomato',
        'language_code': 'en',
        'name': 'Tomato',
        'description': 'A widely grown vegetable/fruit.'
      });
      await txn.insert('plant_translations', {
        'plant_id': 'plant_tomato',
        'language_code': 'ar',
        'name': 'طماطم',
        'description': 'خضروات/فاكهة مزروعة على نطاق واسع.'
      });

      // 3. Pathogens
      await txn.insert('pathogens', {'id': 'path_fungus', 'type': 'Fungal'});
      await txn.insert('pathogen_translations', {
        'pathogen_id': 'path_fungus',
        'language_code': 'en',
        'name': 'Fungus'
      });
      await txn.insert('pathogen_translations', {
        'pathogen_id': 'path_fungus',
        'language_code': 'ar',
        'name': 'فطر'
      });

      // 4. Diseases
      await txn.insert('diseases', {
        'id': 'dis_late_blight',
        'pathogen_id': 'path_fungus',
        'scientific_name': 'Phytophthora infestans',
        'severity_level': 'critical'
      });
      await txn.insert('disease_translations', {
        'disease_id': 'dis_late_blight',
        'language_code': 'en',
        'name': 'Late Blight',
        'description': 'A devastating disease of tomato and potato.'
      });
      await txn.insert('disease_translations', {
        'disease_id': 'dis_late_blight',
        'language_code': 'ar',
        'name': 'اللفحة المتأخرة',
        'description': 'مرض مدمر للطماطم والبطاطس.'
      });

      // 5. Link Plant and Disease
      await txn.insert('plant_diseases', {
        'plant_id': 'plant_tomato',
        'disease_id': 'dis_late_blight'
      });

      // 6. Symptoms
      await txn.insert('symptoms', {'id': 'sym_dark_spots'});
      await txn.insert('symptom_translations', {
        'symptom_id': 'sym_dark_spots',
        'language_code': 'en',
        'name': 'Dark Water-Soaked Spots'
      });
      await txn.insert('symptom_translations', {
        'symptom_id': 'sym_dark_spots',
        'language_code': 'ar',
        'name': 'بقع داكنة مشبعة بالماء'
      });
      await txn.insert('disease_symptoms', {
        'disease_id': 'dis_late_blight',
        'symptom_id': 'sym_dark_spots'
      });

      // 7. Treatments
      await txn.insert('treatments', {'id': 'treat_fungicide'});
      await txn.insert('treatment_translations', {
        'treatment_id': 'treat_fungicide',
        'language_code': 'en',
        'description': 'Apply copper-based fungicides.'
      });
      await txn.insert('treatment_translations', {
        'treatment_id': 'treat_fungicide',
        'language_code': 'ar',
        'description': 'استخدام مبيدات فطرية تحتوي على النحاس.'
      });
      await txn.insert('disease_treatments', {
        'disease_id': 'dis_late_blight',
        'treatment_id': 'treat_fungicide'
      });
    });
  }
}
