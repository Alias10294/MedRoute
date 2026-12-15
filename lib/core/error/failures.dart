import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

@freezed
sealed class Failure with _$Failure {
  const factory Failure.network([String? message]) = NetworkFailure;
  const factory Failure.localStorage([String? message]) = LocalStorageFailure;
  const factory Failure.camera([String? message]) = CameraFailure;
  const factory Failure.unauthorized([String? message]) = UnauthorizedFailure;
  const factory Failure.validation(String message) = ValidationFailure;
}