import '../../domain/entities/reminder.dart';

abstract class ReminderLocalDataSource {
  Future<List<Reminder>> getReminders(int medicineId);
  Future<Reminder> addReminder(Reminder reminder);
  Future<void> updateReminder(Reminder reminder);
  Future<void> deleteReminder(int id);
  Future<List<Reminder>> getAllReminders();
}

class ReminderLocalDataSourceImpl implements ReminderLocalDataSource {
  final List<Reminder> _reminders = [];

  @override
  Future<List<Reminder>> getReminders(int medicineId) async {
    return _reminders.where((r) => r.medicineId == medicineId).toList();
  }

  @override
  Future<Reminder> addReminder(Reminder reminder) async {
    final newReminder = reminder.copyWith(
      id: _reminders.isEmpty ? 1 : (_reminders.map((r) => r.id).reduce((a, b) => a > b ? a : b) + 1),
    );
    _reminders.add(newReminder);
    return newReminder;
  }

  @override
  Future<void> updateReminder(Reminder reminder) async {
    final index = _reminders.indexWhere((r) => r.id == reminder.id);
    if (index != -1) {
      _reminders[index] = reminder;
    }
  }

  @override
  Future<void> deleteReminder(int id) async {
    _reminders.removeWhere((r) => r.id == id);
  }

  @override
  Future<List<Reminder>> getAllReminders() async {
    return _reminders;
  }
}
