import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_localizations.dart';
import '../providers/app_state.dart';
import '../widgets/batch_summary_card.dart';
import '../widgets/dashboard_stat_card.dart';
import '../widgets/empty_state_card.dart';
import '../widgets/quick_action_card.dart';
import 'add_batch_screen.dart';
import 'batch_detail_screen.dart';
import 'history_screen.dart';
import 'recipe_library_screen.dart';
import 'troubleshooting_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  Future<void> _confirmDeleteBatch(
    BuildContext context,
    AppState state,
    int batchId,
    String batchName,
  ) async {
    final localizations = AppLocalizations.of(context);
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(localizations.text('remove_active_batch')),
          content: Text(
            localizations
                .text('remove_batch_message')
                .replaceFirst('{name}', batchName),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(localizations.text('cancel')),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(localizations.text('delete')),
            ),
          ],
        );
      },
    );

    if (shouldDelete != true) {
      return;
    }

    await state.removeActiveBatch(batchId);
    if (!context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(localizations.text('batch_removed'))),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final localizations = AppLocalizations.of(context);
    final localeCode = state.settings.language;

    return Scaffold(
      appBar: showAppBar
          ? AppBar(title: Text(localizations.text('dashboard')))
          : null,
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: state.refresh,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF315E39),
                          Color(0xFF527442),
                          Color(0xFF9B7A50),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          localizations.text('dashboard'),
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          localizations.text('dashboard_subtitle'),
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: Colors.white.withValues(alpha: 0.88),
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.15,
                    children: [
                      DashboardStatCard(
                        title: localizations.text('active_batches'),
                        value: '${state.activeBatches.length}',
                        subtitle: localizations.text('scientific_tracking'),
                        icon: Icons.timelapse_rounded,
                        accentColor: const Color(0xFF3F7D47),
                      ),
                      DashboardStatCard(
                        title: localizations.text('ready_batches'),
                        value: '${state.completedBatches.length}',
                        subtitle: localizations.text('ready_compost'),
                        icon: Icons.check_circle_rounded,
                        accentColor: const Color(0xFF8A5B3B),
                      ),
                      DashboardStatCard(
                        title: localizations.text('todays_reminders'),
                        value: '${state.todayReminders.length}',
                        subtitle: localizations.text('today'),
                        icon: Icons.notifications_active_rounded,
                        accentColor: const Color(0xFF8F7B2F),
                      ),
                      DashboardStatCard(
                        title: localizations.text('final_output'),
                        value: AppConstants.formatNumber(
                          state.totalFinalOutput,
                        ),
                        subtitle: state.settings.preferredUnit,
                        icon: Icons.inventory_2_rounded,
                        accentColor: const Color(0xFF4F6F8F),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text(
                    localizations.text('quick_actions'),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 196,
                    child: GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      physics: const NeverScrollableScrollPhysics(),
                      childAspectRatio: 1.18,
                      children: [
                        QuickActionCard(
                          title: localizations.text('add_batch'),
                          subtitle: localizations.text('scientific_tracking'),
                          icon: Icons.add_circle_outline_rounded,
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AddBatchScreen.routeName,
                            );
                          },
                        ),
                        QuickActionCard(
                          title: localizations.text('view_recipes'),
                          subtitle: localizations.text('recipe_library'),
                          icon: Icons.menu_book_rounded,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    const RecipeLibraryScreen(showAppBar: true),
                              ),
                            );
                          },
                        ),
                        QuickActionCard(
                          title: localizations.text('view_history'),
                          subtitle: localizations.text('completed_batches'),
                          icon: Icons.history_rounded,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    const HistoryScreen(showAppBar: true),
                              ),
                            );
                          },
                        ),
                        QuickActionCard(
                          title: localizations.text('troubleshooting'),
                          subtitle: localizations.text(
                            'troubleshooting_subtitle',
                          ),
                          icon: Icons.healing_rounded,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => const TroubleshootingScreen(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    localizations.text('todays_reminders'),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  if (state.todayReminders.isEmpty)
                    EmptyStateCard(message: localizations.text('no_data'))
                  else
                    ...state.todayReminders.map(
                      (reminder) => Card(
                        child: ListTile(
                          leading: const Icon(Icons.alarm_rounded),
                          title: Text(reminder.title),
                          subtitle: Text(
                            AppConstants.formatDate(
                              reminder.reminderDate,
                              localeCode,
                            ),
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 18),
                  Text(
                    localizations.text('active_batches'),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  if (state.activeBatches.isEmpty)
                    EmptyStateCard(message: localizations.text('no_data'))
                  else
                    ...state.activeBatches.map(
                      (batch) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: BatchSummaryCard(
                          batch: batch,
                          localeCode: localeCode,
                          efficiency: state.decompositionEfficiencyForBatch(
                            batch.id ?? 0,
                          ),
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              BatchDetailScreen.routeName,
                              arguments: batch.id,
                            );
                          },
                          onDelete: () {
                            _confirmDeleteBatch(
                              context,
                              state,
                              batch.id ?? 0,
                              batch.batchName,
                            );
                          },
                        ),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}
