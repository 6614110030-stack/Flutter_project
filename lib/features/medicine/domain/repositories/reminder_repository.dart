import '../entities/reminder.dart';

abstract class ReminderRepository {
  Future<List<Reminder>> getReminders(int medicineId);
  Future<Reminder> addReminder(Reminder reminder);
  Future<void> updateReminder(Reminder reminder);
  Future<void> deleteReminder(int id);
  Future<List<Reminder>> getAllReminders();
}
