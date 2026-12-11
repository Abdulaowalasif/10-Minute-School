
import 'package:dio/dio.dart';

class DioNetworks {
  DioNetworks._();

  static const String baseUrl = 'http://192.168.1.208:3000/';

  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  // GET Method
  static Future<Response> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      return await _dio.get(
        endpoint,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // POST Method
  static Future<Response> post(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      return await _dio.post(
        endpoint,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Error Handler
  static Exception _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return Exception('Connection timeout');

      case DioExceptionType.sendTimeout:
        return Exception('Request send timeout');

      case DioExceptionType.receiveTimeout:
        return Exception('Response timeout');

      case DioExceptionType.badResponse:
        final responseData = error.response?.data;
        String message = 'Server error: ${error.response?.statusCode}';
        if (responseData is Map && responseData.containsKey('message')) {
          message = responseData['message'].toString();
        } else if (responseData is String && responseData.isNotEmpty) {
          message = responseData;
        }
        return Exception(message);

      case DioExceptionType.connectionError:
        return Exception('No internet connection or server unreachable');

      case DioExceptionType.cancel:
        return Exception('Request cancelled');

      default:
        return Exception(error.message ?? 'Something went wrong');
    }
  }
}
