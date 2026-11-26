class ReminderItem {
  const ReminderItem({
    this.id,
    required this.batchId,
    required this.title,
    required this.reminderDate,
    required this.type,
    required this.status,
  });

  final int? id;
  final int batchId;
  final String title;
  final DateTime reminderDate;
  final String type;
  final String status;

  factory ReminderItem.fromMap(Map<String, dynamic> map) {
    return ReminderItem(
      id: map['id'] as int?,
      batchId: map['batch_id'] as int? ?? 0,
      title: map['title'] as String? ?? '',
      reminderDate: DateTime.parse(map['reminder_date'] as String),
      type: map['type'] as String? ?? '',
      status: map['status'] as String? ?? 'pending',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'batch_id': batchId,
      'title': title,
      'reminder_date': reminderDate.toIso8601String(),
      'type': type,
      'status': status,
    };
  }
}
