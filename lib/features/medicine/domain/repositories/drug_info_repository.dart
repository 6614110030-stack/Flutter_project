import 'package:dartz/dartz.dart';
import 'package:medpocket/core/error/failures.dart';

abstract class DrugInfoRepository {
  Future<Either<Failure, Map<String, dynamic>>> getDrugInfo(String name);
}
