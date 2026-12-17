import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';

/// Initialise les boîtes Hive avec chiffrement AES-256 pour protéger les données de santé (Section 5.10)
class EncryptedStorageService {
  static const String _keyStorageName = 'medroute_hive_aes_key_v1';
  static const String authBoxName = 'auth_profile_box';
  static const String tourneeBoxName = 'tournee_cache_box';
  static const String syncQueueBoxName = 'offline_sync_queue_box';

  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  static Future<void> init() async {
    await Hive.initFlutter();
    final cipher = await _getEncryptionCipher();
    await Hive.openBox<String>(authBoxName, encryptionCipher: cipher);
    await Hive.openBox<String>(tourneeBoxName, encryptionCipher: cipher);
    await Hive.openBox<String>(syncQueueBoxName, encryptionCipher: cipher);
  }

  static Future<HiveAesCipher> _getEncryptionCipher() async {
    String? encodedKey = await _secureStorage.read(key: _keyStorageName);
    if (encodedKey == null) {
      final key = Hive.generateSecureKey();
      encodedKey = base64UrlEncode(key);
      await _secureStorage.write(key: _keyStorageName, value: encodedKey);
    }
    return HiveAesCipher(base64Url.decode(encodedKey));
  }
}
