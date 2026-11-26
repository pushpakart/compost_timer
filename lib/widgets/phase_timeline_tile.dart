import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_localizations.dart';
import '../models/batch_phase.dart';

class PhaseTimelineTile extends StatelessWidget {
  const PhaseTimelineTile({super.key, required this.phase});

  final BatchPhase phase;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isActive = phase.status == 'In Progress';
    final isCompleted = phase.status == 'Completed';

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: isCompleted
                ? colorScheme.primary
                : (isActive
                      ? colorScheme.secondaryContainer
                      : colorScheme.surfaceContainerHighest),
            child: Icon(
              AppConstants.iconForPhase(phase.phaseName),
              size: 18,
              color: isCompleted
                  ? colorScheme.onPrimary
                  : colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizations.phaseLabel(phase.phaseName),
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${localizations.text('status')}: ${localizations.optionLabel(phase.status)}',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${localizations.text('recommended_action')}: ${phase.recommendedAction}',
                      style: theme.textTheme.bodySmall,
                    ),
                    if (phase.notes.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(phase.notes, style: theme.textTheme.bodySmall),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
