// lib/core/network/frappe_client.dart
import 'package:dio/dio.dart';

import '../security/token_manager.dart';
import 'interceptors/auth_interceptor.dart';

Dio createFrappeClient({
  required String baseUrl,
  required TokenManager tokenManager,
}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ),
  );

  dio.interceptors.add(AuthInterceptor(tokenManager));

  return dio;
}