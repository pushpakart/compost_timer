import 'recipe_material.dart';

class CompostRecipe {
  const CompostRecipe({
    this.id,
    required this.recipeName,
    required this.category,
    required this.suitableFor,
    required this.description,
    required this.preparationSteps,
    required this.layeringProcess,
    required this.moistureGuidance,
    required this.turningInterval,
    required this.totalDays,
    required this.expectedYieldPercent,
    required this.precautions,
    required this.readySigns,
    required this.usageGuide,
    this.materials = const [],
  });

  final int? id;
  final String recipeName;
  final String category;
  final String suitableFor;
  final String description;
  final String preparationSteps;
  final String layeringProcess;
  final String moistureGuidance;
  final String turningInterval;
  final int totalDays;
  final double expectedYieldPercent;
  final String precautions;
  final String readySigns;
  final String usageGuide;
  final List<RecipeMaterial> materials;

  factory CompostRecipe.fromMap(
    Map<String, dynamic> map, {
    List<RecipeMaterial> materials = const [],
  }) {
    return CompostRecipe(
      id: map['id'] as int?,
      recipeName: map['recipe_name'] as String? ?? '',
      category: map['category'] as String? ?? '',
      suitableFor: map['suitable_for'] as String? ?? '',
      description: map['description'] as String? ?? '',
      preparationSteps: map['preparation_steps'] as String? ?? '',
      layeringProcess: map['layering_process'] as String? ?? '',
      moistureGuidance: map['moisture_guidance'] as String? ?? '',
      turningInterval: map['turning_interval'] as String? ?? '',
      totalDays: map['total_days'] as int? ?? 0,
      expectedYieldPercent:
          (map['expected_yield_percent'] as num?)?.toDouble() ?? 0,
      precautions: map['precautions'] as String? ?? '',
      readySigns: map['ready_signs'] as String? ?? '',
      usageGuide: map['usage_guide'] as String? ?? '',
      materials: materials,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'recipe_name': recipeName,
      'category': category,
      'suitable_for': suitableFor,
      'description': description,
      'preparation_steps': preparationSteps,
      'layering_process': layeringProcess,
      'moisture_guidance': moistureGuidance,
      'turning_interval': turningInterval,
      'total_days': totalDays,
      'expected_yield_percent': expectedYieldPercent,
      'precautions': precautions,
      'ready_signs': readySigns,
      'usage_guide': usageGuide,
    };
  }
}
