import 'package:freezed_annotation/freezed_annotation.dart';

part 'courier_profile.freezed.dart';

enum UserRole { courier, supervisor, admin }

@freezed
abstract class VehicleInfo with _$VehicleInfo {
  const factory VehicleInfo({
    required String plateNumber,
    required String vehicleType, // ex: "Utilitaire Réfrigéré", "Scooter"
  }) = _VehicleInfo;
}

@freezed
abstract class CourierProfile with _$CourierProfile {
  const CourierProfile._();

  const factory CourierProfile({
    required String id,
    required String fullName,
    required String email,
    required String phone,
    required UserRole role,
    required bool isActive,
    @Default([]) List<String> habilitations,
    VehicleInfo? assignedVehicle,
    @Default(false) bool hasPinConfigured,
  }) = _CourierProfile;

  bool get isCourier => role == UserRole.courier;
  bool get canTransportSensitive => habilitations.contains('UN3373_SENSITIVE');
  bool get canHandleUrgent => habilitations.contains('URGENT_DISPATCH');
}
