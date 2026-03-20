import 'package:dartz/dartz.dart';
import 'package:flutter_app/core/error/failures.dart';
import 'package:flutter_app/features/home/domain/entities/home_item.dart';

/// Contract for fetching home-screen content.
abstract interface class HomeRepository {
  Future<Either<Failure, List<HomeItem>>> getHomeItems();
}
