import '../../domain/repositories/ai_repository.dart';
import '../datasources/ai_local_datasource.dart';
import '../datasources/ai_remote_datasource.dart';
import '../models/ai_summary_hive_model.dart';
import 'package:dartz/dartz.dart';
import 'package:medpocket/core/error/failures.dart';
import '../../domain/entities/ai_summary.dart';

class AiRepositoryImpl implements AiRepository {
  final AiLocalDataSource localDataSource;
  final AiRemoteDataSource remoteDataSource;
  AiRepositoryImpl({required this.localDataSource, required this.remoteDataSource});

  @override
  Future<Either<Failure, AiSummary>> getAiSummary({
    required String name,
    required String dosage,
    required String instructions,
  }) async {
    try {
      final cache = await localDataSource.getCachedSummary(name);
      if (cache != null && DateTime.now().difference(cache.cachedAt).inDays < 7) {
        return Right(AiSummary(
          summary: cache.summary,
          sideEffects: cache.sideEffects,
          warnings: cache.warnings,
          category: cache.category,
          cachedAt: cache.cachedAt,
        ));
      }
      final dto = await remoteDataSource.fetchAiSummary(
        name: name,
        dosage: dosage,
        instructions: instructions,
      );
      final hiveModel = AiSummaryHiveModel(
        summary: dto.summary,
        sideEffects: dto.sideEffects,
        warnings: dto.warnings,
        category: dto.category,
        cachedAt: DateTime.now(),
      );
      await localDataSource.cacheSummary(name, hiveModel);
      return Right(AiSummary(
        summary: dto.summary,
        sideEffects: dto.sideEffects,
        warnings: dto.warnings,
        category: dto.category,
        cachedAt: hiveModel.cachedAt,
      ));
    } catch (_) {
      return Left(ServerFailure());
    }
  }
}
