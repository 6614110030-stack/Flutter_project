import '../../domain/repositories/drug_info_repository.dart';
import '../datasources/medicine_remote_datasource.dart';
import 'package:dartz/dartz.dart';
import 'package:medpocket/core/error/failures.dart';

class DrugInfoRepositoryImpl implements DrugInfoRepository {
  final MedicineRemoteDataSource remoteDataSource;
  DrugInfoRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, Map<String, dynamic>>> getDrugInfo(String name) async {
    try {
      final dto = await remoteDataSource.fetchDrugInfo(name);
      return Right(dto.toJson());
    } catch (_) {
      return Left(ServerFailure());
    }
  }
}
