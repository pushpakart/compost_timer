import 'package:flutter/foundation.dart';

import '../data/database/database_helper.dart';
import '../data/seed/seed_data.dart';
import '../data/services/export_service.dart';
import '../models/app_settings.dart';
import '../models/batch_material.dart';
import '../models/batch_output.dart';
import '../models/batch_phase.dart';
import '../models/compost_batch.dart';
import '../models/compost_recipe.dart';
import '../models/reminder_item.dart';

class AppState extends ChangeNotifier {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;

  bool isLoading = true;
  AppSettings settings = AppSettings.defaults();
  List<CompostRecipe> recipes = [];
  List<CompostBatch> batches = [];
  Map<int, List<BatchMaterial>> materialsByBatch = {};
  Map<int, List<BatchPhase>> phasesByBatch = {};
  Map<int, BatchOutput> outputsByBatch = {};
  List<ReminderItem> reminders = [];

  Future<void> initialize() async {
    await _databaseHelper.initialize();
    await refresh();
  }

  Future<void> refresh() async {
    isLoading = true;
    notifyListeners();

    settings = await _databaseHelper.getSettings();
    recipes = await _databaseHelper.getRecipes();
    batches = await _databaseHelper.getBatches();

    final materials = await _databaseHelper.getBatchMaterials();
    final phases = await _databaseHelper.getBatchPhases();
    final outputs = await _databaseHelper.getBatchOutputs();
    reminders = await _databaseHelper.getReminders();

    materialsByBatch = {};
    for (final material in materials) {
      materialsByBatch.putIfAbsent(material.batchId, () => []).add(material);
    }

    phasesByBatch = {};
    for (final phase in phases) {
      phasesByBatch.putIfAbsent(phase.batchId, () => []).add(phase);
    }

    outputsByBatch = {for (final output in outputs) output.batchId: output};

    isLoading = false;
    notifyListeners();
  }

  List<CompostBatch> get activeBatches => batches
      .where(
        (batch) =>
            !outputsByBatch.containsKey(batch.id) &&
            batch.currentPhase != 'Ready Compost',
      )
      .toList();

  List<CompostBatch> get completedBatches => batches
      .where(
        (batch) =>
            outputsByBatch.containsKey(batch.id) ||
            batch.currentPhase == 'Ready Compost',
      )
      .toList();

  List<ReminderItem> get todayReminders {
    final today = DateTime.now();
    return reminders.where((reminder) {
      return reminder.reminderDate.year == today.year &&
          reminder.reminderDate.month == today.month &&
          reminder.reminderDate.day == today.day;
    }).toList();
  }

  CompostRecipe? recipeById(int? id) {
    return recipes
        .where((recipe) => recipe.id == id)
        .cast<CompostRecipe?>()
        .firstWhere((recipe) => recipe != null, orElse: () => null);
  }

  CompostBatch? batchById(int batchId) {
    return batches
        .where((batch) => batch.id == batchId)
        .cast<CompostBatch?>()
        .firstWhere((batch) => batch != null, orElse: () => null);
  }

  List<BatchMaterial> materialsForBatch(int batchId) {
    return materialsByBatch[batchId] ?? const [];
  }

  List<BatchPhase> phasesForBatch(int batchId) {
    final phases = phasesByBatch[batchId] ?? const [];
    phases.sort((a, b) => a.phaseStartDate.compareTo(b.phaseStartDate));
    return phases;
  }

  BatchOutput? outputForBatch(int batchId) {
    return outputsByBatch[batchId];
  }

  List<String> get recipeCategories {
    return recipes.map((recipe) => recipe.category).toSet().toList()..sort();
  }

  double totalRawQuantityForBatch(int batchId) {
    return materialsForBatch(
      batchId,
    ).fold<double>(0, (sum, item) => sum + item.quantity);
  }

  double waterInputForBatch(int batchId) {
    return materialsForBatch(batchId)
        .where((item) => item.category == 'Moisture source')
        .fold<double>(0, (sum, item) => sum + item.quantity);
  }

  double finalCompostForBatch(int batchId) {
    return outputForBatch(batchId)?.finalCompostQty ?? 0;
  }

  double semiReadyForBatch(int batchId) {
    return outputForBatch(batchId)?.semiReadyQty ?? 0;
  }

  double rejectedForBatch(int batchId) {
    return outputForBatch(batchId)?.rejectedQty ?? 0;
  }

  double decompositionEfficiencyForBatch(int batchId) {
    final rawQty = totalRawQuantityForBatch(batchId);
    if (rawQty == 0) {
      return 0;
    }
    return (finalCompostForBatch(batchId) / rawQty) * 100;
  }

  double weightReductionForBatch(int batchId) {
    return totalRawQuantityForBatch(batchId) - finalCompostForBatch(batchId);
  }

