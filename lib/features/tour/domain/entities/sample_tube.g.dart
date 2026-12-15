// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sample_tube.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SampleTube _$SampleTubeFromJson(Map<String, dynamic> json) => _SampleTube(
  id: json['id'] as String,
  name: json['name'] as String,
  colorHex: json['colorHex'] as String,
  temperature: json['temperature'] as String,
  displayOrder: (json['displayOrder'] as num).toInt(),
  collectedCount: (json['collectedCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$SampleTubeToJson(_SampleTube instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'colorHex': instance.colorHex,
      'temperature': instance.temperature,
      'displayOrder': instance.displayOrder,
      'collectedCount': instance.collectedCount,
    };
