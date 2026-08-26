import 'dart:developer';

import 'package:ac/core/utils/app_export.dart';

class DioClient {
  static final DioClient _instance = DioClient._internal();
  factory DioClient() => _instance;

  late final Dio _dio;

  DioClient._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: 'http://103.91.90.67/AashiApp/api/', // change base URL here
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        contentType: 'application/json',
      ),
    )..interceptors.add(AppInterceptor());
  }

  // Public getter to access Dio instance
  Dio get dio => _dio;

  // GET
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await _dio.get(path, queryParameters: queryParameters);
    } catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  // POST
  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
      );
    } catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  // PUT
  Future<Response> put(String path, {dynamic data}) async {
    try {
      return await _dio.put(path, data: data);
    } catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  // DELETE
  Future<Response> delete(String path, {dynamic data}) async {
    try {
      return await _dio.delete(path, data: data);
    } catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  // PATCH
  Future<Response> patch(String path, {dynamic data}) async {
    try {
      return await _dio.patch(path, data: data);
    } catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  // Error handler
  void _handleError(dynamic error) {
    if (error is DioException) {
      log('[Dio Error] ${error.message}');
      if (error.response != null) {
        log('[Response Data] ${error.response?.data}');
        log('[Status Code] ${error.response?.statusCode}');
      }
    } else {
      log('[Unexpected Error] $error');
    }
  }
}
