import 'package:dartz/dartz.dart';
import 'package:medpocket/core/error/failures.dart';
import '../repositories/scan_repository.dart';

class ScanLabelUseCase {
  final ScanRepository repository;

  ScanLabelUseCase(this.repository);

  Future<Either<Failure, String>> call(String imagePath) {
    return repository.scanText(imagePath);
  }
}
