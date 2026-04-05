import 'package:dartz/dartz.dart';
import '../entities/ai_summary.dart';
import 'package:medpocket/core/error/failures.dart';

abstract class AiRepository {
  Future<Either<Failure, AiSummary>> getAiSummary({
    required String name,
    required String dosage,
    required String instructions,
  });
}
