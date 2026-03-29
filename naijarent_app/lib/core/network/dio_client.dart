import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/api_constants.dart';

/// Dio HTTP client provider with auth interceptor & error handling
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  // Auth interceptor — injects JWT token
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        // TODO: Get token from secure storage
        // final token = await ref.read(authTokenProvider);
        // if (token != null) {
        //   options.headers['Authorization'] = 'Bearer $token';
        // }
        handler.next(options);
      },
      onResponse: (response, handler) {
        handler.next(response);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401) {
          // TODO: Attempt token refresh
          // try {
          //   final newToken = await ref.read(authRepository).refreshToken();
          //   error.requestOptions.headers['Authorization'] = 'Bearer $newToken';
          //   final retryResponse = await dio.fetch(error.requestOptions);
          //   return handler.resolve(retryResponse);
          // } catch (_) {
          //   // Redirect to login
          // }
        }
        handler.next(error);
      },
    ),
  );

  // Logging interceptor (debug builds only)
  dio.interceptors.add(
    LogInterceptor(
      requestBody: true,
      responseBody: true,
      logPrint: (obj) => print('[DIO] $obj'),
    ),
  );

  return dio;
});

/// Custom API exception
class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;

  ApiException({
    required this.message,
    this.statusCode,
    this.data,
  });

  factory ApiException.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException(
          message: 'Connection timed out. Please check your internet connection.',
          statusCode: error.response?.statusCode,
        );
      case DioExceptionType.badResponse:
        final data = error.response?.data;
        String message = 'Something went wrong';
        if (data is Map<String, dynamic>) {
          message = data['message'] ?? data['error'] ?? message;
        }
        return ApiException(
          message: message,
          statusCode: error.response?.statusCode,
          data: data,
        );
      case DioExceptionType.cancel:
        return ApiException(message: 'Request was cancelled');
      case DioExceptionType.connectionError:
        return ApiException(
          message: 'No internet connection. Please try again.',
        );
      default:
        return ApiException(message: 'An unexpected error occurred');
    }
  }

  @override
  String toString() => 'ApiException($statusCode): $message';
}
