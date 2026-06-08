import '../models/reminder_model.dart';
import 'database_service.dart';
import 'notification_service.dart';

class ReminderService {
  static final ReminderService _instance = ReminderService._internal();
  final DatabaseService _dbService = DatabaseService();
  final NotificationService _notificationService = NotificationService();

  factory ReminderService() {
    return _instance;
  }

  ReminderService._internal();

  Future<void> addReminder(Reminder reminder) async {
    await _dbService.insertReminder(reminder);
    await _scheduleReminder(reminder);
  }

  Future<void> updateReminder(Reminder reminder) async {
    await _dbService.updateReminder(reminder);
    await _notificationService.cancelNotification(reminder.id.hashCode);
    if (reminder.enabled) {
      await _scheduleReminder(reminder);
    }
  }

  Future<void> deleteReminder(String reminderId) async {
    await _dbService.deleteReminder(reminderId);
    await _notificationService.cancelNotification(reminderId.hashCode);
  }

  Future<List<Reminder>> getUserReminders(String userId) async {
    return await _dbService.getUserReminders(userId);
  }

  Future<List<Reminder>> getTodayReminders(String userId) async {
    return await _dbService.getTodayReminders(userId);
  }

  Future<void> _scheduleReminder(Reminder reminder) async {
    if (!reminder.enabled) return;

    String title = reminder.title;
    String body = reminder.description ?? '';

    // Customize message based on type
    switch (reminder.type) {
      case ReminderType.medicine:
        body = 'Time to take your medicine for ${reminder.medicineDisease}';
        break;
      case ReminderType.breakfast:
        body = 'Good morning! Time for breakfast';
        break;
      case ReminderType.lunch:
        body = 'Time for lunch!';
        break;
      case ReminderType.dinner:
        body = 'Time for dinner!';
        break;
      case ReminderType.gym:
        body = 'Time for your gym workout!';
        break;
      case ReminderType.protein:
        body = 'Take protein before gym';
        break;
      case ReminderType.water:
        body = 'Stay hydrated! Time to drink water';
        break;
      case ReminderType.alcohol:
        body = 'Your scheduled drink time';
        break;
      case ReminderType.custom:
        break;
    }

    // For one-time notifications (like alcohol on specific date)
    if (reminder.customDate != null) {
      final id = reminder.id.hashCode;
      await _notificationService.showNotification(
        id: id.abs(),
        title: title,
        body: body,
        payload: reminder.id,
      );
    } else {
      // For recurring reminders
      await _notificationService.scheduleNotification(
        id: reminder.id.hashCode.abs(),
        title: title,
        body: body,
        hour: reminder.hour,
        minute: reminder.minute,
        daysOfWeek: reminder.daysOfWeek,
        payload: reminder.id,
      );
    }
  }

  // Check if water reminder should be paused during meal times
  bool shouldPauseWaterReminder(List<Reminder> reminders) {
    final now = DateTime.now();
    final currentTime = now.hour * 60 + now.minute;

    // Check lunch time (typically 12:00-13:00)
    final lunch = reminders.firstWhere(
      (r) => r.type == ReminderType.lunch,
      orElse: () => Reminder(
        id: '',
        userId: '',
        title: '',
        type: ReminderType.lunch,
        hour: 12,
        minute: 0,
        daysOfWeek: [],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    );

    final lunchTime = lunch.hour * 60 + lunch.minute;
    if (currentTime >= lunchTime && currentTime < lunchTime + 60) {
      return true;
    }

    // Check dinner time (typically 19:00-20:00)
    final dinner = reminders.firstWhere(
      (r) => r.type == ReminderType.dinner,
      orElse: () => Reminder(
        id: '',
        userId: '',
        title: '',
        type: ReminderType.dinner,
        hour: 19,
        minute: 0,
        daysOfWeek: [],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    );

    final dinnerTime = dinner.hour * 60 + dinner.minute;
    if (currentTime >= dinnerTime && currentTime < dinnerTime + 60) {
      return true;
    }

    return false;
  }
}
