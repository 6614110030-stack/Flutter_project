part of 'medicine_bloc.dart';

abstract class MedicineState {}

class MedicineLoading extends MedicineState {}

class MedicineLoaded extends MedicineState {
  final List<Medicine> medicines;
  final List<HealthRecord> healthRecords;

  MedicineLoaded(this.medicines, {this.healthRecords = const []});
}

class HealthRecordsLoaded extends MedicineState {
  final List<HealthRecord> records;
  HealthRecordsLoaded(this.records);
}

class MedicineError extends MedicineState {}
