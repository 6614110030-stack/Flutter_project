import 'package:dartz/dartz.dart';
import '../entities/ai_summary.dart';
import '../repositories/ai_repository.dart';
import 'package:medpocket/core/error/failures.dart';

class GetAiSummaryUseCase {
  final AiRepository repository;
  GetAiSummaryUseCase(this.repository);

  Future<Either<Failure, AiSummary>> call({
    required String name,
    required String dosage,
    required String instructions,
  }) {
    return repository.getAiSummary(
      name: name,
      dosage: dosage,
      instructions: instructions,
    );
  }
}
