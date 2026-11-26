import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/localization/app_localizations.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'providers/app_state.dart';
import 'screens/splash_screen.dart';

class CompostTimerApp extends StatelessWidget {
  const CompostTimerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, _) {
        final themeMode = appState.settings.theme == 'dark'
            ? ThemeMode.dark
            : ThemeMode.light;

        return MaterialApp(
          title: 'Compost Timer',
          debugShowCheckedModeBanner: false,
          locale: Locale(appState.settings.language),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates
              .cast<LocalizationsDelegate<dynamic>>(),
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeMode,
          onGenerateRoute: AppRouter.generateRoute,
          home: const SplashScreen(),
        );
      },
    );
  }
}
