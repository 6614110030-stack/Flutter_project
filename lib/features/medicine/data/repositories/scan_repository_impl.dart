import 'package:dartz/dartz.dart';
import 'package:medpocket/core/error/failures.dart';
import '../../domain/repositories/scan_repository.dart';
import '../datasources/mlkit_scan_datasource.dart';

class ScanRepositoryImpl implements ScanRepository {
  final MlKitScanDataSource mlKitDataSource;

  ScanRepositoryImpl({required this.mlKitDataSource});

  @override
  Future<Either<Failure, String>> scanText(String imagePath) async {
    try {
      final result = await mlKitDataSource.scanText(imagePath);
      if (result.isEmpty) {
        return Left(ScanFailure());
      }
      return Right(result);
    } catch (e) {
      return Left(ScanFailure());
    }
  }
}
