import 'package:flutter/material.dart';

import '../../screens/add_batch_screen.dart';
import '../../screens/app_shell_screen.dart';
import '../../screens/batch_detail_screen.dart';
import '../../screens/phase_tracking_screen.dart';
import '../../screens/product_output_screen.dart';
import '../../screens/raw_material_entry_screen.dart';
import '../../screens/recipe_detail_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppShellScreen.routeName:
        final initialIndex = settings.arguments as int? ?? 0;
        return MaterialPageRoute<void>(
          builder: (_) => AppShellScreen(initialIndex: initialIndex),
        );
      case AddBatchScreen.routeName:
        return MaterialPageRoute<void>(builder: (_) => const AddBatchScreen());
      case BatchDetailScreen.routeName:
        final batchId = settings.arguments as int;
        return MaterialPageRoute<void>(
          builder: (_) => BatchDetailScreen(batchId: batchId),
        );
      case RawMaterialEntryScreen.routeName:
        final batchId = settings.arguments as int;
        return MaterialPageRoute<void>(
          builder: (_) => RawMaterialEntryScreen(batchId: batchId),
        );
      case PhaseTrackingScreen.routeName:
        final batchId = settings.arguments as int;
        return MaterialPageRoute<void>(
          builder: (_) => PhaseTrackingScreen(batchId: batchId),
        );
      case RecipeDetailScreen.routeName:
        final recipeId = settings.arguments as int;
        return MaterialPageRoute<void>(
          builder: (_) => RecipeDetailScreen(recipeId: recipeId),
        );
      case ProductOutputScreen.routeName:
        final batchId = settings.arguments as int;
        return MaterialPageRoute<void>(
          builder: (_) => ProductOutputScreen(batchId: batchId),
        );
      default:
        return MaterialPageRoute<void>(
          builder: (_) => Scaffold(
            body: Center(child: Text('Unknown route: ${settings.name}')),
          ),
        );
    }
  }
}
