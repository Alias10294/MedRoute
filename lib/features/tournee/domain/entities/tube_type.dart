import 'package:freezed_annotation/freezed_annotation.dart';

part 'tube_type.freezed.dart';
part 'tube_type.g.dart';

@freezed
abstract class TubeType with _$TubeType {
  const factory TubeType({
    required String id,
    required String label,
    required String capColorHex,
    required String storageTemp,
    required int displayOrder,
  }) = _TubeType;

  factory TubeType.fromJson(Map<String, dynamic> json) =>
      _$TubeTypeFromJson(json);
}
