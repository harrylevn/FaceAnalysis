import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_app/core/error/failures.dart';
import 'package:flutter_app/features/home/domain/entities/home_item.dart';
import 'package:flutter_app/features/home/domain/usecases/get_home_items_use_case.dart';
import 'package:flutter_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:flutter_app/features/home/presentation/cubit/home_state.dart';

class _MockGetHomeItemsUseCase extends Mock implements GetHomeItemsUseCase {}

void main() {
  late _MockGetHomeItemsUseCase mockUseCase;

  setUp(() {
    mockUseCase = _MockGetHomeItemsUseCase();
  });

  const tItems = [
    HomeItem(id: '1', title: 'Item 1', description: 'A description'),
    HomeItem(id: '2', title: 'Item 2'),
  ];

  group('HomeCubit', () {
    test('initial state is HomeInitial', () {
      expect(HomeCubit(mockUseCase).state, const HomeInitial());
    });

    group('loadItems', () {
      blocTest<HomeCubit, HomeState>(
        'emits [HomeLoading, HomeLoaded] when use case returns items',
        build: () {
          when(() => mockUseCase())
              .thenAnswer((_) async => const Right(tItems));
          return HomeCubit(mockUseCase);
        },
        act: (cubit) => cubit.loadItems(),
        expect: () => [const HomeLoading(), const HomeLoaded(tItems)],
      );

      blocTest<HomeCubit, HomeState>(
        'emits [HomeLoading, HomeFailure] when use case returns a failure',
        build: () {
          when(() => mockUseCase()).thenAnswer(
            (_) async => const Left(ServerFailure('Server error')),
          );
          return HomeCubit(mockUseCase);
        },
        act: (cubit) => cubit.loadItems(),
        expect: () => [
          const HomeLoading(),
          const HomeFailure('Server error'),
        ],
      );
    });
  });
}
