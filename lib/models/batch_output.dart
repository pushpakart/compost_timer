class BatchOutput {
  const BatchOutput({
    this.id,
    required this.batchId,
    required this.finalCompostQty,
    required this.semiReadyQty,
    required this.rejectedQty,
    required this.outputDate,
    required this.quality,
    required this.color,
    required this.smell,
    required this.texture,
    required this.remarks,
  });

  final int? id;
  final int batchId;
  final double finalCompostQty;
  final double semiReadyQty;
  final double rejectedQty;
  final DateTime outputDate;
  final String quality;
  final String color;
  final String smell;
  final String texture;
  final String remarks;

  factory BatchOutput.fromMap(Map<String, dynamic> map) {
    return BatchOutput(
      id: map['id'] as int?,
      batchId: map['batch_id'] as int? ?? 0,
      finalCompostQty: (map['final_compost_qty'] as num?)?.toDouble() ?? 0,
      semiReadyQty: (map['semi_ready_qty'] as num?)?.toDouble() ?? 0,
      rejectedQty: (map['rejected_qty'] as num?)?.toDouble() ?? 0,
      outputDate: DateTime.parse(map['output_date'] as String),
      quality: map['quality'] as String? ?? '',
      color: map['color'] as String? ?? '',
      smell: map['smell'] as String? ?? '',
      texture: map['texture'] as String? ?? '',
      remarks: map['remarks'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'batch_id': batchId,
      'final_compost_qty': finalCompostQty,
      'semi_ready_qty': semiReadyQty,
      'rejected_qty': rejectedQty,
      'output_date': outputDate.toIso8601String(),
      'quality': quality,
      'color': color,
      'smell': smell,
      'texture': texture,
      'remarks': remarks,
    };
  }

  BatchOutput copyWith({
    int? id,
    int? batchId,
    double? finalCompostQty,
    double? semiReadyQty,
    double? rejectedQty,
    DateTime? outputDate,
    String? quality,
    String? color,
    String? smell,
    String? texture,
    String? remarks,
  }) {
    return BatchOutput(
      id: id ?? this.id,
      batchId: batchId ?? this.batchId,
      finalCompostQty: finalCompostQty ?? this.finalCompostQty,
      semiReadyQty: semiReadyQty ?? this.semiReadyQty,
      rejectedQty: rejectedQty ?? this.rejectedQty,
      outputDate: outputDate ?? this.outputDate,
      quality: quality ?? this.quality,
      color: color ?? this.color,
      smell: smell ?? this.smell,
      texture: texture ?? this.texture,
      remarks: remarks ?? this.remarks,
    );
  }
}
