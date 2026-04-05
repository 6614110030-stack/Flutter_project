import 'package:dartz/dartz.dart';
import '../entities/medicine.dart';
import '../entities/health_record.dart';
import 'package:medpocket/core/error/failures.dart';

abstract class MedicineRepository {
  Future<Either<Failure, List<Medicine>>> getMedicines();
  Future<Either<Failure, Medicine>> addMedicine(Medicine medicine);
  Future<Either<Failure, Medicine>> editMedicine(Medicine medicine);
  Future<Either<Failure, void>> deleteMedicine(int id);
  Future<Either<Failure, List<HealthRecord>>> getHealthRecords(int medicineId);
  Future<Either<Failure, void>> addHealthRecord(HealthRecord record);
}
