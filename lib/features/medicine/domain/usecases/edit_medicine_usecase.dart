import 'package:dartz/dartz.dart';
import '../repositories/medicine_repository.dart';
import 'package:medpocket/core/error/failures.dart';
import '../entities/medicine.dart';

class EditMedicineUseCase {
  final MedicineRepository repository;
  EditMedicineUseCase(this.repository);

  Future<Either<Failure, Medicine>> call(Medicine medicine) {
    return repository.editMedicine(medicine);
  }
}