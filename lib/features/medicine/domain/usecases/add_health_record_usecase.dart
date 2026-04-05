import 'package:dartz/dartz.dart';
import '../entities/health_record.dart';
import '../repositories/medicine_repository.dart';
import 'package:medpocket/core/error/failures.dart';

class AddHealthRecordUseCase {
  final MedicineRepository repository;
  AddHealthRecordUseCase(this.repository);

  Future<Either<Failure, void>> call(HealthRecord record) {
    return repository.addHealthRecord(record);
  }
}
