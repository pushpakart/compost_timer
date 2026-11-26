class BatchPhase {
  const BatchPhase({
    this.id,
    required this.batchId,
    required this.phaseName,
    required this.phaseStartDate,
    this.phaseEndDate,
    required this.expectedDays,
    required this.status,
    required this.recommendedAction,
    required this.notes,
  });

  final int? id;
  final int batchId;
  final String phaseName;
  final DateTime phaseStartDate;
  final DateTime? phaseEndDate;
  final int expectedDays;
  final String status;
  final String recommendedAction;
  final String notes;

  factory BatchPhase.fromMap(Map<String, dynamic> map) {
    return BatchPhase(
      id: map['id'] as int?,
      batchId: map['batch_id'] as int? ?? 0,
      phaseName: map['phase_name'] as String? ?? '',
      phaseStartDate: DateTime.parse(map['phase_start_date'] as String),
      phaseEndDate: map['phase_end_date'] == null
          ? null
          : DateTime.parse(map['phase_end_date'] as String),
      expectedDays: map['expected_days'] as int? ?? 0,
      status: map['status'] as String? ?? 'Pending',
      recommendedAction: map['recommended_action'] as String? ?? '',
      notes: map['notes'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'batch_id': batchId,
      'phase_name': phaseName,
      'phase_start_date': phaseStartDate.toIso8601String(),
      'phase_end_date': phaseEndDate?.toIso8601String(),
      'expected_days': expectedDays,
      'status': status,
      'recommended_action': recommendedAction,
      'notes': notes,
    };
  }

  BatchPhase copyWith({
    int? id,
    int? batchId,
    String? phaseName,
    DateTime? phaseStartDate,
    DateTime? phaseEndDate,
    int? expectedDays,
    String? status,
    String? recommendedAction,
    String? notes,
  }) {
    return BatchPhase(
      id: id ?? this.id,
      batchId: batchId ?? this.batchId,
      phaseName: phaseName ?? this.phaseName,
      phaseStartDate: phaseStartDate ?? this.phaseStartDate,
      phaseEndDate: phaseEndDate ?? this.phaseEndDate,
      expectedDays: expectedDays ?? this.expectedDays,
      status: status ?? this.status,
      recommendedAction: recommendedAction ?? this.recommendedAction,
      notes: notes ?? this.notes,
    );
  }
}
