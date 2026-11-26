import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_localizations.dart';
import '../models/compost_batch.dart';

class BatchSummaryCard extends StatelessWidget {
  const BatchSummaryCard({
    super.key,
    required this.batch,
    required this.localeCode,
    required this.efficiency,
    required this.onTap,
    this.onDelete,
  });

  final CompostBatch batch;
  final String localeCode;
  final double efficiency;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Theme.of(
                      context,
                    ).colorScheme.primaryContainer,
                    child: Icon(
                      AppConstants.iconForPhase(batch.currentPhase),
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          batch.batchName,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          '${localizations.phaseLabel(batch.currentPhase)} • ${localizations.optionLabel(batch.method)}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  if (onDelete != null)
                    IconButton(
                      onPressed: onDelete,
                      tooltip: localizations.text('remove_active_batch'),
                      icon: Icon(
                        Icons.delete_outline_rounded,
                        color: Theme.of(context).colorScheme.error,
                      ),
                    )
                  else
                    Icon(
                      Icons.chevron_right_rounded,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                ],
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  _InfoChip(
                    label:
                        '${localizations.text('days_completed')}: ${batch.daysCompleted}',
                  ),
                  _InfoChip(
                    label:
                        '${localizations.text('expected_ready_date')}: ${AppConstants.formatDate(batch.estimatedReadyDate, localeCode)}',
                  ),
                  _InfoChip(
                    label:
                        '${localizations.text('efficiency')}: ${AppConstants.formatNumber(efficiency)}%',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.label});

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
