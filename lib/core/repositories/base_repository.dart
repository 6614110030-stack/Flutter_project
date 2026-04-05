import 'package:medpocket/core/error/failures.dart';
import 'package:dartz/dartz.dart';

abstract class BaseRepository<T> {
  Future<Either<Failure, T>> getAll();
  Future<Either<Failure, T>> add(T item);
  Future<Either<Failure, void>> delete(int id);
}
