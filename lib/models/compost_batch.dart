class CompostBatch {
  const CompostBatch({
    this.id,
    required this.batchName,
    this.recipeId,
    required this.compostType,
    required this.method,
    required this.startDate,
    required this.location,
    required this.currentPhase,
    required this.moistureLevel,
    required this.estimatedReadyDate,
    required this.notes,
    required this.expectedDuration,
    required this.turningFrequency,
    required this.estimatedFinalOutput,
  });

  final int? id;
  final String batchName;
  final int? recipeId;
  final String compostType;
  final String method;
  final DateTime startDate;
  final String location;
  final String currentPhase;
  final String moistureLevel;
  final DateTime estimatedReadyDate;
  final String notes;
  final int expectedDuration;
  final String turningFrequency;
  final double estimatedFinalOutput;

  int get daysCompleted => DateTime.now().difference(startDate).inDays;

  factory CompostBatch.fromMap(Map<String, dynamic> map) {
    return CompostBatch(
      id: map['id'] as int?,
      batchName: map['batch_name'] as String? ?? '',
      recipeId: map['recipe_id'] as int?,
      compostType: map['compost_type'] as String? ?? '',
      method: map['method'] as String? ?? '',
      startDate: DateTime.parse(map['start_date'] as String),
      location: map['location'] as String? ?? '',
      currentPhase: map['current_phase'] as String? ?? '',
      moistureLevel: map['moisture_level'] as String? ?? '',
      estimatedReadyDate: DateTime.parse(map['estimated_ready_date'] as String),
      notes: map['notes'] as String? ?? '',
      expectedDuration: map['expected_duration'] as int? ?? 0,
      turningFrequency: map['turning_frequency'] as String? ?? '',
      estimatedFinalOutput:
          (map['estimated_final_output'] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'batch_name': batchName,
      'recipe_id': recipeId,
      'compost_type': compostType,
      'method': method,
      'start_date': startDate.toIso8601String(),
      'location': location,
      'current_phase': currentPhase,
      'moisture_level': moistureLevel,
      'estimated_ready_date': estimatedReadyDate.toIso8601String(),
      'notes': notes,
      'expected_duration': expectedDuration,
      'turning_frequency': turningFrequency,
      'estimated_final_output': estimatedFinalOutput,
    };
  }

  CompostBatch copyWith({
    int? id,
    String? batchName,
    int? recipeId,
    String? compostType,
    String? method,
    DateTime? startDate,
    String? location,
    String? currentPhase,
    String? moistureLevel,
    DateTime? estimatedReadyDate,
    String? notes,
    int? expectedDuration,
    String? turningFrequency,
    double? estimatedFinalOutput,
  }) {
    return CompostBatch(
      id: id ?? this.id,
      batchName: batchName ?? this.batchName,
      recipeId: recipeId ?? this.recipeId,
      compostType: compostType ?? this.compostType,
      method: method ?? this.method,
      startDate: startDate ?? this.startDate,
      location: location ?? this.location,
      currentPhase: currentPhase ?? this.currentPhase,
      moistureLevel: moistureLevel ?? this.moistureLevel,
      estimatedReadyDate: estimatedReadyDate ?? this.estimatedReadyDate,
      notes: notes ?? this.notes,
      expectedDuration: expectedDuration ?? this.expectedDuration,
      turningFrequency: turningFrequency ?? this.turningFrequency,
      estimatedFinalOutput: estimatedFinalOutput ?? this.estimatedFinalOutput,
    );
  }
}
