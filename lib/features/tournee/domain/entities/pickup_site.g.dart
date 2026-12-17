// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pickup_site.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PickupSite _$PickupSiteFromJson(Map<String, dynamic> json) => _PickupSite(
  id: json['id'] as String,
  tourneeId: json['tournee_id'] as String,
  siteCode: json['site_code'] as String,
  name: json['name'] as String,
  address: json['address'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  accessInstructions: json['access_instructions'] as String? ?? '',
  scheduledTime: DateTime.parse(json['scheduled_time'] as String),
  cutOffTime: DateTime.parse(json['cut_off_time'] as String),
  isUrgent: json['is_urgent'] as bool? ?? false,
  urgentReason: json['urgent_reason'] as String?,
  contactPhone: json['contact_phone'] as String?,
  isPhotoRequired: json['is_photo_required'] as bool? ?? false,
  status:
      $enumDecodeNullable(_$SiteStatusEnumMap, json['status']) ??
      SiteStatus.pending,
  arrivalTimestamp: json['arrival_timestamp'] == null
      ? null
      : DateTime.parse(json['arrival_timestamp'] as String),
  arrivalLatitude: (json['arrival_lat'] as num?)?.toDouble(),
  arrivalLongitude: (json['arrival_lng'] as num?)?.toDouble(),
  departureTimestamp: json['departure_timestamp'] == null
      ? null
      : DateTime.parse(json['departure_timestamp'] as String),
  collectedTubes:
      (json['collected_tubes'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const {},
  localPhotoPath: json['localPhotoPath'] as String?,
  remotePhotoUrl: json['remote_photo_url'] as String?,
  incidentReport: json['incident_report'] as String?,
);

Map<String, dynamic> _$PickupSiteToJson(_PickupSite instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tournee_id': instance.tourneeId,
      'site_code': instance.siteCode,
      'name': instance.name,
      'address': instance.address,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'access_instructions': instance.accessInstructions,
      'scheduled_time': instance.scheduledTime.toIso8601String(),
      'cut_off_time': instance.cutOffTime.toIso8601String(),
      'is_urgent': instance.isUrgent,
      'urgent_reason': instance.urgentReason,
      'contact_phone': instance.contactPhone,
      'is_photo_required': instance.isPhotoRequired,
      'status': _$SiteStatusEnumMap[instance.status]!,
      'arrival_timestamp': instance.arrivalTimestamp?.toIso8601String(),
      'arrival_lat': instance.arrivalLatitude,
      'arrival_lng': instance.arrivalLongitude,
      'departure_timestamp': instance.departureTimestamp?.toIso8601String(),
      'collected_tubes': instance.collectedTubes,
      'localPhotoPath': instance.localPhotoPath,
      'remote_photo_url': instance.remotePhotoUrl,
      'incident_report': instance.incidentReport,
    };

const _$SiteStatusEnumMap = {
  SiteStatus.locked: 'locked',
  SiteStatus.pending: 'pending',
  SiteStatus.inProgress: 'inProgress',
  SiteStatus.completed: 'completed',
  SiteStatus.delayed: 'delayed',
};
