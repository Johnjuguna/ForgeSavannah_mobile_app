/// lib/core/security/token_manager.dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class TokenManager {
  TokenManager(this._storage);

  final FlutterSecureStorage _storage;

  static const _kAccessToken = 'fs_access_token';
  static const _kSessionId = 'fs_session_id';
  static const _kPinHash = 'fs_pin_hash';
  static const _kUserId = 'fs_user_id';
  static const _kFullName = 'fs_full_name';

  Future<void> saveSession({
    required String sid,
    required String userId,
    required String fullName,
    String? apiKey,
  }) async {
    await _storage.write(key: _kSessionId, value: sid);
    await _storage.write(key: _kUserId, value: userId);
    await _storage.write(key: _kFullName, value: fullName);
    if (apiKey != null) {
      await _storage.write(key: _kAccessToken, value: apiKey);
    }
  }

  Future<String?> get sessionId => _storage.read(key: _kSessionId);
  Future<String?> get userId => _storage.read(key: _kUserId);
  Future<String?> get fullName => _storage.read(key: _kFullName);
  Future<String?> get accessToken => _storage.read(key: _kAccessToken);

  Future<bool> get hasSession async =>
      (await sessionId)?.isNotEmpty ?? false;

  Future<void> savePinHash(String hash) =>
      _storage.write(key: _kPinHash, value: hash);

  Future<String?> get pinHash => _storage.read(key: _kPinHash);

  Future<void> clearAll() => _storage.deleteAll();
}
