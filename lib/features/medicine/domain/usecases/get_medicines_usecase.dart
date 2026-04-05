import 'package:dartz/dartz.dart';
import '../entities/medicine.dart';
import '../repositories/medicine_repository.dart';
import 'package:medpocket/core/error/failures.dart';

class GetMedicinesUseCase {
  final MedicineRepository repository;
  GetMedicinesUseCase(this.repository);

  Future<Either<Failure, List<Medicine>>> call() {
    return repository.getMedicines();
  }
}
