import 'package:dio/dio.dart';
import 'package:flutter_app/core/error/exceptions.dart';

/// Thin wrapper around [Dio] providing typed HTTP helpers.
///
/// Maps [DioException] types to the appropriate domain [Exception] subclass:
/// - Connection/timeout errors → [NetworkException]
/// - HTTP 401 responses → [UnauthorizedException]
/// - All other errors → [ServerException]
class ApiClient {
  ApiClient({Dio? dio, required String baseUrl})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: baseUrl,
                connectTimeout: const Duration(seconds: 30),
                receiveTimeout: const Duration(seconds: 30),
              ),
            );

  final Dio _dio;

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _mapException(e, 'GET $path');
    }
  }

  Future<Response<T>> post<T>(
    String path, {
    Object? data,
    Options? options,
  }) async {
    try {
      return await _dio.post<T>(path, data: data, options: options);
    } on DioException catch (e) {
      throw _mapException(e, 'POST $path');
    }
  }

  Future<Response<T>> put<T>(
    String path, {
    Object? data,
    Options? options,
  }) async {
    try {
      return await _dio.put<T>(path, data: data, options: options);
    } on DioException catch (e) {
      throw _mapException(e, 'PUT $path');
    }
  }

  Future<Response<T>> delete<T>(
    String path, {
    Options? options,
  }) async {
    try {
      return await _dio.delete<T>(path, options: options);
    } on DioException catch (e) {
      throw _mapException(e, 'DELETE $path');
    }
  }

  /// Converts a [DioException] into the appropriate domain exception.
  static Exception _mapException(DioException e, String context) {
    switch (e.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return const NetworkException();
      case DioExceptionType.badResponse:
        if (e.response?.statusCode == 401) return const UnauthorizedException();
        return ServerException(
          e.response?.statusMessage ?? '$context failed (${e.response?.statusCode})',
        );
      case DioExceptionType.cancel:
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return ServerException(e.message ?? '$context failed');
    }
  }
}
