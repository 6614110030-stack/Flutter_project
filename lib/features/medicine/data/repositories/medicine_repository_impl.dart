import '../../domain/repositories/medicine_repository.dart';
import '../datasources/medicine_local_datasource.dart';
import '../datasources/medicine_remote_datasource.dart';
import '../models/medicine_model.dart';
import '../models/health_record_model.dart';
import 'package:dartz/dartz.dart';
import 'package:medpocket/core/error/failures.dart';
import '../../domain/entities/medicine.dart';
import '../../domain/entities/health_record.dart';

class MedicineRepositoryImpl implements MedicineRepository {
  final MedicineLocalDataSource localDataSource;
  final MedicineRemoteDataSource remoteDataSource;
  MedicineRepositoryImpl({required this.localDataSource, required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Medicine>>> getMedicines() async {
    try {
      final models = await localDataSource.getMedicines();
      final entities = models.map((m) => Medicine(
        id: m.id,
        name: m.name,
        dosage: m.dosage,
        instructions: m.instructions,
        category: m.category,
        imageUrl: m.imageUrl,
        createdAt: m.createdAt,
        updatedAt: m.updatedAt,
      )).toList();
      return Right(entities);
    } catch (_) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, Medicine>> addMedicine(Medicine medicine) async {
    try {
      final model = MedicineModel()
        ..name = medicine.name
        ..dosage = medicine.dosage
        ..instructions = medicine.instructions
        ..category = medicine.category
        ..imageUrl = medicine.imageUrl
        ..createdAt = medicine.createdAt
        ..updatedAt = medicine.updatedAt;
      final result = await localDataSource.addMedicine(model);
      return Right(medicine.copyWith(id: result.id));
    } catch (_) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, Medicine>> editMedicine(Medicine medicine) async {
    try {
      final model = MedicineModel()
        ..id = medicine.id
        ..name = medicine.name
        ..dosage = medicine.dosage
        ..instructions = medicine.instructions
        ..category = medicine.category
        ..imageUrl = medicine.imageUrl
        ..createdAt = medicine.createdAt
        ..updatedAt = medicine.updatedAt;
      await localDataSource.editMedicine(model);
      return Right(medicine);
    } catch (_) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteMedicine(int id) async {
    try {
      await localDataSource.deleteMedicine(id);
      return const Right(null);
    } catch (_) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<HealthRecord>>> getHealthRecords(int medicineId) async {
    try {
      final models = await localDataSource.getHealthRecords(medicineId);
      final entities = models.map((m) => HealthRecord(
        id: m.id,
        medicineId: m.medicineId,
        date: m.date,
        notes: m.notes,
        symptoms: m.symptoms,
      )).toList();
      return Right(entities);
    } catch (_) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> addHealthRecord(HealthRecord record) async {
    try {
      final model = HealthRecordModel()
        ..medicineId = record.medicineId
        ..date = record.date
        ..notes = record.notes
        ..symptoms = record.symptoms;
      await localDataSource.addHealthRecord(model);
      return const Right(null);
    } catch (_) {
      return Left(CacheFailure());
    }
  }
}
