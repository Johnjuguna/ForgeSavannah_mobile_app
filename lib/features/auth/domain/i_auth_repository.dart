/// lib/features/auth/domain/i_auth_repository.dart
import 'package:dartz/dartz.dart';

import '../../../core/error/failure.dart';
import 'auth_entity.dart';

abstract class IAuthRepository {
  Future<Either<Failure, AuthEntity>> login({
    required String username,
    required String password,
  });

  Future<Either<Failure, Unit>> logout();

  Future<Either<Failure, AuthEntity>> restoreSession();

  Future<Either<Failure, Unit>> sendSignupOtp(String email);

  Future<Either<Failure, Unit>> verifySignupOtp({
    required String email,
    required String otp,
  });

  Future<Either<Failure, Unit>> sendPasswordResetOtp(String email);

  Future<Either<Failure, Unit>> verifyPasswordResetOtp({
    required String email,
    required String otp,
  });

  Future<Either<Failure, Unit>> resetPassword({
    required String email,
    required String newPassword,
  });
}
