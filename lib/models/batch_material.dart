class BatchMaterial {
  const BatchMaterial({
    this.id,
    required this.batchId,
    required this.materialName,
    required this.category,
    required this.quantity,
    required this.unit,
    required this.moistureType,
    required this.role,
  });

  final int? id;
  final int batchId;
  final String materialName;
  final String category;
  final double quantity;
  final String unit;
  final String moistureType;
  final String role;

  factory BatchMaterial.fromMap(Map<String, dynamic> map) {
    return BatchMaterial(
      id: map['id'] as int?,
      batchId: map['batch_id'] as int? ?? 0,
      materialName: map['material_name'] as String? ?? '',
      category: map['category'] as String? ?? '',
      quantity: (map['quantity'] as num?)?.toDouble() ?? 0,
      unit: map['unit'] as String? ?? 'kg',
      moistureType: map['moisture_type'] as String? ?? 'Balanced',
      role: map['role'] as String? ?? 'Structure',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'batch_id': batchId,
      'material_name': materialName,
      'category': category,
      'quantity': quantity,
      'unit': unit,
      'moisture_type': moistureType,
      'role': role,
    };
  }
}
