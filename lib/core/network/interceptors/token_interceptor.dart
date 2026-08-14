import 'package:dio/dio.dart';
import 'package:bloc_base/core/utils/auth_storage.dart';

class TokenInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['Authorization'] = 'Bearer ${AuthStorage.token}';
    handler.next(options);
  }
}