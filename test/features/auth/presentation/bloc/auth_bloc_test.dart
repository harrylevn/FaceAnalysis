import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_app/core/error/failures.dart';
import 'package:flutter_app/features/auth/domain/entities/user.dart';
import 'package:flutter_app/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:flutter_app/features/auth/domain/usecases/login_use_case.dart';
import 'package:flutter_app/features/auth/domain/usecases/logout_use_case.dart';
import 'package:flutter_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:flutter_app/features/auth/presentation/bloc/auth_state.dart';

class _MockLoginUseCase extends Mock implements LoginUseCase {}

class _MockLogoutUseCase extends Mock implements LogoutUseCase {}

class _MockGetCurrentUserUseCase extends Mock
    implements GetCurrentUserUseCase {}

void main() {
  late _MockLoginUseCase mockLoginUseCase;
  late _MockLogoutUseCase mockLogoutUseCase;
  late _MockGetCurrentUserUseCase mockGetCurrentUserUseCase;

  setUpAll(() {
    registerFallbackValue(const LoginParams(email: '', password: ''));
  });

  setUp(() {
    mockLoginUseCase = _MockLoginUseCase();
    mockLogoutUseCase = _MockLogoutUseCase();
    mockGetCurrentUserUseCase = _MockGetCurrentUserUseCase();
  });

  AuthBloc buildBloc() => AuthBloc(
        loginUseCase: mockLoginUseCase,
        logoutUseCase: mockLogoutUseCase,
        getCurrentUserUseCase: mockGetCurrentUserUseCase,
      );

  const tEmail = 'test@example.com';
  const tPassword = 'password123';
  const tUser = User(id: '1', email: tEmail);

  group('AuthBloc', () {
    test('initial state is AuthInitial', () {
      expect(buildBloc().state, const AuthInitial());
    });

    group('LoginSubmitted', () {
      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthAuthenticated] when login succeeds',
        build: () {
          when(() => mockLoginUseCase(any()))
              .thenAnswer((_) async => const Right(tUser));
          return buildBloc();
        },
        act: (bloc) => bloc.add(
          const LoginSubmitted(email: tEmail, password: tPassword),
        ),
        expect: () => [const AuthLoading(), const AuthAuthenticated(tUser)],
      );

      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthFailure] when login returns a failure',
        build: () {
          when(() => mockLoginUseCase(any())).thenAnswer(
            (_) async => const Left(ServerFailure('Invalid credentials')),
          );
          return buildBloc();
        },
        act: (bloc) => bloc.add(
          const LoginSubmitted(email: tEmail, password: tPassword),
        ),
        expect: () => [
          const AuthLoading(),
          const AuthFailure('Invalid credentials'),
        ],
      );
    });

    group('LogoutRequested', () {
      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthUnauthenticated] when logout succeeds',
        build: () {
          when(() => mockLogoutUseCase())
              .thenAnswer((_) async => const Right(null));
          return buildBloc();
        },
        act: (bloc) => bloc.add(const LogoutRequested()),
        expect: () =>
            [const AuthLoading(), const AuthUnauthenticated()],
      );
    });

    group('AuthCheckRequested', () {
      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthAuthenticated] when a cached user exists',
        build: () {
          when(() => mockGetCurrentUserUseCase())
              .thenAnswer((_) async => const Right(tUser));
          return buildBloc();
        },
        act: (bloc) => bloc.add(const AuthCheckRequested()),
        expect: () => [const AuthLoading(), const AuthAuthenticated(tUser)],
      );

      blocTest<AuthBloc, AuthState>(
        'emits [AuthLoading, AuthUnauthenticated] when no user is found',
        build: () {
          when(() => mockGetCurrentUserUseCase())
              .thenAnswer((_) async => const Right(null));
          return buildBloc();
        },
        act: (bloc) => bloc.add(const AuthCheckRequested()),
        expect: () =>
            [const AuthLoading(), const AuthUnauthenticated()],
      );
    });
  });
}
