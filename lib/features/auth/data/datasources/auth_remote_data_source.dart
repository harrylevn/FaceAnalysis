import 'package:flutter_app/core/error/exceptions.dart';
import 'package:flutter_app/core/network/api_client.dart';
import 'package:flutter_app/features/auth/data/models/user_model.dart';

/// Contract for remote authentication operations.
abstract interface class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});
  Future<void> logout();
  Future<UserModel?> getCurrentUser();
}

/// Default implementation backed by [ApiClient].
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final response = await _apiClient.post<Map<String, dynamic>>(
      '/auth/login',
      data: {'email': email, 'password': password},
    );
    final data = response.data;
    if (data == null) throw const ServerException('Empty response from server');
    return UserModel.fromJson(data);
  }

  @override
  Future<void> logout() async {
    await _apiClient.post<void>('/auth/logout');
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final response =
        await _apiClient.get<Map<String, dynamic>>('/auth/me');
    final data = response.data;
    return data != null ? UserModel.fromJson(data) : null;
  }
}
