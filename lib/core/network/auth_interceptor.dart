import 'package:dio/dio.dart';
import 'package:e_commerce/core/cache/cache_constants.dart';
import 'package:e_commerce/core/network/api_constants.dart';
import '../cache/secure_storage_interface.dart';

class AuthInterceptor extends Interceptor {
  final SecureStorage _secureStorage;

  AuthInterceptor(this._secureStorage);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final token = await _secureStorage.getSecureData(CacheConstants.token);

      if (token != null && token.isNotEmpty) {
        options.headers[ApiConstants.tokenHeaderKey] = token;
      }

      handler.next(options);
    } catch (error) {
      handler.reject(DioException(requestOptions: options, error: error));
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      await _secureStorage.removeSecureData(key: CacheConstants.token);
    }

    return handler.next(err);
  }
}
