import 'package:dartz/dartz.dart';
import '../entities/medicine.dart';
import '../repositories/medicine_repository.dart';
import 'package:medpocket/core/error/failures.dart';

class AddMedicineUseCase {
  final MedicineRepository repository;
  AddMedicineUseCase(this.repository);

  Future<Either<Failure, Medicine>> call(Medicine medicine) {
    return repository.addMedicine(medicine);
  }
}
