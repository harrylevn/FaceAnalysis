import 'package:dartz/dartz.dart';
import 'package:flutter_app/core/error/exceptions.dart';
import 'package:flutter_app/core/error/failures.dart';
import 'package:flutter_app/features/home/data/datasources/home_remote_data_source.dart';
import 'package:flutter_app/features/home/domain/entities/home_item.dart';
import 'package:flutter_app/features/home/domain/repositories/home_repository.dart';

/// Concrete implementation of [HomeRepository].
class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._remoteDataSource);

  final HomeRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, List<HomeItem>>> getHomeItems() async {
    try {
      final items = await _remoteDataSource.getHomeItems();
      return Right(items);
    } on NetworkException {
      return const Left(NetworkFailure());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
