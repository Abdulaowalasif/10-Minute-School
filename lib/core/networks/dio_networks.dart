import 'package:dio/dio.dart';
import 'package:projects/core/constants/app_strings.dart';

abstract final class DioNetworks {
  static const String baseUrl = AppStrings.BASE_URL;

  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 15),
      headers: AppStrings.HEADERS,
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
        return Exception(AppStrings.CONNECTION_TIMEOUT);

      case DioExceptionType.sendTimeout:
        return Exception(AppStrings.REQUEST_TIMEOUT);

      case DioExceptionType.receiveTimeout:
        return Exception(AppStrings.RESPONSE_TIMEOUT);

      case DioExceptionType.badResponse:
        final responseData = error.response?.data;
        String message =
            '${AppStrings.SERVER_ERROR} ${error.response?.statusCode}';
        if (responseData is Map &&
            responseData.containsKey(AppStrings.MESSAGE)) {
          message = responseData[AppStrings.MESSAGE].toString();
        } else if (responseData is String && responseData.isNotEmpty) {
          message = responseData;
        }
        return Exception(message);

      case DioExceptionType.connectionError:
        return Exception(AppStrings.CONNECTION_ERROR);

      case DioExceptionType.cancel:
        return Exception(AppStrings.REQUEST_CANCEL);

      default:
        return Exception(error.message ?? AppStrings.SOMETHING_WENT_WRONG);
    }
  }
}
