import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_localizations.dart';
import '../models/batch_phase.dart';
import '../providers/app_state.dart';

class PhaseTrackingScreen extends StatefulWidget {
  const PhaseTrackingScreen({super.key, required this.batchId});

  static const routeName = '/phase-tracking';
  final int batchId;

  @override
  State<PhaseTrackingScreen> createState() => _PhaseTrackingScreenState();
}

class _PhaseTrackingScreenState extends State<PhaseTrackingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _expectedDaysController = TextEditingController(text: '5');
  final _actionController = TextEditingController();
  final _notesController = TextEditingController();
  final DateTime _startDate = DateTime.now();
  String _phaseName = AppConstants.phaseKeys.first;
  String _status = AppConstants.phaseStatuses[1];

  @override
  void dispose() {
    _expectedDaysController.dispose();
    _actionController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _savePhase() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final phase = BatchPhase(
      batchId: widget.batchId,
      phaseName: _phaseName,
      phaseStartDate: _startDate,
      phaseEndDate: _status == 'Completed' ? _startDate : null,
      expectedDays: int.tryParse(_expectedDaysController.text.trim()) ?? 5,
      status: _status,
      recommendedAction: _actionController.text.trim(),
      notes: _notesController.text.trim(),
    );

    await context.read<AppState>().savePhase(phase);
    if (!mounted) {
      return;
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(localizations.text('update_phase'))),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            DropdownButtonFormField<String>(
              initialValue: _phaseName,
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
              onChanged: (value) => setState(() => _phaseName = value!),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _status,
              decoration: InputDecoration(
                labelText: localizations.text('status'),
              ),
              items: AppConstants.phaseStatuses
                  .map(
                    (status) => DropdownMenuItem<String>(
                      value: status,
                      child: Text(localizations.optionLabel(status)),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => _status = value!),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _expectedDaysController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: localizations.text('expected_duration'),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _actionController,
              decoration: InputDecoration(
                labelText: localizations.text('recommended_action'),
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty ? 'Required' : null,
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
              onPressed: _savePhase,
              icon: const Icon(Icons.save_rounded),
              label: Text(localizations.text('save')),
            ),
          ],
        ),
      ),
    );
  }
}
