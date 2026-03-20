import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_app/core/error/failures.dart';
import 'package:flutter_app/features/auth/domain/entities/user.dart';
import 'package:flutter_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_app/features/auth/domain/usecases/login_use_case.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late LoginUseCase sut;
  late _MockAuthRepository mockRepository;

  setUp(() {
    mockRepository = _MockAuthRepository();
    sut = LoginUseCase(mockRepository);
  });

  const tEmail = 'test@example.com';
  const tPassword = 'password123';
  const tUser = User(id: '1', email: tEmail);
  const tParams = LoginParams(email: tEmail, password: tPassword);

  group('LoginUseCase', () {
    test('returns a User when the repository login succeeds', () async {
      when(
        () => mockRepository.login(email: tEmail, password: tPassword),
      ).thenAnswer((_) async => const Right(tUser));

      final result = await sut(tParams);

      expect(result, const Right<Failure, User>(tUser));
      verify(
        () => mockRepository.login(email: tEmail, password: tPassword),
      ).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('returns a ServerFailure when the repository returns a failure',
        () async {
      when(
        () => mockRepository.login(email: tEmail, password: tPassword),
      ).thenAnswer((_) async => const Left(ServerFailure('Login failed')));

      final result = await sut(tParams);

      expect(result, const Left<Failure, User>(ServerFailure('Login failed')));
    });
  });
}
