import 'dart:io';

import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../models/app_settings.dart';
import '../../models/batch_material.dart';
import '../../models/batch_output.dart';
import '../../models/batch_phase.dart';
import '../../models/compost_batch.dart';
import '../../models/compost_recipe.dart';
import '../../models/recipe_material.dart';
import '../../models/reminder_item.dart';
import '../seed/seed_data.dart';

class DatabaseHelper {
  DatabaseHelper._internal();

  static final DatabaseHelper instance = DatabaseHelper._internal();
  Database? _database;

  Future<void> initialize() async {
    await database;
  }

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;

    final supportDirectory = await getApplicationSupportDirectory();
    if (!await supportDirectory.exists()) {
      await Directory(supportDirectory.path).create(recursive: true);
    }
    final databasePath = path.join(supportDirectory.path, 'compost_timer.db');

    _database = await openDatabase(
      databasePath,
      version: 1,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: (db, version) async {
        await _createTables(db);
        await _seedInitialData(db);
      },
      onOpen: (db) async {
        await _ensureSeedData(db);
      },
    );

    return _database!;
  }

  Future<void> _createTables(Database db) async {
    await db.execute('''
      CREATE TABLE compost_recipes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        recipe_name TEXT NOT NULL,
        category TEXT NOT NULL,
        suitable_for TEXT NOT NULL,
        description TEXT NOT NULL,
        preparation_steps TEXT NOT NULL,
        layering_process TEXT NOT NULL,
        moisture_guidance TEXT NOT NULL,
        turning_interval TEXT NOT NULL,
        total_days INTEGER NOT NULL,
        expected_yield_percent REAL NOT NULL,
        precautions TEXT NOT NULL,
        ready_signs TEXT NOT NULL,
        usage_guide TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE recipe_materials (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        recipe_id INTEGER NOT NULL,
        material_name TEXT NOT NULL,
        material_category TEXT NOT NULL,
        quantity REAL NOT NULL,
        unit TEXT NOT NULL,
        FOREIGN KEY(recipe_id) REFERENCES compost_recipes(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE compost_batches (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        batch_name TEXT NOT NULL,
        recipe_id INTEGER,
        compost_type TEXT NOT NULL,
        method TEXT NOT NULL,
        start_date TEXT NOT NULL,
        location TEXT NOT NULL,
        current_phase TEXT NOT NULL,
        moisture_level TEXT NOT NULL,
        estimated_ready_date TEXT NOT NULL,
        notes TEXT NOT NULL,
        expected_duration INTEGER NOT NULL,
        turning_frequency TEXT NOT NULL,
        estimated_final_output REAL NOT NULL,
        FOREIGN KEY(recipe_id) REFERENCES compost_recipes(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE batch_materials (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        batch_id INTEGER NOT NULL,
        material_name TEXT NOT NULL,
        category TEXT NOT NULL,
        quantity REAL NOT NULL,
        unit TEXT NOT NULL,
        moisture_type TEXT NOT NULL,
        role TEXT NOT NULL,
        FOREIGN KEY(batch_id) REFERENCES compost_batches(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE batch_phases (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        batch_id INTEGER NOT NULL,
        phase_name TEXT NOT NULL,
        phase_start_date TEXT NOT NULL,
        phase_end_date TEXT,
        expected_days INTEGER NOT NULL,
        status TEXT NOT NULL,
        recommended_action TEXT NOT NULL,
        notes TEXT NOT NULL,
        FOREIGN KEY(batch_id) REFERENCES compost_batches(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE batch_outputs (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        batch_id INTEGER NOT NULL UNIQUE,
        final_compost_qty REAL NOT NULL,
        semi_ready_qty REAL NOT NULL,
        rejected_qty REAL NOT NULL,
        output_date TEXT NOT NULL,
        quality TEXT NOT NULL,
        color TEXT NOT NULL,
        smell TEXT NOT NULL,
        texture TEXT NOT NULL,
        remarks TEXT NOT NULL,
        FOREIGN KEY(batch_id) REFERENCES compost_batches(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE reminders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        batch_id INTEGER NOT NULL,
        title TEXT NOT NULL,
        reminder_date TEXT NOT NULL,
        type TEXT NOT NULL,
        status TEXT NOT NULL,
        FOREIGN KEY(batch_id) REFERENCES compost_batches(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE settings (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        language TEXT NOT NULL,
        theme TEXT NOT NULL,
        notifications_enabled INTEGER NOT NULL,
        preferred_unit TEXT NOT NULL
      )
    ''');
  }

  Future<void> _seedInitialData(Database db) async {
    final recipeSeeds = SeedData.generateRecipeSeeds();
    for (final seed in recipeSeeds) {
      final recipeId = await db.insert('compost_recipes', seed.recipe);
      for (final material in seed.materials) {
        await db.insert('recipe_materials', {
          ...material,
          'recipe_id': recipeId,
        });
      }
    }

    final demoBatches = SeedData.demoBatches();
    for (final batch in demoBatches) {
      final batchId = await db.insert('compost_batches', batch.toMap());

      for (final material in SeedData.demoBatchMaterials(batchId)) {
        await db.insert('batch_materials', material.toMap());
      }

      for (final phase in SeedData.buildInitialPhases(
        batchId: batchId,
        startDate: batch.startDate,
        totalDays: batch.expectedDuration,
        currentPhase: batch.currentPhase,
      )) {
        await db.insert('batch_phases', phase.toMap());
      }

      for (final reminder in SeedData.buildDefaultReminders(
        batchId: batchId,
        startDate: batch.startDate,
        totalDays: batch.expectedDuration,
      )) {
        await db.insert('reminders', reminder.toMap());
      }

      if (batchId == 3) {
        await db.insert('batch_outputs', {
          'batch_id': batchId,
          'final_compost_qty': 18.5,
          'semi_ready_qty': 2.2,
          'rejected_qty': 0.8,
          'output_date': DateTime.now()
              .subtract(const Duration(days: 1))
              .toIso8601String(),
          'quality': 'Premium',
          'color': 'गडद तपकिरी',
          'smell': 'मातीसारखा',
          'texture': 'भुसभुशीत',
          'remarks':
              'डेमो बॅच कच्च्या मालापासून अंतिम उत्पादनापर्यंत पूर्ण नोंदीसह.',
        });
      }
    }

    await db.insert('settings', AppSettings.defaults().toMap());
  }

  Future<void> _ensureSeedData(Database db) async {
    final recipeCount =
        ((await db.rawQuery(
                  'SELECT COUNT(*) AS count FROM compost_recipes',
                )).first['count']
                as num?)
            ?.toInt() ??
        0;
    final settingsCount =
        ((await db.rawQuery(
                  'SELECT COUNT(*) AS count FROM settings',
                )).first['count']
                as num?)
            ?.toInt() ??
        0;

    if (recipeCount == 0 || settingsCount == 0) {
      await _seedInitialData(db);
    }
  }

  Future<List<CompostRecipe>> getRecipes() async {
    final db = await database;
    final recipeRows = await db.query(
      'compost_recipes',
      orderBy: 'total_days ASC, id ASC',
    );
    final materialRows = await db.query(
      'recipe_materials',
      orderBy: 'recipe_id ASC, id ASC',
    );

    final materialsByRecipe = <int, List<RecipeMaterial>>{};
    for (final row in materialRows) {
      final material = RecipeMaterial.fromMap(row);
      materialsByRecipe
          .putIfAbsent(material.recipeId ?? 0, () => [])
          .add(material);
    }

    return recipeRows
        .map(
          (row) => CompostRecipe.fromMap(
            row,
            materials: materialsByRecipe[row['id'] as int? ?? 0] ?? const [],
          ),
        )
        .toList();
  }

  Future<List<CompostBatch>> getBatches() async {
    final db = await database;
    final rows = await db.query('compost_batches', orderBy: 'start_date DESC');
    return rows.map(CompostBatch.fromMap).toList();
  }

  Future<List<BatchMaterial>> getBatchMaterials() async {
    final db = await database;
    final rows = await db.query(
      'batch_materials',
      orderBy: 'batch_id ASC, id ASC',
    );
    return rows.map(BatchMaterial.fromMap).toList();
  }

  Future<List<BatchPhase>> getBatchPhases() async {
    final db = await database;
    final rows = await db.query(
      'batch_phases',
      orderBy: 'batch_id ASC, id ASC',
    );
    return rows.map(BatchPhase.fromMap).toList();
  }

  Future<List<BatchOutput>> getBatchOutputs() async {
    final db = await database;
    final rows = await db.query('batch_outputs', orderBy: 'output_date DESC');
    return rows.map(BatchOutput.fromMap).toList();
  }

  Future<List<ReminderItem>> getReminders() async {
    final db = await database;
    final rows = await db.query('reminders', orderBy: 'reminder_date ASC');
    return rows.map(ReminderItem.fromMap).toList();
  }

  Future<AppSettings> getSettings() async {
    final db = await database;
    final rows = await db.query('settings', limit: 1);
    if (rows.isEmpty) {
      return AppSettings.defaults();
    }
    return AppSettings.fromMap(rows.first);
  }

  Future<void> upsertSettings(AppSettings settings) async {
    final db = await database;
    final currentRows = await db.query('settings', limit: 1);
    if (currentRows.isEmpty) {
      await db.insert('settings', settings.toMap());
    } else {
      await db.update(
        'settings',
        settings.copyWith(id: currentRows.first['id'] as int).toMap(),
        where: 'id = ?',
        whereArgs: [currentRows.first['id']],
      );
    }
  }

  Future<int> insertBatch(CompostBatch batch) async {
    final db = await database;
    return db.insert('compost_batches', batch.toMap());
  }

  Future<void> insertBatchMaterial(BatchMaterial material) async {
    final db = await database;
    await db.insert('batch_materials', material.toMap());
  }

  Future<void> insertReminder(ReminderItem reminder) async {
    final db = await database;
    await db.insert('reminders', reminder.toMap());
  }

  Future<void> insertPhase(BatchPhase phase) async {
    final db = await database;
    await db.insert('batch_phases', phase.toMap());
  }

  Future<void> upsertBatchPhase(BatchPhase phase) async {
    final db = await database;
    if (phase.id != null) {
      await db.update(
        'batch_phases',
        phase.toMap(),
        where: 'id = ?',
        whereArgs: [phase.id],
      );
      return;
    }

    final existing = await db.query(
      'batch_phases',
      where: 'batch_id = ? AND phase_name = ?',
      whereArgs: [phase.batchId, phase.phaseName],
      limit: 1,
    );

    if (existing.isNotEmpty) {
      await db.update(
        'batch_phases',
        phase.copyWith(id: existing.first['id'] as int).toMap(),
        where: 'id = ?',
        whereArgs: [existing.first['id']],
      );
    } else {
      await db.insert('batch_phases', phase.toMap());
    }
  }

  Future<void> upsertBatchOutput(BatchOutput output) async {
    final db = await database;
    final existing = await db.query(
      'batch_outputs',
      where: 'batch_id = ?',
      whereArgs: [output.batchId],
      limit: 1,
    );

    if (existing.isEmpty) {
      await db.insert('batch_outputs', output.toMap());
    } else {
      await db.update(
        'batch_outputs',
        output.copyWith(id: existing.first['id'] as int).toMap(),
        where: 'id = ?',
        whereArgs: [existing.first['id']],
      );
    }
  }

  Future<void> updateBatchCurrentPhase(int batchId, String phaseName) async {
    final db = await database;
    await db.update(
      'compost_batches',
      {'current_phase': phaseName},
      where: 'id = ?',
      whereArgs: [batchId],
    );
  }

  Future<void> deleteBatch(int batchId) async {
    final db = await database;
    await db.delete('compost_batches', where: 'id = ?', whereArgs: [batchId]);
  }
}
