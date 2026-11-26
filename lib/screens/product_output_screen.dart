import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_localizations.dart';
import '../models/batch_output.dart';
import '../providers/app_state.dart';

class ProductOutputScreen extends StatefulWidget {
  const ProductOutputScreen({super.key, required this.batchId});

  static const routeName = '/product-output';
  final int batchId;

  @override
  State<ProductOutputScreen> createState() => _ProductOutputScreenState();
}

class _ProductOutputScreenState extends State<ProductOutputScreen> {
  final _formKey = GlobalKey<FormState>();
  final _finalQtyController = TextEditingController();
  final _semiReadyController = TextEditingController(text: '0');
  final _rejectedController = TextEditingController(text: '0');
  final _colorController = TextEditingController(text: 'गडद तपकिरी');
  final _smellController = TextEditingController(text: 'मातीसारखा');
  final _textureController = TextEditingController(text: 'भुसभुशीत');
  final _remarksController = TextEditingController();
  String _quality = AppConstants.qualityOptions.first;

  @override
  void dispose() {
    _finalQtyController.dispose();
    _semiReadyController.dispose();
    _rejectedController.dispose();
    _colorController.dispose();
    _smellController.dispose();
    _textureController.dispose();
    _remarksController.dispose();
    super.dispose();
  }

  Future<void> _saveOutput() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final output = BatchOutput(
      batchId: widget.batchId,
      finalCompostQty: double.tryParse(_finalQtyController.text.trim()) ?? 0,
      semiReadyQty: double.tryParse(_semiReadyController.text.trim()) ?? 0,
      rejectedQty: double.tryParse(_rejectedController.text.trim()) ?? 0,
      outputDate: DateTime.now(),
      quality: _quality,
      color: _colorController.text.trim(),
      smell: _smellController.text.trim(),
      texture: _textureController.text.trim(),
      remarks: _remarksController.text.trim(),
    );

    await context.read<AppState>().saveBatchOutput(output);
    if (!mounted) {
      return;
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(localizations.text('product_output'))),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _finalQtyController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: localizations.text('final_output'),
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _semiReadyController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: localizations.text('semi_ready'),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _rejectedController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: localizations.text('rejected'),
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _quality,
              decoration: InputDecoration(
                labelText: localizations.text('quality'),
              ),
              items: AppConstants.qualityOptions
                  .map(
                    (quality) => DropdownMenuItem<String>(
                      value: quality,
                      child: Text(localizations.optionLabel(quality)),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _quality = value!),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _colorController,
              decoration: InputDecoration(
                labelText: localizations.text('color'),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _smellController,
              decoration: InputDecoration(
                labelText: localizations.text('smell'),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _textureController,
              decoration: InputDecoration(
                labelText: localizations.text('texture'),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _remarksController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: localizations.text('remarks'),
              ),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: _saveOutput,
              icon: const Icon(Icons.save_rounded),
              label: Text(localizations.text('save')),
            ),
          ],
        ),
      ),
    );
  }
}
