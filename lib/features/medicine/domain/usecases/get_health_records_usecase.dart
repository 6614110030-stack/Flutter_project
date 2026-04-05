import 'package:dartz/dartz.dart';
import '../entities/health_record.dart';
import '../repositories/medicine_repository.dart';
import 'package:medpocket/core/error/failures.dart';

class GetHealthRecordsUseCase {
  final MedicineRepository repository;
  GetHealthRecordsUseCase(this.repository);

  Future<Either<Failure, List<HealthRecord>>> call(int medicineId) {
    return repository.getHealthRecords(medicineId);
  }
}
