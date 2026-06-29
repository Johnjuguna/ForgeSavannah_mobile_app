/// lib/core/error/failure.dart
import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  const Failure(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}

class InvalidCredentialsFailure extends Failure {
  const InvalidCredentialsFailure() : super('invalid_credentials');
}

class AccountDisabledFailure extends Failure {
  const AccountDisabledFailure() : super('account_disabled');
}

class NetworkFailure extends Failure {
  const NetworkFailure() : super('network_error');
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'server_error']);
}

class SessionNotFoundFailure extends Failure {
  const SessionNotFoundFailure() : super('session_not_found');
}

class OtpExpiredFailure extends Failure {
  const OtpExpiredFailure() : super('otp_expired');
}

class OtpInvalidFailure extends Failure {
  const OtpInvalidFailure() : super('otp_invalid');
}
