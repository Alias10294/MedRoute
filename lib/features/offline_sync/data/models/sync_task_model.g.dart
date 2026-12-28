// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_task_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SyncTaskModel _$SyncTaskModelFromJson(Map<String, dynamic> json) =>
    _SyncTaskModel(
      taskId: json['taskId'] as String,
      actionType: $enumDecode(_$SyncActionTypeEnumMap, json['actionType']),
      siteId: json['siteId'] as String,
      payload: json['payload'] as Map<String, dynamic>,
      localPhotoPath: json['localPhotoPath'] as String?,
      localPhotoPaths:
          (json['localPhotoPaths'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const {},
      createdAt: DateTime.parse(json['createdAt'] as String),
      retryCount: (json['retryCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$SyncTaskModelToJson(_SyncTaskModel instance) =>
    <String, dynamic>{
      'taskId': instance.taskId,
      'actionType': _$SyncActionTypeEnumMap[instance.actionType]!,
      'siteId': instance.siteId,
      'payload': instance.payload,
      'localPhotoPath': instance.localPhotoPath,
      'localPhotoPaths': instance.localPhotoPaths,
      'createdAt': instance.createdAt.toIso8601String(),
      'retryCount': instance.retryCount,
    };

const _$SyncActionTypeEnumMap = {
  SyncActionType.siteArrival: 'siteArrival',
  SyncActionType.siteCompletion: 'siteCompletion',
  SyncActionType.incidentReport: 'incidentReport',
};
