import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync_task_model.freezed.dart';
part 'sync_task_model.g.dart';

enum SyncActionType { siteArrival, siteCompletion, incidentReport }

@freezed
abstract class SyncTaskModel with _$SyncTaskModel {
  const factory SyncTaskModel({
    required String taskId,
    required SyncActionType actionType,
    required String siteId,
    required Map<String, dynamic> payload,
    String? localPhotoPath,
    @Default({}) Map<String, String> localPhotoPaths,
    required DateTime createdAt,
    @Default(0) int retryCount,
  }) = _SyncTaskModel;

  factory SyncTaskModel.fromJson(Map<String, dynamic> json) =>
      _$SyncTaskModelFromJson(json);
}
