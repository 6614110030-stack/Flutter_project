part of 'medicine_bloc.dart';

abstract class MedicineEvent {}

class LoadMedicines extends MedicineEvent {}

class AddMedicine extends MedicineEvent {
  final Medicine medicine;
  AddMedicine(this.medicine);
}

class DeleteMedicine extends MedicineEvent {
  final int id;
  DeleteMedicine(this.id);
}

class EditMedicine extends MedicineEvent {
  final int id;
  final String name;
  final String dosage;
  final String category;
  final String instructions;
  EditMedicine({
    required this.id,
    required this.name,
    required this.dosage,
    required this.category,
    required this.instructions,
  });
}

class GetHealthRecords extends MedicineEvent {
  final int medicineId;
  GetHealthRecords(this.medicineId);
}

class AddHealthRecord extends MedicineEvent {
  final HealthRecord record;
  AddHealthRecord(this.record);
}
