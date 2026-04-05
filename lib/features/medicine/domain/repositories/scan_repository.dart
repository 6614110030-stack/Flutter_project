import 'package:dartz/dartz.dart';
import 'package:medpocket/core/error/failures.dart';

abstract class ScanRepository {
  Future<Either<Failure, String>> scanText(String imagePath);
}
