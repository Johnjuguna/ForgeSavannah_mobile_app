/// lib/features/auth/domain/auth_entity.dart
class AuthEntity {
  const AuthEntity({
    required this.userId,
    required this.fullName,
    required this.sessionId,
    this.apiKey,
    this.apiSecret,
  });

  final String userId;
  final String fullName;
  final String sessionId;
  final String? apiKey;
  final String? apiSecret;
}
