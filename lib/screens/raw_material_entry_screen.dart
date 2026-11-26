import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_localizations.dart';
import '../models/batch_material.dart';
import '../providers/app_state.dart';

class RawMaterialEntryScreen extends StatefulWidget {
  const RawMaterialEntryScreen({super.key, required this.batchId});

  static const routeName = '/raw-material-entry';
  final int batchId;

  @override
  State<RawMaterialEntryScreen> createState() => _RawMaterialEntryScreenState();
}

class _RawMaterialEntryScreenState extends State<RawMaterialEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _quantityController = TextEditingController();

  String _category = AppConstants.materialCategories.first;
  String _unit = AppConstants.units.first;
  String _moistureType = AppConstants.moistureTypes.first;
  String _role = AppConstants.compostRoles.first;

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  Future<void> _saveMaterial() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final material = BatchMaterial(
      batchId: widget.batchId,
      materialName: _nameController.text.trim(),
      category: _category,
      quantity: double.tryParse(_quantityController.text.trim()) ?? 0,
      unit: _unit,
      moistureType: _moistureType,
      role: _role,
    );

    await context.read<AppState>().addBatchMaterial(material);
    if (!mounted) {
      return;
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(localizations.text('add_material'))),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Material name'),
              validator: (value) =>
                  value == null || value.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: const InputDecoration(labelText: 'Category'),
              items: AppConstants.materialCategories
                  .map(
                    (category) => DropdownMenuItem<String>(
                      value: category,
                      child: Text(localizations.optionLabel(category)),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _category = value!),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _quantityController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(labelText: 'Quantity'),
              validator: (value) =>
                  value == null || value.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _unit,
              decoration: const InputDecoration(labelText: 'Unit'),
              items: AppConstants.units
                  .map(
                    (unit) => DropdownMenuItem<String>(
                      value: unit,
                      child: Text(unit),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _unit = value!),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _moistureType,
              decoration: const InputDecoration(labelText: 'Moisture type'),
              items: AppConstants.moistureTypes
                  .map(
                    (type) => DropdownMenuItem<String>(
                      value: type,
                      child: Text(localizations.optionLabel(type)),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _moistureType = value!),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _role,
              decoration: const InputDecoration(
                labelText: 'Role in composting',
              ),
              items: AppConstants.compostRoles
                  .map(
                    (role) => DropdownMenuItem<String>(
                      value: role,
                      child: Text(localizations.optionLabel(role)),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _role = value!),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: _saveMaterial,
              icon: const Icon(Icons.save_rounded),
              label: Text(localizations.text('save')),
            ),
          ],
        ),
      ),
    );
  }
}
