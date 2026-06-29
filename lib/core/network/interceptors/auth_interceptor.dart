// lib/core/network/interceptors/auth_interceptor.dart
import 'package:dio/dio.dart';

import '../../security/token_manager.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokenManager);

  final TokenManager _tokenManager;

  @override
  Future<void> onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    final sid = await _tokenManager.sessionId;
    if (sid != null && sid.isNotEmpty) {
      options.headers['Cookie'] = 'sid=$sid';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    handler.next(err);
  }
}