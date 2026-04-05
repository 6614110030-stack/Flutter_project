import '../entities/reminder.dart';
import '../repositories/reminder_repository.dart';

class GetRemindersUseCase {
  final ReminderRepository repository;
  GetRemindersUseCase(this.repository);

  Future<List<Reminder>> call(int medicineId) {
    return repository.getReminders(medicineId);
  }
}

class AddReminderUseCase {
  final ReminderRepository repository;
  AddReminderUseCase(this.repository);

  Future<Reminder> call(Reminder reminder) {
    return repository.addReminder(reminder);
  }
}

class UpdateReminderUseCase {
  final ReminderRepository repository;
  UpdateReminderUseCase(this.repository);

  Future<void> call(Reminder reminder) {
    return repository.updateReminder(reminder);
  }
}

class DeleteReminderUseCase {
  final ReminderRepository repository;
  DeleteReminderUseCase(this.repository);

  Future<void> call(int id) {
    return repository.deleteReminder(id);
  }
}

class GetAllRemindersUseCase {
  final ReminderRepository repository;
  GetAllRemindersUseCase(this.repository);

  Future<List<Reminder>> call() {
    return repository.getAllReminders();
  }
}
