import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/courier_profile.dart';

part 'courier_model.g.dart';

@JsonSerializable()
class CourierModel {
  final String id;
  @JsonKey(name: 'full_name')
  final String fullName;
  final String email;
  @JsonKey(defaultValue: '')
  final String phone;
  final String role;
  @JsonKey(name: 'is_active')
  final bool isActive;
  final List<String> habilitations;
  @JsonKey(name: 'vehicle_plate')
  final String? vehiclePlate;
  @JsonKey(name: 'vehicle_type')
  final String? vehicleType;

  const CourierModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.role,
    required this.isActive,
    this.habilitations = const [],
    this.vehiclePlate,
    this.vehicleType,
  });

  factory CourierModel.fromJson(Map<String, dynamic> json) =>
      _$CourierModelFromJson(json);

  Map<String, dynamic> toJson() => _$CourierModelToJson(this);

  factory CourierModel.fromEntity(CourierProfile profile) {
    return CourierModel(
      id: profile.id,
      fullName: profile.fullName,
      email: profile.email,
      phone: profile.phone,
      role: profile.role.name,
      isActive: profile.isActive,
      habilitations: profile.habilitations,
      vehiclePlate: profile.assignedVehicle?.plateNumber,
      vehicleType: profile.assignedVehicle?.vehicleType,
    );
  }

  CourierProfile toEntity({required bool hasPinConfigured}) {
    final parsedRole = switch (role.toLowerCase()) {
      'courier' => UserRole.courier,
      'supervisor' => UserRole.supervisor,
      'admin' => UserRole.admin,
      _ => throw FormatException('Unknown account role: $role'),
    };

    return CourierProfile(
      id: id,
      fullName: fullName,
      email: email,
      phone: phone,
      role: parsedRole,
      isActive: isActive,
      habilitations: habilitations,
      assignedVehicle: (vehiclePlate != null && vehicleType != null)
          ? VehicleInfo(plateNumber: vehiclePlate!, vehicleType: vehicleType!)
          : null,
      hasPinConfigured: hasPinConfigured,
    );
  }
}
