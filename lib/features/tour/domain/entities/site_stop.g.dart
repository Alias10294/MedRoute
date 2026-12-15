// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'site_stop.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SiteStop _$SiteStopFromJson(Map<String, dynamic> json) => _SiteStop(
  id: json['id'] as String,
  establishmentName: json['establishmentName'] as String,
  address: json['address'] as String,
  accessInstructions: json['accessInstructions'] as String,
  scheduledTime: DateTime.parse(json['scheduledTime'] as String),
  cutOffTime: DateTime.parse(json['cutOffTime'] as String),
  isUrgent: json['isUrgent'] as bool? ?? false,
  status:
      $enumDecodeNullable(_$SiteStatusEnumMap, json['status']) ??
      SiteStatus.pending,
  arrivalTimestamp: json['arrivalTimestamp'] == null
      ? null
      : DateTime.parse(json['arrivalTimestamp'] as String),
  departureTimestamp: json['departureTimestamp'] == null
      ? null
      : DateTime.parse(json['departureTimestamp'] as String),
  localPhotoPath: json['localPhotoPath'] as String?,
  incidentNote: json['incidentNote'] as String?,
  tubes:
      (json['tubes'] as List<dynamic>?)
          ?.map((e) => SampleTube.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$SiteStopToJson(_SiteStop instance) => <String, dynamic>{
  'id': instance.id,
  'establishmentName': instance.establishmentName,
  'address': instance.address,
  'accessInstructions': instance.accessInstructions,
  'scheduledTime': instance.scheduledTime.toIso8601String(),
  'cutOffTime': instance.cutOffTime.toIso8601String(),
  'isUrgent': instance.isUrgent,
  'status': _$SiteStatusEnumMap[instance.status]!,
  'arrivalTimestamp': instance.arrivalTimestamp?.toIso8601String(),
  'departureTimestamp': instance.departureTimestamp?.toIso8601String(),
  'localPhotoPath': instance.localPhotoPath,
  'incidentNote': instance.incidentNote,
  'tubes': instance.tubes,
};

const _$SiteStatusEnumMap = {
  SiteStatus.pending: 'pending',
  SiteStatus.arrived: 'arrived',
  SiteStatus.completed: 'completed',
  SiteStatus.delayed: 'delayed',
};
