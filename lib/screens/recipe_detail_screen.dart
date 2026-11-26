import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_localizations.dart';
import '../providers/app_state.dart';
import '../widgets/empty_state_card.dart';

class RecipeDetailScreen extends StatelessWidget {
  const RecipeDetailScreen({super.key, required this.recipeId});

  static const routeName = '/recipe-detail';
  final int recipeId;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final localizations = AppLocalizations.of(context);
    final recipe = state.recipeById(recipeId);

    if (recipe == null) {
      return Scaffold(
        appBar: AppBar(title: Text(localizations.text('recipe_library'))),
        body: Center(child: Text(localizations.text('no_data'))),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(recipe.recipeName)),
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
                    recipe.category,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(recipe.description),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _LabelChip(
                        label:
                            '${localizations.text('total_days')}: ${recipe.totalDays}',
                      ),
                      _LabelChip(
                        label:
                            '${localizations.text('yield_percent')}: ${AppConstants.formatNumber(recipe.expectedYieldPercent)}%',
                      ),
                      _LabelChip(
                        label:
                            '${localizations.text('suitable_for')}: ${recipe.suitableFor}',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          _DetailCard(
            title: localizations.text('raw_materials'),
            child: recipe.materials.isEmpty
                ? EmptyStateCard(message: localizations.text('no_data'))
                : Column(
                    children: recipe.materials
                        .map(
                          (material) => ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              AppConstants.iconForMaterialCategory(
                                material.materialCategory,
                              ),
                            ),
                            title: Text(material.materialName),
                            subtitle: Text(material.materialCategory),
                            trailing: Text(
                              '${material.quantity} ${material.unit}',
                            ),
                          ),
                        )
                        .toList(),
                  ),
          ),
          const SizedBox(height: 14),
          _DetailCard(
            title: localizations.text('preparation_steps'),
            child: Text(recipe.preparationSteps),
          ),
          const SizedBox(height: 14),
          _DetailCard(
            title: localizations.text('layering_process'),
            child: Text(recipe.layeringProcess),
          ),
          const SizedBox(height: 14),
          _DetailCard(
            title: localizations.text('moisture_guidance'),
            child: Text(recipe.moistureGuidance),
          ),
          const SizedBox(height: 14),
          _DetailCard(
            title: localizations.text('turning_interval'),
            child: Text(recipe.turningInterval),
          ),
          const SizedBox(height: 14),
          _DetailCard(
            title: localizations.text('precautions'),
            child: Text(recipe.precautions),
          ),
          const SizedBox(height: 14),
          _DetailCard(
            title: localizations.text('ready_signs'),
            child: Text(recipe.readySigns),
          ),
          const SizedBox(height: 14),
          _DetailCard(
            title: localizations.text('usage_guide'),
            child: Text(recipe.usageGuide),
          ),
        ],
      ),
    );
  }
}

class _DetailCard extends StatelessWidget {
  const _DetailCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            child,
          ],
        ),
      ),
    );
  }
}

class _LabelChip extends StatelessWidget {
  const _LabelChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(label, style: Theme.of(context).textTheme.bodySmall),
    );
  }
}
