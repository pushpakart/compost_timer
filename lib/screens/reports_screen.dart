import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/localization/app_localizations.dart';
import '../providers/app_state.dart';
import '../widgets/empty_state_card.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final localizations = AppLocalizations.of(context);
    final topRecipes = state.topRecipePerformance();

    final batchChartRows = state.batches.take(5).toList();
    final batchGroups = <BarChartGroupData>[
      for (var i = 0; i < batchChartRows.length; i++)
        BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: state.totalRawQuantityForBatch(batchChartRows[i].id ?? 0),
              width: 10,
              color: const Color(0xFF4A7A4F),
            ),
            BarChartRodData(
              toY: state.finalCompostForBatch(batchChartRows[i].id ?? 0),
              width: 10,
              color: const Color(0xFF8A5B3B),
            ),
          ],
        ),
    ];

    final recipeGroups = <BarChartGroupData>[
      for (var i = 0; i < topRecipes.length; i++)
        BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: topRecipes[i]['score'] as double,
              width: 16,
              color: const Color(0xFF6C8E53),
            ),
          ],
        ),
    ];

    return Scaffold(
      appBar: showAppBar
          ? AppBar(title: Text(localizations.text('reports')))
          : null,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: () async {
                    final path = await context
                        .read<AppState>()
                        .exportCsvReport();
                    if (!context.mounted) {
                      return;
                    }
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${localizations.text('csv_saved')}: $path',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.table_chart_rounded),
                  label: Text(localizations.text('export_csv')),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () async {
                    final path = await context
                        .read<AppState>()
                        .exportPdfReport();
                    if (!context.mounted) {
                      return;
                    }
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${localizations.text('pdf_saved')}: $path',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.picture_as_pdf_rounded),
                  label: Text(localizations.text('export_pdf')),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    localizations.text('input_vs_output'),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  if (batchGroups.isEmpty)
                    EmptyStateCard(message: localizations.text('no_data'))
                  else
                    SizedBox(
                      height: 220,
                      child: BarChart(
                        BarChartData(
                          gridData: const FlGridData(show: false),
                          titlesData: FlTitlesData(
                            topTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            rightTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  final index = value.toInt();
                                  if (index >= batchChartRows.length) {
                                    return const SizedBox.shrink();
                                  }
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 8),
                                    child: Text('B${index + 1}'),
                                  );
                                },
                              ),
                            ),
                          ),
                          borderData: FlBorderData(show: false),
                          barGroups: batchGroups,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    localizations.text('recipe_performance'),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  if (recipeGroups.isEmpty)
                    EmptyStateCard(message: localizations.text('no_data'))
                  else
                    SizedBox(
                      height: 220,
                      child: BarChart(
                        BarChartData(
                          gridData: const FlGridData(show: false),
                          titlesData: FlTitlesData(
                            topTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            rightTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 34,
                                getTitlesWidget: (value, meta) {
                                  final index = value.toInt();
                                  if (index >= topRecipes.length) {
                                    return const SizedBox.shrink();
                                  }
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 8),
                                    child: Text('R${index + 1}'),
                                  );
                                },
                              ),
                            ),
                          ),
                          borderData: FlBorderData(show: false),
                          barGroups: recipeGroups,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    localizations.text('duration_analysis'),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  ...state.batches
                      .take(6)
                      .map(
                        (batch) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            children: [
                              Expanded(child: Text(batch.batchName)),
                              Text('${batch.expectedDuration} d'),
                            ],
                          ),
                        ),
                      ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
