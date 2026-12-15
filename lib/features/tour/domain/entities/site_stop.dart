import 'package:freezed_annotation/freezed_annotation.dart';

import 'sample_tube.dart';

part 'site_stop.freezed.dart';
part 'site_stop.g.dart';

enum SiteStatus { pending, arrived, completed, delayed }

@freezed
abstract class SiteStop with _$SiteStop {
  const factory SiteStop({
    required String id,
    required String establishmentName,
    required String address,
    required String accessInstructions, // ex: "Interphone 12B, code 4589"
    required DateTime scheduledTime,
    required DateTime cutOffTime,
    @Default(false) bool isUrgent,
    @Default(SiteStatus.pending) SiteStatus status,
    DateTime? arrivalTimestamp,
    DateTime? departureTimestamp,
    String? localPhotoPath,
    String? incidentNote,
    @Default([]) List<SampleTube> tubes,
  }) = _SiteStop;

  factory SiteStop.fromJson(Map<String, dynamic> json) =>
      _$SiteStopFromJson(json);
}
