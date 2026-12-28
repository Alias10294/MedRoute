import 'package:freezed_annotation/freezed_annotation.dart';

part 'pickup_site.freezed.dart';
part 'pickup_site.g.dart';

enum SiteStatus { locked, pending, inProgress, completed, delayed }

const int maxProofPhotosPerSite = 6;

@freezed
abstract class PickupSite with _$PickupSite {
  const factory PickupSite({
    required String id,
    @JsonKey(name: 'tournee_id') required String tourneeId,
    @JsonKey(name: 'site_code') required String siteCode,
    required String name,
    required String address,
    required double latitude,
    required double longitude,
    @Default('')
    @JsonKey(name: 'access_instructions')
    String accessInstructions,
    @JsonKey(name: 'scheduled_time') required DateTime scheduledTime,
    @JsonKey(name: 'cut_off_time') required DateTime cutOffTime,
    @JsonKey(name: 'is_urgent') @Default(false) bool isUrgent,
    @JsonKey(name: 'urgent_reason') String? urgentReason,
    @JsonKey(name: 'contact_phone') String? contactPhone,
    @JsonKey(name: 'is_photo_required') @Default(false) bool isPhotoRequired,
    @Default(SiteStatus.pending) SiteStatus status,
    @JsonKey(name: 'arrival_timestamp') DateTime? arrivalTimestamp,
    @JsonKey(name: 'arrival_lat') double? arrivalLatitude,
    @JsonKey(name: 'arrival_lng') double? arrivalLongitude,
    @JsonKey(name: 'departure_timestamp') DateTime? departureTimestamp,
    @JsonKey(name: 'collected_tubes')
    @Default({})
    Map<String, int> collectedTubes,
    String? localPhotoPath,
    @JsonKey(name: 'remote_photo_url') String? remotePhotoUrl,
    @JsonKey(name: 'incident_report') String? incidentReport,
  }) = _PickupSite;

  factory PickupSite.fromJson(Map<String, dynamic> json) =>
      _$PickupSiteFromJson(json);
}
