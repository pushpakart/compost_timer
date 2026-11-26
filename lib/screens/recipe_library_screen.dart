import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_localizations.dart';
import '../providers/app_state.dart';
import '../widgets/empty_state_card.dart';
import 'recipe_detail_screen.dart';

class RecipeLibraryScreen extends StatefulWidget {
  const RecipeLibraryScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  State<RecipeLibraryScreen> createState() => _RecipeLibraryScreenState();
}

class _RecipeLibraryScreenState extends State<RecipeLibraryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String? _selectedCategory;
  bool _highYield = false;
  bool _shortDuration = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final localizations = AppLocalizations.of(context);
    final recipes = state.recipes.where((recipe) {
      final search = _searchController.text.trim().toLowerCase();
      final matchesSearch =
          search.isEmpty ||
          recipe.recipeName.toLowerCase().contains(search) ||
          recipe.category.toLowerCase().contains(search);
      final matchesCategory =
          _selectedCategory == null || recipe.category == _selectedCategory;
      final matchesYield = !_highYield || recipe.expectedYieldPercent >= 45;
      final matchesDuration = !_shortDuration || recipe.totalDays <= 40;
      return matchesSearch &&
          matchesCategory &&
          matchesYield &&
          matchesDuration;
    }).toList();

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(title: Text(localizations.text('recipe_library')))
          : null,
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    labelText: localizations.text('search_recipes'),
                    prefixIcon: const Icon(Icons.search_rounded),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilterChip(
                      label: Text(localizations.text('high_yield')),
                      selected: _highYield,
                      onSelected: (value) => setState(() => _highYield = value),
                    ),
                    FilterChip(
                      label: Text(localizations.text('shortest_duration')),
                      selected: _shortDuration,
                      onSelected: (value) =>
                          setState(() => _shortDuration = value),
                    ),
                    DropdownButton<String?>(
                      value: _selectedCategory,
                      hint: Text(localizations.text('all')),
                      items: [
                        DropdownMenuItem<String?>(
                          value: null,
                          child: Text(localizations.text('all')),
                        ),
                        ...state.recipeCategories.map(
                          (category) => DropdownMenuItem<String?>(
                            value: category,
                            child: Text(category),
                          ),
                        ),
                      ],
                      onChanged: (value) =>
                          setState(() => _selectedCategory = value),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                if (recipes.isEmpty)
                  EmptyStateCard(message: localizations.text('no_data'))
                else
                  ...recipes.map(
                    (recipe) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(22),
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            RecipeDetailScreen.routeName,
                            arguments: recipe.id,
                          );
                        },
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  recipe.recipeName,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 6),
                                Text(recipe.category),
                                const SizedBox(height: 10),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    _RecipeChip(
                                      label:
                                          '${localizations.text('total_days')}: ${recipe.totalDays}',
                                    ),
                                    _RecipeChip(
                                      label:
                                          '${localizations.text('yield_percent')}: ${AppConstants.formatNumber(recipe.expectedYieldPercent)}%',
                                    ),
                                  ],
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

class _RecipeChip extends StatelessWidget {
  const _RecipeChip({required this.label});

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
