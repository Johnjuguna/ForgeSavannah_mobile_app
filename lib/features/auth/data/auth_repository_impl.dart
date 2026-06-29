/// lib/features/auth/data/auth_repository_impl.dart
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failure.dart';
import '../../../core/security/token_manager.dart';
import '../domain/auth_entity.dart';
import '../domain/i_auth_repository.dart';
import 'auth_remote_datasource.dart';

@LazySingleton(as: IAuthRepository)
class AuthRepositoryImpl implements IAuthRepository {
  AuthRepositoryImpl(this._remote, this._tokenManager);

  final AuthRemoteDatasource _remote;
  final TokenManager _tokenManager;

  @override
  Future<Either<Failure, AuthEntity>> login({
    required String username,
    required String password,
  }) async {
    try {
      final dto = await _remote.login(username, password);

      await _tokenManager.saveSession(
        sid: dto.sessionId,
        userId: dto.userId,
        fullName: dto.fullName,
        apiKey: dto.apiKey,
      );

      return Right(
        AuthEntity(
          userId: dto.userId,
          fullName: dto.fullName,
          sessionId: dto.sessionId,
          apiKey: dto.apiKey,
          apiSecret: dto.apiSecret,
        ),
      );
    } on DioException catch (e) {
      return Left(_mapDioError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    try {
      await _remote.logout();
    } on DioException {
      // ignore network failure on logout, still clear locally
    } finally {
      await _tokenManager.clearAll();
    }
    return const Right(unit);
  }

  @override
  Future<Either<Failure, AuthEntity>> restoreSession() async {
    final hasSession = await _tokenManager.hasSession;
    if (!hasSession) {
      return const Left(SessionNotFoundFailure());
    }

    final sid = await _tokenManager.sessionId;
    final userId = await _tokenManager.userId;
    final fullName = await _tokenManager.fullName;

    if (sid == null || userId == null) {
      return const Left(SessionNotFoundFailure());
    }

    return Right(
      AuthEntity(
        userId: userId,
        fullName: fullName ?? userId,
        sessionId: sid,
      ),
    );
  }

  @override
  Future<Either<Failure, Unit>> sendSignupOtp(String email) async {
    try {
      await _remote.sendSignupOtp(email);
      return const Right(unit);
    } on DioException catch (e) {
      return Left(_mapDioError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> verifySignupOtp({
    required String email,
    required String otp,
  }) async {
    try {
      await _remote.verifySignupOtp(email, otp);
      return const Right(unit);
    } on DioException catch (e) {
      return Left(_mapOtpError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> sendPasswordResetOtp(String email) async {
    try {
      await _remote.sendPasswordResetOtp(email);
      return const Right(unit);
    } on DioException catch (e) {
      return Left(_mapDioError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> verifyPasswordResetOtp({
    required String email,
    required String otp,
  }) async {
    try {
      await _remote.verifyPasswordResetOtp(email, otp);
      return const Right(unit);
    } on DioException catch (e) {
      return Left(_mapOtpError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    try {
      await _remote.resetPassword(email, newPassword);
      return const Right(unit);
    } on DioException catch (e) {
      return Left(_mapDioError(e));
    }
  }

  Failure _mapDioError(DioException e) {
    if (e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout) {
      return const NetworkFailure();
    }
    if (e.error == 'invalid_credentials' || e.response?.statusCode == 401) {
      return const InvalidCredentialsFailure();
    }
    final serverMessage = e.response?.data is Map
        ? (e.response?.data as Map)['message']?.toString()
        : null;
    if (serverMessage?.toLowerCase().contains('disabled') ?? false) {
      return const AccountDisabledFailure();
    }
    return ServerFailure(serverMessage ?? 'server_error');
  }

  Failure _mapOtpError(DioException e) {
    final serverMessage = e.response?.data is Map
        ? (e.response?.data as Map)['message']?.toString().toLowerCase()
        : null;
    if (serverMessage?.contains('expired') ?? false) {
      return const OtpExpiredFailure();
    }
    if (serverMessage?.contains('invalid') ?? false) {
      return const OtpInvalidFailure();
    }
    return _mapDioError(e);
  }
}
