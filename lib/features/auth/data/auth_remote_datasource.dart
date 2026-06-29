import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

abstract class AuthRemoteDatasource {
  Future<LoginResponseDto> login(String username, String password);
  Future<void> logout();
  Future<void> sendSignupOtp(String email);
  Future<void> verifySignupOtp(String email, String otp);
  Future<void> sendPasswordResetOtp(String email);
  Future<void> verifyPasswordResetOtp(String email, String otp);
  Future<void> resetPassword(String email, String newPassword);
}

class LoginResponseDto {
  const LoginResponseDto({
    required this.fullName,
    required this.userId,
    required this.sessionId,
    this.apiKey,
    this.apiSecret,
  });

  final String fullName;
  final String userId;
  final String sessionId;
  final String? apiKey;
  final String? apiSecret;
}

@LazySingleton(as: AuthRemoteDatasource)
class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  AuthRemoteDatasourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<LoginResponseDto> login(String username, String password) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/api/method/login',
      data: {'usr': username, 'pwd': password},
      options: Options(
        contentType: Headers.formUrlEncodedContentType,
        followRedirects: false,
        validateStatus: (status) => status != null && status < 500,
      ),
    );

    if (response.statusCode != 200) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
      );
    }

    final body = response.data ?? {};
    final fullName = body['full_name'] as String? ?? username;

    final setCookieHeaders = response.headers.map['set-cookie'] ?? [];
    String? sid;
    for (final header in setCookieHeaders) {
      final match = RegExp(r'sid=([^;]+)').firstMatch(header);
      if (match != null) {
        sid = match.group(1);
        break;
      }
    }

    if (sid == null || sid.isEmpty || sid == 'Guest') {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
        error: 'invalid_credentials',
      );
    }

    return LoginResponseDto(
      fullName: fullName,
      userId: username,
      sessionId: sid,
      apiKey: body['api_key'] as String?,
      apiSecret: body['api_secret'] as String?,
    );
  }

  @override
  Future<void> logout() async {
    await _dio.post<void>('/api/method/logout');
  }

  @override
  Future<void> sendSignupOtp(String email) async {
    await _dio.post<void>(
      '/api/method/forgesavannah.api.auth.send_signup_otp',
      data: {'email': email},
    );
  }

  @override
  Future<void> verifySignupOtp(String email, String otp) async {
    await _dio.post<void>(
      '/api/method/forgesavannah.api.auth.verify_signup_otp',
      data: {'email': email, 'otp': otp},
    );
  }

  @override
  Future<void> sendPasswordResetOtp(String email) async {
    await _dio.post<void>(
      '/api/method/forgesavannah.api.auth.send_password_reset_otp',
      data: {'email': email},
    );
  }

  @override
  Future<void> verifyPasswordResetOtp(String email, String otp) async {
    await _dio.post<void>(
      '/api/method/forgesavannah.api.auth.verify_password_reset_otp',
      data: {'email': email, 'otp': otp},
    );
  }

  @override
  Future<void> resetPassword(String email, String newPassword) async {
    await _dio.post<void>(
      '/api/method/forgesavannah.api.auth.reset_password',
      data: {'email': email, 'new_password': newPassword},
    );
  }
}