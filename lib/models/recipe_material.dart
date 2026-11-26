class RecipeMaterial {
  const RecipeMaterial({
    this.id,
    this.recipeId,
    required this.materialName,
    required this.materialCategory,
    required this.quantity,
    required this.unit,
  });

  final int? id;
  final int? recipeId;
  final String materialName;
  final String materialCategory;
  final double quantity;
  final String unit;

  factory RecipeMaterial.fromMap(Map<String, dynamic> map) {
    return RecipeMaterial(
      id: map['id'] as int?,
      recipeId: map['recipe_id'] as int?,
      materialName: map['material_name'] as String? ?? '',
      materialCategory: map['material_category'] as String? ?? '',
      quantity: (map['quantity'] as num?)?.toDouble() ?? 0,
      unit: map['unit'] as String? ?? 'kg',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'recipe_id': recipeId,
      'material_name': materialName,
      'material_category': materialCategory,
      'quantity': quantity,
      'unit': unit,
    };
  }
}
