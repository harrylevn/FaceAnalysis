import 'package:dartz/dartz.dart';
import 'package:flutter_app/core/error/failures.dart';
import 'package:flutter_app/features/home/domain/entities/home_item.dart';
import 'package:flutter_app/features/home/domain/repositories/home_repository.dart';

/// Fetches the list of items to display on the home screen.
class GetHomeItemsUseCase {
  const GetHomeItemsUseCase(this._repository);

  final HomeRepository _repository;

  Future<Either<Failure, List<HomeItem>>> call() =>
      _repository.getHomeItems();
}
