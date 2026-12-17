import 'package:flutter_test/flutter_test.dart';
import 'package:medroute/features/auth/data/models/courier_model.dart';

void main() {
  test('accepts profiles without a phone number', () {
    final model = CourierModel.fromJson({
      'id': 'courier-1',
      'full_name': 'Test Courier',
      'email': 'courier@example.test',
      'phone': null,
      'role': 'courier',
      'is_active': true,
    });

    expect(model.phone, isEmpty);
  });

  test('does not treat unknown roles as couriers', () {
    const model = CourierModel(
      id: 'user-1',
      fullName: 'Test User',
      email: 'user@example.test',
      phone: '',
      role: 'unknown',
      isActive: true,
    );

    expect(
      () => model.toEntity(hasPinConfigured: false),
      throwsFormatException,
    );
  });
}
