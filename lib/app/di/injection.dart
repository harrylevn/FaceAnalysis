import 'package:get_it/get_it.dart';
import 'package:flutter_app/core/network/api_client.dart';
import 'package:flutter_app/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:flutter_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_app/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:flutter_app/features/auth/domain/usecases/login_use_case.dart';
import 'package:flutter_app/features/auth/domain/usecases/logout_use_case.dart';
import 'package:flutter_app/features/home/data/datasources/home_remote_data_source.dart';
import 'package:flutter_app/features/home/data/repositories/home_repository_impl.dart';
import 'package:flutter_app/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_app/features/home/domain/usecases/get_home_items_use_case.dart';

final GetIt getIt = GetIt.instance;

// Replace with your actual base URL or use environment variables.
// See CODING_RULES.md: never hardcode secrets in source code.
const String _baseUrl = 'https://api.example.com';

/// Registers all dependencies with the service locator.
///
/// To use injectable code generation instead, add `@injectable` /
/// `@singleton` / `@lazySingleton` annotations to your classes and run:
///   dart run build_runner build --delete-conflicting-outputs
void configureDependencies() {
  // ── Core ──────────────────────────────────────────────────────────────────
  getIt.registerSingleton<ApiClient>(ApiClient(baseUrl: _baseUrl));

  // ── Auth: data layer ──────────────────────────────────────────────────────
  getIt.registerSingleton<AuthRemoteDataSource>(
    AuthRemoteDataSourceImpl(getIt<ApiClient>()),
  );
  getIt.registerSingleton<AuthLocalDataSource>(
    AuthLocalDataSourceImpl(<String, String>{}),
  );
  getIt.registerSingleton<AuthRepository>(
    AuthRepositoryImpl(
      remoteDataSource: getIt<AuthRemoteDataSource>(),
      localDataSource: getIt<AuthLocalDataSource>(),
    ),
  );

  // ── Auth: domain (use cases) ──────────────────────────────────────────────
  getIt.registerFactory<LoginUseCase>(
    () => LoginUseCase(getIt<AuthRepository>()),
  );
  getIt.registerFactory<LogoutUseCase>(
    () => LogoutUseCase(getIt<AuthRepository>()),
  );
  getIt.registerFactory<GetCurrentUserUseCase>(
    () => GetCurrentUserUseCase(getIt<AuthRepository>()),
  );

  // ── Home: data layer ──────────────────────────────────────────────────────
  getIt.registerSingleton<HomeRemoteDataSource>(
    HomeRemoteDataSourceImpl(getIt<ApiClient>()),
  );
  getIt.registerSingleton<HomeRepository>(
    HomeRepositoryImpl(getIt<HomeRemoteDataSource>()),
  );

  // ── Home: domain (use cases) ──────────────────────────────────────────────
  getIt.registerFactory<GetHomeItemsUseCase>(
    () => GetHomeItemsUseCase(getIt<HomeRepository>()),
  );
}
