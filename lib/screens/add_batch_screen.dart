import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_localizations.dart';
import '../models/compost_batch.dart';
import '../providers/app_state.dart';

class AddBatchScreen extends StatefulWidget {
  const AddBatchScreen({super.key});

  static const routeName = '/add-batch';

  @override
  State<AddBatchScreen> createState() => _AddBatchScreenState();
}

class _AddBatchScreenState extends State<AddBatchScreen> {
  final _formKey = GlobalKey<FormState>();
  final _batchNameController = TextEditingController();
  final _locationController = TextEditingController();
  final _notesController = TextEditingController();
  final _turningController = TextEditingController(text: 'प्रत्येक ५ दिवसांनी');
  final _estimatedOutputController = TextEditingController(text: '10');
  final _durationController = TextEditingController(text: '45');

  DateTime _startDate = DateTime.now();
  String _selectedType = AppConstants.compostTypes.first;
  String _selectedMethod = AppConstants.compostMethods.first;
  String _selectedMoisture = AppConstants.moistureLevels[1];
  String _selectedPhase = AppConstants.phaseKeys.first;
  int? _selectedRecipeId;

  @override
  void dispose() {
    _batchNameController.dispose();
    _locationController.dispose();
    _notesController.dispose();
    _turningController.dispose();
    _estimatedOutputController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      setState(() => _startDate = picked);
    }
  }

  Future<void> _saveBatch() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final duration = int.tryParse(_durationController.text.trim()) ?? 45;
    final estimatedOutput =
        double.tryParse(_estimatedOutputController.text.trim()) ?? 10;

    final batch = CompostBatch(
      batchName: _batchNameController.text.trim(),
      recipeId: _selectedRecipeId,
      compostType: _selectedType,
      method: _selectedMethod,
      startDate: _startDate,
      location: _locationController.text.trim(),
      currentPhase: _selectedPhase,
      moistureLevel: _selectedMoisture,
      estimatedReadyDate: _startDate.add(Duration(days: duration)),
      notes: _notesController.text.trim(),
      expectedDuration: duration,
      turningFrequency: _turningController.text.trim(),
      estimatedFinalOutput: estimatedOutput,
    );

    await context.read<AppState>().addBatch(batch);
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context).text('saved_successfully')),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final recipes = context.watch<AppState>().recipes;

    return Scaffold(
      appBar: AppBar(title: Text(localizations.text('add_batch'))),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _batchNameController,
              decoration: InputDecoration(
                labelText: localizations.text('batch_name'),
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<int>(
              initialValue: _selectedRecipeId,
              decoration: InputDecoration(
                labelText: localizations.text('recipe_selection'),
              ),
              items: recipes
                  .map(
                    (recipe) => DropdownMenuItem<int>(
                      value: recipe.id,
                      child: Text(recipe.recipeName),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _selectedRecipeId = value),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _selectedType,
              decoration: InputDecoration(
                labelText: localizations.text('compost_type'),
              ),
              items: AppConstants.compostTypes
                  .map(
                    (type) => DropdownMenuItem<String>(
                      value: type,
                      child: Text(localizations.optionLabel(type)),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _selectedType = value!),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _selectedMethod,
              decoration: InputDecoration(
                labelText: localizations.text('method'),
              ),
              items: AppConstants.compostMethods
                  .map(
                    (method) => DropdownMenuItem<String>(
                      value: method,
                      child: Text(localizations.optionLabel(method)),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _selectedMethod = value!),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _locationController,
              decoration: InputDecoration(
                labelText: localizations.text('location'),
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                title: Text(localizations.text('start_date')),
                subtitle: Text(AppConstants.formatDate(_startDate, 'en')),
                trailing: IconButton(
                  onPressed: _pickDate,
                  icon: const Icon(Icons.calendar_month_rounded),
                ),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _selectedMoisture,
              decoration: InputDecoration(
                labelText: localizations.text('moisture_level'),
              ),
              items: AppConstants.moistureLevels
                  .map(
                    (level) => DropdownMenuItem<String>(
                      value: level,
                      child: Text(localizations.optionLabel(level)),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _selectedMoisture = value!),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _selectedPhase,
              decoration: InputDecoration(
                labelText: localizations.text('current_phase'),
              ),
              items: AppConstants.phaseKeys
                  .map(
                    (phase) => DropdownMenuItem<String>(
                      value: phase,
                      child: Text(localizations.phaseLabel(phase)),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _selectedPhase = value!),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _durationController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: localizations.text('expected_duration'),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _turningController,
              decoration: InputDecoration(
                labelText: localizations.text('turning_frequency'),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _estimatedOutputController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: localizations.text('estimated_final_output'),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notesController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: localizations.text('notes'),
              ),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: _saveBatch,
              icon: const Icon(Icons.save_rounded),
              label: Text(localizations.text('save_batch')),
            ),
          ],
        ),
      ),
    );
  }
}
