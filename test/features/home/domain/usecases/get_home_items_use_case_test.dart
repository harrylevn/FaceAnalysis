import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_app/core/error/failures.dart';
import 'package:flutter_app/features/home/domain/entities/home_item.dart';
import 'package:flutter_app/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_app/features/home/domain/usecases/get_home_items_use_case.dart';

class _MockHomeRepository extends Mock implements HomeRepository {}

void main() {
  late GetHomeItemsUseCase sut;
  late _MockHomeRepository mockRepository;

  setUp(() {
    mockRepository = _MockHomeRepository();
    sut = GetHomeItemsUseCase(mockRepository);
  });

  const tItems = [
    HomeItem(id: '1', title: 'Item 1', description: 'Description 1'),
    HomeItem(id: '2', title: 'Item 2'),
  ];

  group('GetHomeItemsUseCase', () {
    test('returns a list of HomeItems when the repository succeeds', () async {
      when(() => mockRepository.getHomeItems())
          .thenAnswer((_) async => const Right(tItems));

      final result = await sut();

      expect(result, const Right<Failure, List<HomeItem>>(tItems));
      verify(() => mockRepository.getHomeItems()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('returns a NetworkFailure when the repository fails', () async {
      when(() => mockRepository.getHomeItems())
          .thenAnswer((_) async => const Left(NetworkFailure()));

      final result = await sut();

      expect(
        result,
        const Left<Failure, List<HomeItem>>(NetworkFailure()),
      );
    });
  });
}
