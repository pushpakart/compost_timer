import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_localizations.dart';
import '../providers/app_state.dart';
import '../widgets/empty_state_card.dart';
import '../widgets/phase_timeline_tile.dart';
import 'phase_tracking_screen.dart';
import 'product_output_screen.dart';
import 'raw_material_entry_screen.dart';

class BatchDetailScreen extends StatelessWidget {
  const BatchDetailScreen({super.key, required this.batchId});

  static const routeName = '/batch-detail';
  final int batchId;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final localizations = AppLocalizations.of(context);
    final batch = state.batchById(batchId);

    if (batch == null) {
      return Scaffold(
        appBar: AppBar(title: Text(localizations.text('batch_details'))),
        body: Center(child: Text(localizations.text('no_data'))),
      );
    }

    final recipe = state.recipeById(batch.recipeId);
    final materials = state.materialsForBatch(batchId);
    final phases = state.phasesForBatch(batchId);
    final output = state.outputForBatch(batchId);
    final localeCode = state.settings.language;

    return Scaffold(
      appBar: AppBar(title: Text(localizations.text('batch_details'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    batch.batchName,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${recipe?.recipeName ?? '-'} • ${localizations.optionLabel(batch.method)}',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _MetricChip(
                        label:
                            '${localizations.text('current_phase')}: ${localizations.phaseLabel(batch.currentPhase)}',
                      ),
                      _MetricChip(
                        label:
                            '${localizations.text('days_completed')}: ${batch.daysCompleted}',
                      ),
                      _MetricChip(
                        label:
                            '${localizations.text('expected_ready_date')}: ${AppConstants.formatDate(batch.estimatedReadyDate, localeCode)}',
                      ),
                      _MetricChip(
                        label:
                            '${localizations.text('efficiency')}: ${AppConstants.formatNumber(state.decompositionEfficiencyForBatch(batchId))}%',
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(batch.notes),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      RawMaterialEntryScreen.routeName,
                      arguments: batchId,
                    );
                  },
                  icon: const Icon(Icons.add_box_rounded),
                  label: Text(localizations.text('add_material')),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      PhaseTrackingScreen.routeName,
                      arguments: batchId,
                    );
                  },
                  icon: const Icon(Icons.timeline_rounded),
                  label: Text(localizations.text('update_phase')),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          FilledButton.tonalIcon(
            onPressed: () {
              Navigator.pushNamed(
                context,
                ProductOutputScreen.routeName,
                arguments: batchId,
              );
            },
            icon: const Icon(Icons.inventory_2_rounded),
            label: Text(localizations.text('record_output')),
          ),
          const SizedBox(height: 18),
          Text(
            localizations.text('raw_materials'),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          if (materials.isEmpty)
            EmptyStateCard(message: localizations.text('no_data'))
          else
            ...materials.map(
              (material) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    leading: Icon(
                      AppConstants.iconForMaterialCategory(material.category),
                    ),
                    title: Text(material.materialName),
                    subtitle: Text(
                      '${localizations.optionLabel(material.category)} • ${material.quantity} ${material.unit}',
                    ),
                    trailing: Text(localizations.optionLabel(material.role)),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 18),
          Text(
            localizations.text('phases'),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          if (phases.isEmpty)
            EmptyStateCard(message: localizations.text('no_data'))
          else
            ...phases.map((phase) => PhaseTimelineTile(phase: phase)),
          const SizedBox(height: 18),
          Text(
            localizations.text('output'),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          if (output == null)
            EmptyStateCard(message: localizations.text('no_output_yet'))
          else
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${localizations.text('final_output')}: ${AppConstants.formatNumber(output.finalCompostQty)} ${state.settings.preferredUnit}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${localizations.text('semi_ready')}: ${AppConstants.formatNumber(output.semiReadyQty)}',
                    ),
                    Text(
                      '${localizations.text('rejected')}: ${AppConstants.formatNumber(output.rejectedQty)}',
                    ),
                    Text(
                      '${localizations.text('quality')}: ${localizations.optionLabel(output.quality)}',
                    ),
                    Text('${localizations.text('color')}: ${output.color}'),
                    Text('${localizations.text('smell')}: ${output.smell}'),
                    Text('${localizations.text('texture')}: ${output.texture}'),
                    const SizedBox(height: 6),
                    Text(output.remarks),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(label, style: Theme.of(context).textTheme.bodySmall),
    );
  }
}
