import 'dart:developer';

import 'package:ac/core/utils/app_export.dart';

class AppInterceptor extends Interceptor {
  // Called before every request
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    log('[REQUEST] => ${options.method} ${options.uri}');
    log('[HEADERS] => ${options.headers}');
    if (options.data != null) {
      log('[DATA] => ${options.data}');
    }

    handler.next(options); // continue
  }

  // Called after a successful response
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    log('[RESPONSE] => ${response.statusCode} ${response.data}');
    handler.next(response); // continue
  }

  // Called on error
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    log('[ERROR] => ${err.response?.statusCode} ${err.message}');

    /*
    // Handle unauthorized token (401)
    if (err.response?.statusCode == 401) {
      // Example: remove token and navigate to login
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth_token');

      // You could trigger logout logic or a global redirect here
      log('Token expired — logging out user...');
    }
*/

    handler.next(err); // continue error handling
  }
}
