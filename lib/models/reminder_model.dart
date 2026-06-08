enum ReminderType {
  medicine,
  breakfast,
  lunch,
  dinner,
  gym,
  protein,
  water,
  alcohol,
  custom
}

class Reminder {
  final String id;
  final String userId;
  final String title;
  final String? description;
  final ReminderType type;
  final int hour;
  final int minute;
  final List<int> daysOfWeek; // 0 = Sunday, 6 = Saturday
  final bool enabled;
  final String? medicineDisease; // For medicine type
  final int? waterIntervalMinutes; // For water reminders in office
  final DateTime? customDate; // For one-time alcohol reminders
  final bool pauseDuringMeals; // For water reminders
  final DateTime createdAt;
  final DateTime updatedAt;

  Reminder({
    required this.id,
    required this.userId,
    required this.title,
    this.description,
    required this.type,
    required this.hour,
    required this.minute,
    required this.daysOfWeek,
    this.enabled = true,
    this.medicineDisease,
    this.waterIntervalMinutes,
    this.customDate,
    this.pauseDuringMeals = false,
    required this.createdAt,
    required this.updatedAt,
  });

  String get timeString => '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'description': description,
      'type': type.toString().split('.').last,
      'hour': hour,
      'minute': minute,
      'daysOfWeek': daysOfWeek.join(','),
      'enabled': enabled ? 1 : 0,
      'medicineDisease': medicineDisease,
      'waterIntervalMinutes': waterIntervalMinutes,
      'customDate': customDate?.toIso8601String(),
      'pauseDuringMeals': pauseDuringMeals ? 1 : 0,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Reminder.fromMap(Map<String, dynamic> map) {
    return Reminder(
      id: map['id'],
      userId: map['userId'],
      title: map['title'],
      description: map['description'],
      type: ReminderType.values.firstWhere(
          (e) => e.toString().split('.').last == map['type']),
      hour: map['hour'],
      minute: map['minute'],
      daysOfWeek: (map['daysOfWeek'] as String)
          .split(',')
          .map((e) => int.parse(e))
          .toList(),
      enabled: map['enabled'] == 1,
      medicineDisease: map['medicineDisease'],
      waterIntervalMinutes: map['waterIntervalMinutes'],
      customDate:
          map['customDate'] != null ? DateTime.parse(map['customDate']) : null,
      pauseDuringMeals: map['pauseDuringMeals'] == 1,
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }
}
