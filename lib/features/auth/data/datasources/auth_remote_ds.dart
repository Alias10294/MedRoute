import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/error/app_failure.dart';
import '../models/courier_model.dart';

abstract interface class AuthRemoteDataSource {
  Future<CourierModel> signInWithEmailAndPassword(String email, String password);
  Future<CourierModel?> fetchProfileById(String userId);
  Stream<bool> watchAccountActiveStatus(String userId);
  Future<void> signOut();
}

/// Implémentation Supabase (Auth + table profiles + Realtime)
class SupabaseAuthRemoteDataSource implements AuthRemoteDataSource {
  final SupabaseClient _client;
  SupabaseAuthRemoteDataSource(this._client);

  @override
  Future<CourierModel> signInWithEmailAndPassword(String email, String password) async {
    final response = await _client.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );
    final user = response.user;
    if (user == null) {
      throw const AuthFailure();
    }
    final profile = await fetchProfileById(user.id);
    if (profile == null) {
      throw const AuthFailure('Profil coursier introuvable dans le référentiel.');
    }
    return profile;
  }

  @override
  Future<CourierModel?> fetchProfileById(String userId) async {
    final data = await _client
        .from('profiles')
        .select('id, full_name, email, phone, role, is_active, habilitations, vehicle_plate, vehicle_type')
        .eq('id', userId)
        .maybeSingle();

    if (data == null) return null;
    return CourierModel.fromJson(data);
  }

  @override
  Stream<bool> watchAccountActiveStatus(String userId) {
    return _client
        .from('profiles')
        .stream(primaryKey: ['id'])
        .eq('id', userId)
        .map((rows) {
          if (rows.isEmpty) return false;
          return rows.first['is_active'] as bool? ?? false;
        });
  }

  @override
  Future<void> signOut() async {
    await _client.auth.signOut();
  }
}

/// Implémentation autonome de démonstration (permet de tester immédiatement le ZIP sans serveur)
class DemoAuthRemoteDataSource implements AuthRemoteDataSource {
  static final Map<String, CourierModel> _demoUsers = {
    'coursier@medroute.fr': const CourierModel(
      id: 'courier-001',
      fullName: 'Lucas Moreau',
      email: 'coursier@medroute.fr',
      phone: '06 42 18 90 12',
      role: 'courier',
      isActive: true,
      habilitations: ['UN3373_SENSITIVE', 'URGENT_DISPATCH', 'COLD_CHAIN'],
      vehiclePlate: 'GN-412-MR',
      vehicleType: 'Utilitaire Réfrigéré',
    ),
    'suspendu@medroute.fr': const CourierModel(
      id: 'courier-002',
      fullName: 'Karim Benali (Suspendu)',
      email: 'suspendu@medroute.fr',
      phone: '06 11 22 33 44',
      role: 'courier',
      isActive: false,
      habilitations: ['STANDARD'],
      vehiclePlate: 'FP-889-TX',
      vehicleType: 'Scooter 125cc',
    ),
    'admin@medroute.fr': const CourierModel(
      id: 'admin-001',
      fullName: 'Dr. Claire Dupont',
      email: 'admin@medroute.fr',
      phone: '03 27 51 10 00',
      role: 'admin',
      isActive: true,
    ),
  };

  @override
  Future<CourierModel> signInWithEmailAndPassword(String email, String password) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    final normalized = email.trim().toLowerCase();
    final user = _demoUsers[normalized];
    if (user == null || password != 'MedRoute2026!') {
      throw const AuthFailure();
    }
    return user;
  }

  @override
  Future<CourierModel?> fetchProfileById(String userId) async {
    for (final user in _demoUsers.values) {
      if (user.id == userId) return user;
    }
    return null;
  }

  @override
  Stream<bool> watchAccountActiveStatus(String userId) {
    return Stream.value(userId != 'courier-002');
  }

  @override
  Future<void> signOut() async {}
}

AuthRemoteDataSource createAuthRemoteDataSource(SupabaseClient? client) {
  if (AppConfig.isDemoMode || client == null) {
    return DemoAuthRemoteDataSource();
  }
  return SupabaseAuthRemoteDataSource(client);
}
