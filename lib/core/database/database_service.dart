import 'dart:io';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import 'agricultural_data.dart';
import 'database_seeder.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  static Database? _database;

  factory DatabaseService() => _instance;

  DatabaseService._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'agricultural_expert_v4.db'); // تحديث الاسم لضمان بناء نسخة جديدة تماماً

    final db = await openDatabase(
      path,
      version: 4,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
    );

    // فحص سريع: إذا كانت الجداول فارغة، قم بالتهجير فوراً
    final count = Sqflite.firstIntValue(await db.rawQuery('SELECT COUNT(*) FROM plants'));
    if (count == 0) {
      print('Database empty, seeding data...');
      await DatabaseSeeder.seed(db);
      await refreshSearchIndex();
    }

    return db;
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await _createChatTables(db);
    }
    if (oldVersion < 3) {
      await _clearAllData(db);
      await _seedInitialData(db);
    }
    if (oldVersion < 4) {
      await _clearAllData(db);
      await _seedInitialData(db);
      
      // Ensure FTS5 search table exists after upgrade
      if (await isFts5Supported(db)) {
        await db.execute('DROP TABLE IF EXISTS agricultural_search');
        await db.execute('''
          CREATE VIRTUAL TABLE agricultural_search USING fts5(
            entity_id,
            entity_type,
            name_ar,
            name_en,
            scientific_name,
            description,
            additional_info,
            tokenize='unicode61'
          )
        ''');
        await _createSearchTriggers(db);
        await refreshSearchIndex();
      }
    }
  }

  Future<void> _clearAllData(Database db) async {
    final tables = [
      'plants', 'diseases', 'plant_diseases',
      'prevention_methods', 'disease_prevention',
      'medicines', 'medicine_uses', 'media_files',
      'chat_conversations', 'chat_messages',
      'diagnosis_history', 'users'
    ];
    for (var table in tables) {
      try {
        await db.delete(table);
      } catch (e) {
        print('Error clearing table $table: $e');
      }
    }
  }

  /// Public method to clear all data from the app
  Future<void> clearDatabase() async {
    final db = await database;
    await _clearAllData(db);
    await refreshSearchIndex();
  }

  Future<void> _createChatTables(Database db) async {
    // Merged Chat Table
    await db.execute('''
      CREATE TABLE chat_conversations (
        id TEXT PRIMARY KEY,
        user_id TEXT,
        title TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE SET NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE chat_messages (
        id TEXT PRIMARY KEY,
        conversation_id TEXT NOT NULL,
        role TEXT NOT NULL,
        content TEXT NOT NULL,
        timestamp TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (conversation_id) REFERENCES chat_conversations (id) ON DELETE CASCADE
      )
    ''');
  }

  Future<void> _onCreate(Database db, int version) async {
    // A. Plants Table
    await db.execute('''
      CREATE TABLE plants (
        id TEXT PRIMARY KEY,
        name_ar TEXT NOT NULL,
        name_en TEXT NOT NULL,
        scientific_name TEXT,
        local_names TEXT,
        description TEXT,
        plant_family TEXT,
        plant_type TEXT,
        origin TEXT,
        suitable_climate TEXT,
        suitable_soil TEXT,
        irrigation_requirements TEXT,
        cultivation_information TEXT,
        general_notes TEXT,
        image_path TEXT,
        is_active INTEGER DEFAULT 1,
        source TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (source) REFERENCES users (id) ON DELETE SET NULL
      )
    ''');

    // B. Diseases Table
    await db.execute('''
      CREATE TABLE diseases (
        id TEXT PRIMARY KEY,
        name_ar TEXT NOT NULL,
        name_en TEXT NOT NULL,
        scientific_name TEXT,
        disease_code TEXT,
        description TEXT,
        disease_category TEXT,
        severity_level TEXT,
        affected_plant_parts TEXT,
        symptoms_description TEXT,
        causes_description TEXT,
        favorable_conditions TEXT,
        transmission_method TEXT,
        environmental_factors TEXT,
        disease_development TEXT,
        general_notes TEXT,
        primary_image_path TEXT,
        is_active INTEGER DEFAULT 1,
        source TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (source) REFERENCES users (id) ON DELETE SET NULL
      )
    ''');

    // C. Plant Diseases Relationship Table
    await db.execute('''
      CREATE TABLE plant_diseases (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        plant_id TEXT NOT NULL,
        disease_id TEXT NOT NULL,
        disease_notes TEXT,
        risk_level TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (plant_id) REFERENCES plants (id) ON DELETE CASCADE,
        FOREIGN KEY (disease_id) REFERENCES diseases (id) ON DELETE CASCADE,
        UNIQUE(plant_id, disease_id)
      )
    ''');

    // G. Prevention Methods Table & Relationship
    await db.execute('''
      CREATE TABLE prevention_methods (
        id TEXT PRIMARY KEY,
        name_ar TEXT NOT NULL,
        name_en TEXT NOT NULL,
        prevention_type TEXT,
        description TEXT,
        implementation_steps TEXT,
        recommended_timing TEXT,
        frequency TEXT,
        precautions TEXT,
        image_path TEXT,
        source TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (source) REFERENCES users (id) ON DELETE SET NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE disease_prevention (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        disease_id TEXT NOT NULL,
        prevention_id TEXT NOT NULL,
        priority INTEGER DEFAULT 0,
        additional_notes TEXT,
        FOREIGN KEY (disease_id) REFERENCES diseases (id) ON DELETE CASCADE,
        FOREIGN KEY (prevention_id) REFERENCES prevention_methods (id) ON DELETE CASCADE,
        UNIQUE(disease_id, prevention_id)
      )
    ''');

    // H. Medicines and Pesticides Table
    await db.execute('''
      CREATE TABLE medicines (
        id TEXT PRIMARY KEY,
        generic_name_ar TEXT NOT NULL,
        generic_name_en TEXT NOT NULL,
        active_ingredient TEXT,
        trade_name_ar TEXT,
        trade_name_en TEXT,
        manufacturer TEXT,
        formulation TEXT,
        concentration TEXT,
        medicine_type TEXT,
        mode_of_action TEXT,
        target_pests_or_diseases TEXT,
        application_method TEXT,
        dosage_information TEXT,
        application_interval TEXT,
        safety_precautions TEXT,
        protective_equipment TEXT,
        pre_harvest_interval TEXT,
        storage_conditions TEXT,
        registration_information TEXT,
        description TEXT,
        image_path TEXT,
        source TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (source) REFERENCES users (id) ON DELETE SET NULL
      )
    ''');

    // I. Medicine Uses Table
    await db.execute('''
      CREATE TABLE medicine_uses (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        medicine_id TEXT NOT NULL,
        disease_id TEXT,
        plant_id TEXT,
        prevention_id TEXT,
        usage_type TEXT,
        application_method TEXT,
        dosage TEXT,
        application_interval TEXT,
        instructions TEXT,
        warnings TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (medicine_id) REFERENCES medicines (id) ON DELETE CASCADE,
        FOREIGN KEY (disease_id) REFERENCES diseases (id) ON DELETE SET NULL,
        FOREIGN KEY (plant_id) REFERENCES plants (id) ON DELETE SET NULL,
        FOREIGN KEY (prevention_id) REFERENCES prevention_methods (id) ON DELETE SET NULL
      )
    ''');

    // J. Users Table
    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        username TEXT UNIQUE NOT NULL,
        display_name TEXT,
        email TEXT UNIQUE,
        password_hash TEXT NOT NULL,
        profile_image TEXT,
        role TEXT DEFAULT 'user',
        account_status TEXT DEFAULT 'active',
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
        last_login TEXT
      )
    ''');

    // M. Media Files Table
    await db.execute('''
      CREATE TABLE media_files (
        id TEXT PRIMARY KEY,
        file_name TEXT,
        original_name TEXT,
        file_path TEXT NOT NULL,
        file_type TEXT,
        mime_type TEXT,
        file_size INTEGER,
        checksum TEXT,
        related_entity_type TEXT,
        related_entity_id TEXT,
        is_primary INTEGER DEFAULT 0,
        caption TEXT,
        source TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (source) REFERENCES users (id) ON DELETE SET NULL
      )
    ''');

    // N. Diagnosis History (Merged Sessions and Predictions)
    await db.execute('''
      CREATE TABLE diagnosis_history (
        id TEXT PRIMARY KEY,
        user_id TEXT,
        image_path TEXT NOT NULL,
        disease_id TEXT,
        confidence REAL,
        class_index INTEGER,
        feedback_rating INTEGER,
        feedback_notes TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE SET NULL,
        FOREIGN KEY (disease_id) REFERENCES diseases (id) ON DELETE SET NULL
      )
    ''');

    // O. Chat Tables
    await _createChatTables(db);

    // FTS5 Search Tables
    if (await isFts5Supported(db)) {
      try {
        await db.execute('''
          CREATE VIRTUAL TABLE agricultural_search USING fts5(
            entity_id,
            entity_type,
            name_ar,
            name_en,
            scientific_name,
            description,
            additional_info,
            tokenize='unicode61'
          )
        ''');

        // Triggers to keep FTS table in sync
        await _createSearchTriggers(db);
      } catch (e) {
        print('Warning: Failed to create FTS5 table or triggers: $e');
      }
    } else {
      print('Warning: FTS5 not supported, search index will not be created.');
    }

    // Seed Initial Data - Moved after FTS triggers so initial data is indexed
    await _seedInitialData(db);
  }

  Future<void> refreshSearchIndex() async {
    if (!await isFts5Supported()) return;

    final db = await database;
    try {
      await db.transaction((txn) async {
        await txn.delete('agricultural_search');

        await txn.execute('''
          INSERT INTO agricultural_search(entity_id, entity_type, name_ar, name_en, scientific_name, description, additional_info)
          SELECT id, 'plant', name_ar, name_en, scientific_name, description, local_names FROM plants;
        ''');

        await txn.execute('''
          INSERT INTO agricultural_search(entity_id, entity_type, name_ar, name_en, scientific_name, description, additional_info)
          SELECT id, 'disease', name_ar, name_en, scientific_name, description, symptoms_description FROM diseases;
        ''');

        await txn.execute('''
          INSERT INTO agricultural_search(entity_id, entity_type, name_ar, name_en, scientific_name, description, additional_info)
          SELECT id, 'medicine', generic_name_ar, generic_name_en, active_ingredient, description, trade_name_en FROM medicines;
        ''');

        await txn.execute('''
          INSERT INTO agricultural_search(entity_id, entity_type, name_ar, name_en, scientific_name, description, additional_info)
          SELECT id, 'prevention', name_ar, name_en, prevention_type, description, implementation_steps FROM prevention_methods;
        ''');
      });
    } catch (e) {
      print('Failed to refresh search index: $e');
    }
  }

  Future<bool> isFts5Supported([Database? db]) async {
    try {
      final targetDb = db ?? await database;
      await targetDb.execute('CREATE VIRTUAL TABLE IF NOT EXISTS fts5_test USING fts5(content)');
      await targetDb.execute('DROP TABLE fts5_test');
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<void> _createSearchTriggers(Database db) async {
    // Plant triggers
    await db.execute('''
      CREATE TRIGGER plant_after_insert AFTER INSERT ON plants BEGIN
        INSERT INTO agricultural_search(entity_id, entity_type, name_ar, name_en, scientific_name, description, additional_info)
        VALUES (new.id, 'plant', new.name_ar, new.name_en, new.scientific_name, new.description, new.local_names);
      END;
    ''');

    await db.execute('''
      CREATE TRIGGER plant_after_update AFTER UPDATE ON plants BEGIN
        UPDATE agricultural_search SET 
          name_ar = new.name_ar, 
          name_en = new.name_en, 
          scientific_name = new.scientific_name, 
          description = new.description, 
          additional_info = new.local_names
        WHERE entity_id = old.id AND entity_type = 'plant';
      END;
    ''');

    await db.execute('''
      CREATE TRIGGER plant_after_delete AFTER DELETE ON plants BEGIN
        DELETE FROM agricultural_search WHERE entity_id = old.id AND entity_type = 'plant';
      END;
    ''');

    // Disease triggers
    await db.execute('''
      CREATE TRIGGER disease_after_insert AFTER INSERT ON diseases BEGIN
        INSERT INTO agricultural_search(entity_id, entity_type, name_ar, name_en, scientific_name, description, additional_info)
        VALUES (new.id, 'disease', new.name_ar, new.name_en, new.scientific_name, new.description, new.symptoms_description);
      END;
    ''');

    await db.execute('''
      CREATE TRIGGER disease_after_update AFTER UPDATE ON diseases BEGIN
        UPDATE agricultural_search SET 
          name_ar = new.name_ar, 
          name_en = new.name_en, 
          scientific_name = new.scientific_name, 
          description = new.description, 
          additional_info = new.symptoms_description
        WHERE entity_id = old.id AND entity_type = 'disease';
      END;
    ''');

    await db.execute('''
      CREATE TRIGGER disease_after_delete AFTER DELETE ON diseases BEGIN
        DELETE FROM agricultural_search WHERE entity_id = old.id AND entity_type = 'disease';
      END;
    ''');

    // Medicine triggers
    await db.execute('''
      CREATE TRIGGER medicine_after_insert AFTER INSERT ON medicines BEGIN
        INSERT INTO agricultural_search(entity_id, entity_type, name_ar, name_en, scientific_name, description, additional_info)
        VALUES (new.id, 'medicine', new.generic_name_ar, new.generic_name_en, new.active_ingredient, new.description, new.trade_name_en);
      END;
    ''');

    await db.execute('''
      CREATE TRIGGER medicine_after_update AFTER UPDATE ON medicines BEGIN
        UPDATE agricultural_search SET 
          name_ar = new.generic_name_ar, 
          name_en = new.generic_name_en, 
          scientific_name = new.active_ingredient, 
          description = new.description, 
          additional_info = new.trade_name_en
        WHERE entity_id = old.id AND entity_type = 'medicine';
      END;
    ''');

    await db.execute('''
      CREATE TRIGGER medicine_after_delete AFTER DELETE ON medicines BEGIN
        DELETE FROM agricultural_search WHERE entity_id = old.id AND entity_type = 'medicine';
      END;
    ''');

    // Prevention Method triggers
    await db.execute('''
      CREATE TRIGGER prevention_after_insert AFTER INSERT ON prevention_methods BEGIN
        INSERT INTO agricultural_search(entity_id, entity_type, name_ar, name_en, scientific_name, description, additional_info)
        VALUES (new.id, 'prevention', new.name_ar, new.name_en, new.prevention_type, new.description, new.implementation_steps);
      END;
    ''');

    await db.execute('''
      CREATE TRIGGER prevention_after_update AFTER UPDATE ON prevention_methods BEGIN
        UPDATE agricultural_search SET 
          name_ar = new.name_ar, 
          name_en = new.name_en, 
          scientific_name = new.prevention_type, 
          description = new.description, 
          additional_info = new.implementation_steps
        WHERE entity_id = old.id AND entity_type = 'prevention';
      END;
    ''');

    await db.execute('''
      CREATE TRIGGER prevention_after_delete AFTER DELETE ON prevention_methods BEGIN
        DELETE FROM agricultural_search WHERE entity_id = old.id AND entity_type = 'prevention';
      END;
    ''');
  }

  Future<void> backupDatabase() async {
    final db = await database;
    await db.close();
    final dbFolder = await getDatabasesPath();
    final dbFile = File(join(dbFolder, 'agricultural_expert_v3.db'));

    final appDocDir = await getApplicationDocumentsDirectory();
    final backupPath = join(appDocDir.path, 'backups');
    await Directory(backupPath).create(recursive: true);

    final now = DateTime.now().toIso8601String().replaceAll(':', '-');
    await dbFile.copy(join(backupPath, 'backup_$now.db'));

    // Reopen database
    _database = await _initDatabase();
  }

  Future<void> _seedInitialData(Database db) async {
    await DatabaseSeeder.seed(db);
  }

  Future<Map<String, int>> getDatabaseStats() async {
    final db = await database;
    final tables = [
      'plants',
      'diseases',
      'prevention_methods',
      'medicines',
      'users',
      'chat_conversations',
      'chat_messages',
      'diagnosis_history'
    ];

    Map<String, int> stats = {};
    for (var table in tables) {
      try {
        final count = Sqflite.firstIntValue(
          await db.rawQuery('SELECT COUNT(*) FROM $table'),
        );
        stats[table] = count ?? 0;
      } catch (e) {
        stats[table] = -1; // Indicate error for this table
      }
    }
    return stats;
  }
}
