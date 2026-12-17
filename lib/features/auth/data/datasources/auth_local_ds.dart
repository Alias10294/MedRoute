import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/courier_model.dart';

/// Gère le stockage sécurisé du code PIN (hash SHA-256) et du profil coursier chiffré (Section 5.10)
class AuthLocalDataSource {
  static const String _pinHashKey = 'medroute_courier_pin_hash_v1';
  static const String _cachedProfileKey = 'cached_courier_profile';

  final FlutterSecureStorage _secureStorage;
  final Box<String> _authBox;

  AuthLocalDataSource({
    FlutterSecureStorage? secureStorage,
    required Box<String> authBox,
  })  : _secureStorage = secureStorage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(encryptedSharedPreferences: true),
            ),
        _authBox = authBox;

  String _hashPin(String pin, String courierId) {
    final bytes = utf8.encode('medroute_salt_${courierId}_$pin');
    return sha256.convert(bytes).toString();
  }

  Future<void> saveCachedProfile(CourierModel model) async {
    await _authBox.put(_cachedProfileKey, jsonEncode(model.toJson()));
  }

  CourierModel? getCachedProfile() {
    final raw = _authBox.get(_cachedProfileKey);
    if (raw == null) return null;
    try {
      return CourierModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> savePin({required String pin, required String courierId}) async {
    final hash = _hashPin(pin, courierId);
    await _secureStorage.write(key: _pinHashKey, value: hash);
  }

  Future<bool> hasPinConfigured() async {
    final storedHash = await _secureStorage.read(key: _pinHashKey);
    return storedHash != null && storedHash.isNotEmpty;
  }

  Future<bool> verifyPin({required String pin, required String courierId}) async {
    final storedHash = await _secureStorage.read(key: _pinHashKey);
    if (storedHash == null) return false;
    return storedHash == _hashPin(pin, courierId);
  }

  Future<void> clearSession() async {
    await _authBox.delete(_cachedProfileKey);
    await _secureStorage.delete(key: _pinHashKey);
  }
}
