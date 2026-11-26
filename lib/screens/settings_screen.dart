import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_localizations.dart';
import '../providers/app_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final localizations = AppLocalizations.of(context);

    return Scaffold(
      appBar: showAppBar
          ? AppBar(title: Text(localizations.text('settings_tab')))
          : null,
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
                    localizations.text('language'),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: state.settings.language,
                    items: const [
                      DropdownMenuItem(value: 'mr', child: Text('मराठी')),
                      DropdownMenuItem(value: 'hi', child: Text('हिंदी')),
                      DropdownMenuItem(value: 'en', child: Text('English')),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        context.read<AppState>().updateSettings(
                          language: value,
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(localizations.text('theme')),
                    subtitle: Text(
                      state.settings.theme == 'dark'
                          ? localizations.text('dark')
                          : localizations.text('light'),
                    ),
                    value: state.settings.theme == 'dark',
                    onChanged: (value) {
                      context.read<AppState>().updateSettings(
                        theme: value ? 'dark' : 'light',
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    initialValue: state.settings.preferredUnit,
                    decoration: InputDecoration(
                      labelText: localizations.text('unit_preference'),
                    ),
                    items: AppConstants.units
                        .map(
                          (unit) => DropdownMenuItem<String>(
                            value: unit,
                            child: Text(unit),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        context.read<AppState>().updateSettings(
                          preferredUnit: value,
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(localizations.text('notifications')),
                    value: state.settings.notificationsEnabled,
                    onChanged: (value) {
                      context.read<AppState>().updateSettings(
                        notificationsEnabled: value,
                      );
                    },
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
                    'Marathi phase labels',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  ...AppConstants.samplePhaseLabelsMarathi.map(
                    (label) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Text('• $label'),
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
                    'App icon concept',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'गडद हिरव्या गोलात पान, कंपोस्ट थर आणि छोटा वेळ दर्शवणारा रिंग यांचा संयोग.',
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Splash concept',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Earthy gradient background, leaf icon focus, and Marathi-first compost tracking message.',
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
