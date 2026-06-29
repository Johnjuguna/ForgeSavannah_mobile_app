/// lib/features/auth/presentation/bloc/auth_state.dart
part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthAuthenticated extends AuthState {
  const AuthAuthenticated(this.user);
  final AuthEntity user;

  @override
  List<Object?> get props => [user];
}

class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

class AuthPinRequired extends AuthState {
  const AuthPinRequired();
}

class AuthBiometricRequired extends AuthState {
  const AuthBiometricRequired();
}

class AuthError extends AuthState {
  const AuthError(this.failure);
  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
