import 'package:dartz/dartz.dart';
import '../repositories/medicine_repository.dart';
import 'package:medpocket/core/error/failures.dart';

class DeleteMedicineUseCase {
  final MedicineRepository repository;
  DeleteMedicineUseCase(this.repository);

  Future<Either<Failure, void>> call(int id) {
    return repository.deleteMedicine(id);
  }
}
