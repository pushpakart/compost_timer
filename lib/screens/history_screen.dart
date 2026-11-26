import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_localizations.dart';
import '../providers/app_state.dart';
import '../widgets/empty_state_card.dart';
import 'batch_detail_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final localizations = AppLocalizations.of(context);
    final localeCode = state.settings.language;
    final batches = state.completedBatches.where((batch) {
      final query = _searchController.text.trim().toLowerCase();
      return query.isEmpty || batch.batchName.toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(title: Text(localizations.text('history')))
          : null,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              labelText: localizations.text('search_history'),
              prefixIcon: const Icon(Icons.search_rounded),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          if (batches.isEmpty)
            EmptyStateCard(message: localizations.text('no_data'))
          else
            ...batches.map(
              (batch) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(22),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      BatchDetailScreen.routeName,
                      arguments: batch.id,
                    );
                  },
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            batch.batchName,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${localizations.text('days_completed')}: ${batch.daysCompleted}',
                          ),
                          Text(
                            '${localizations.text('final_output')}: ${AppConstants.formatNumber(state.finalCompostForBatch(batch.id ?? 0))} ${state.settings.preferredUnit}',
                          ),
                          Text(
                            '${localizations.text('efficiency')}: ${AppConstants.formatNumber(state.decompositionEfficiencyForBatch(batch.id ?? 0))}%',
                          ),
                          Text(
                            '${localizations.text('expected_ready_date')}: ${AppConstants.formatDate(batch.estimatedReadyDate, localeCode)}',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
