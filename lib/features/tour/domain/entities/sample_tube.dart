import 'package:freezed_annotation/freezed_annotation.dart';

part 'sample_tube.freezed.dart';
part 'sample_tube.g.dart';

@freezed
abstract class SampleTube with _$SampleTube {
  const factory SampleTube({
    required String id,
    required String name, // ex: "Tube EDTA (Violet)"
    required String colorHex, // ex: "#7E57C2" pour repérage visuel rapide
    required String temperature, // ex: "Ambiance", "Réfrigéré"
    required int displayOrder,
    @Default(0) int collectedCount,
  }) = _SampleTube;

  factory SampleTube.fromJson(Map<String, dynamic> json) =>
      _$SampleTubeFromJson(json);
}
