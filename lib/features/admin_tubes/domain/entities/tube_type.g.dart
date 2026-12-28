// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tube_type.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TubeType _$TubeTypeFromJson(Map<String, dynamic> json) => _TubeType(
  id: json['id'] as String,
  label: json['label'] as String,
  capColorHex: json['capColorHex'] as String,
  storageTemp: json['storageTemp'] as String,
  displayOrder: (json['displayOrder'] as num).toInt(),
);

Map<String, dynamic> _$TubeTypeToJson(_TubeType instance) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
  'capColorHex': instance.capColorHex,
  'storageTemp': instance.storageTemp,
  'displayOrder': instance.displayOrder,
};