  double get totalRawInputs {
    return batches.fold<double>(
      0,
      (sum, batch) => sum + totalRawQuantityForBatch(batch.id ?? 0),
    );
  }

  double get totalFinalOutput {
    return outputsByBatch.values.fold<double>(
      0,
      (sum, output) => sum + output.finalCompostQty,
    );
  }

  Future<void> addBatch(CompostBatch batch) async {
    final batchId = await _databaseHelper.insertBatch(batch);
    final recipe = recipeById(batch.recipeId);

    if (recipe != null) {
      for (final material in recipe.materials) {
        await _databaseHelper.insertBatchMaterial(
          BatchMaterial(
            batchId: batchId,
            materialName: material.materialName,
            category: material.materialCategory,
            quantity: material.quantity,
            unit: material.unit,
            moistureType: SeedData.defaultMoistureTypeForCategory(
              material.materialCategory,
            ),
            role: SeedData.defaultRoleForCategory(material.materialCategory),
          ),
        );
      }
    }

    for (final phase in SeedData.buildInitialPhases(
      batchId: batchId,
      startDate: batch.startDate,
      totalDays: batch.expectedDuration,
      currentPhase: batch.currentPhase,
    )) {
      await _databaseHelper.insertPhase(phase);
    }

    for (final reminder in SeedData.buildDefaultReminders(
      batchId: batchId,
      startDate: batch.startDate,
      totalDays: batch.expectedDuration,
    )) {
      await _databaseHelper.insertReminder(reminder);
    }

    await refresh();
  }

  Future<void> addBatchMaterial(BatchMaterial material) async {
    await _databaseHelper.insertBatchMaterial(material);
    await refresh();
  }

  Future<void> savePhase(BatchPhase phase) async {
    await _databaseHelper.upsertBatchPhase(phase);
    await _databaseHelper.updateBatchCurrentPhase(
      phase.batchId,
      phase.phaseName,
    );
    await refresh();
  }

  Future<void> saveBatchOutput(BatchOutput output) async {
    await _databaseHelper.upsertBatchOutput(output);
    await _databaseHelper.updateBatchCurrentPhase(
      output.batchId,
      'Ready Compost',
    );
    await _databaseHelper.upsertBatchPhase(
      BatchPhase(
        batchId: output.batchId,
        phaseName: 'Ready Compost',
        phaseStartDate: output.outputDate,
        phaseEndDate: output.outputDate,
        expectedDays: 1,
        status: 'Completed',
        recommendedAction: 'अंतिम साठवण, पॅकिंग आणि वापर नोंदवा.',
        notes: 'अंतिम उत्पादनाची नोंद पूर्ण झाली आहे.',
      ),
    );
    await refresh();
  }

  Future<void> removeActiveBatch(int batchId) async {
    final batch = batchById(batchId);
    if (batch == null) {
      return;
    }

    final isCompleted =
        outputsByBatch.containsKey(batchId) ||
        batch.currentPhase == 'Ready Compost';
    if (isCompleted) {
      return;
    }

    await _databaseHelper.deleteBatch(batchId);
    await refresh();
  }

  Future<void> updateSettings({
    String? language,
    String? theme,
    bool? notificationsEnabled,
    String? preferredUnit,
  }) async {
    settings = settings.copyWith(
      language: language,
      theme: theme,
      notificationsEnabled: notificationsEnabled,
      preferredUnit: preferredUnit,
    );
    await _databaseHelper.upsertSettings(settings);
    notifyListeners();
  }

  Future<String> exportCsvReport() {
    return ExportService.exportCsv(
      batches: batches,
      materialsByBatch: materialsByBatch,
      outputsByBatch: outputsByBatch,
      recipes: recipes,
    );
  }

  Future<String> exportPdfReport() {
    return ExportService.exportPdf(
      batches: batches,
      materialsByBatch: materialsByBatch,
      outputsByBatch: outputsByBatch,
      recipes: recipes,
    );
  }

  List<Map<String, dynamic>> topRecipePerformance({int limit = 5}) {
    final rows = <Map<String, dynamic>>[];
    for (final recipe in recipes) {
      final matchedBatches = batches
          .where((batch) => batch.recipeId == recipe.id)
          .toList();
      final actualEfficiencies = matchedBatches
          .where((batch) => outputsByBatch.containsKey(batch.id))
          .map((batch) => decompositionEfficiencyForBatch(batch.id ?? 0))
          .toList();
      final score = actualEfficiencies.isEmpty
          ? recipe.expectedYieldPercent
          : actualEfficiencies.reduce((a, b) => a + b) /
                actualEfficiencies.length;
      rows.add({'label': recipe.recipeName, 'score': score});
    }

    rows.sort((a, b) => (b['score'] as double).compareTo(a['score'] as double));
    return rows.take(limit).toList();
  }
}
