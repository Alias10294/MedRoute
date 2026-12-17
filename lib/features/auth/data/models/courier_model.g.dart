// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'courier_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CourierModel _$CourierModelFromJson(Map<String, dynamic> json) => CourierModel(
  id: json['id'] as String,
  fullName: json['full_name'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String? ?? '',
  role: json['role'] as String,
  isActive: json['is_active'] as bool,
  habilitations:
      (json['habilitations'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  vehiclePlate: json['vehicle_plate'] as String?,
  vehicleType: json['vehicle_type'] as String?,
);

Map<String, dynamic> _$CourierModelToJson(CourierModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'email': instance.email,
      'phone': instance.phone,
      'role': instance.role,
      'is_active': instance.isActive,
      'habilitations': instance.habilitations,
      'vehicle_plate': instance.vehiclePlate,
      'vehicle_type': instance.vehicleType,
    };
