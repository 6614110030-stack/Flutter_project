import '../../domain/entities/reminder.dart';
import '../../domain/repositories/reminder_repository.dart';
import '../datasources/reminder_local_datasource.dart';

class ReminderRepositoryImpl implements ReminderRepository {
  final ReminderLocalDataSource localDataSource;

  ReminderRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Reminder>> getReminders(int medicineId) async {
    return await localDataSource.getReminders(medicineId);
  }

  @override
  Future<Reminder> addReminder(Reminder reminder) async {
    return await localDataSource.addReminder(reminder);
  }

  @override
  Future<void> updateReminder(Reminder reminder) async {
    return await localDataSource.updateReminder(reminder);
  }

  @override
  Future<void> deleteReminder(int id) async {
    return await localDataSource.deleteReminder(id);
  }

  @override
  Future<List<Reminder>> getAllReminders() async {
    return await localDataSource.getAllReminders();
  }
}
