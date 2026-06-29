import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../constants/storage_keys.dart';

class HiveInitializer {
  HiveInitializer._();

  static const _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
  );

  static Future<void> init() async {
    await Hive.initFlutter();

    final encryptionCipher = HiveAesCipher(
      await _resolveEncryptionKey(),
    );

    await Future.wait([
      Hive.openBox<Map>(StorageKeys.patientsBox,   encryptionCipher: encryptionCipher),
      Hive.openBox<Map>(StorageKeys.visitsBox,     encryptionCipher: encryptionCipher),
      Hive.openBox<Map>(StorageKeys.clinicalBox,   encryptionCipher: encryptionCipher),
      Hive.openBox<Map>(StorageKeys.mutationQueue, encryptionCipher: encryptionCipher),
    ]);

    await Future.wait([
      Hive.openBox<Map>(StorageKeys.syncMetaBox),
      Hive.openBox<dynamic>(StorageKeys.configBox),
    ]);
  }

  static Future<List<int>> _resolveEncryptionKey() async {
    var keyString = await _secureStorage.read(key: StorageKeys.hiveAesKey);
    if (keyString == null) {
      final key = Hive.generateSecureKey();
      keyString = base64UrlEncode(key);
      await _secureStorage.write(key: StorageKeys.hiveAesKey, value: keyString);
    }
    return base64Url.decode(keyString);
  }
}
