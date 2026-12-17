import 'dart:io';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:medroute/core/error/app_failure.dart';
import 'package:medroute/features/auth/data/datasources/auth_local_ds.dart';
import 'package:medroute/features/auth/data/datasources/auth_remote_ds.dart';
import 'package:medroute/features/auth/data/repositories/auth_repository_impl.dart';

void main() {
  late Directory tempDir;
  late Box<String> authBox;
  late AuthRepositoryImpl repository;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('medroute_auth_test_');
    Hive.init(tempDir.path);
    authBox = await Hive.openBox<String>('test_auth_box');
    FlutterSecureStorage.setMockInitialValues({});

    repository = AuthRepositoryImpl(
      remoteDs: DemoAuthRemoteDataSource(),
      localDs: AuthLocalDataSource(authBox: authBox),
    );
  });

  tearDown(() async {
    await authBox.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('Connexion réussie pour un coursier actif avec récupération des habilitations', () async {
    final result = await repository.signInWithCredentials(
      email: 'coursier@medroute.fr',
      password: 'MedRoute2026!',
    );

    expect(result.isSuccess, isTrue);
    result.when(
      success: (profile) {
        expect(profile.fullName, 'Lucas Moreau');
        expect(profile.canTransportSensitive, isTrue);
        expect(profile.assignedVehicle?.plateNumber, 'GN-412-MR');
      },
      failure: (_) => fail('Devrait réussir'),
    );
  });

  test('Refus d’accès si le compte coursier a été révoqué par l’administrateur', () async {
    final result = await repository.signInWithCredentials(
      email: 'suspendu@medroute.fr',
      password: 'MedRoute2026!',
    );

    expect(result.isFailure, isTrue);
    result.when(
      success: (_) => fail('Un compte suspendu ne doit pas se connecter'),
      failure: (err) => expect(err, isA<AccountRevokedFailure>()),
    );
  });

  test('Refus d’accès sur l’app mobile pour un rôle administrateur', () async {
    final result = await repository.signInWithCredentials(
      email: 'admin@medroute.fr',
      password: 'MedRoute2026!',
    );

    expect(result.isFailure, isTrue);
    result.when(
      success: (_) => fail('Un admin ne doit pas accéder à l’interface mobile coursier'),
      failure: (err) => expect(err, isA<UnauthorizedRoleFailure>()),
    );
  });

  test('Déverrouillage rapide par code PIN après connexion initiale', () async {
    await repository.signInWithCredentials(
      email: 'coursier@medroute.fr',
      password: 'MedRoute2026!',
    );

    final pinResult = await repository.signInWithPin(pin: '2580');
    expect(pinResult.isSuccess, isTrue);

    final wrongPin = await repository.signInWithPin(pin: '0000');
    expect(wrongPin.isFailure, isTrue);
  });
}
