class Reminder {
  final int id;
  final int medicineId;
  final String medicineName;
  final String time; // HH:mm format
  final List<int> daysOfWeek; // 0-6 (Monday-Sunday)
  final bool isActive;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  Reminder({
    required this.id,
    required this.medicineId,
    required this.medicineName,
    required this.time,
    required this.daysOfWeek,
    required this.isActive,
    this.notes = '',
    required this.createdAt,
    required this.updatedAt,
  });

  Reminder copyWith({
    int? id,
    int? medicineId,
    String? medicineName,
    String? time,
    List<int>? daysOfWeek,
    bool? isActive,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Reminder(
      id: id ?? this.id,
      medicineId: medicineId ?? this.medicineId,
      medicineName: medicineName ?? this.medicineName,
      time: time ?? this.time,
      daysOfWeek: daysOfWeek ?? this.daysOfWeek,
      isActive: isActive ?? this.isActive,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
