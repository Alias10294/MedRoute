// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_task_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncTaskModel {

 String get taskId; SyncActionType get actionType; String get siteId; Map<String, dynamic> get payload; String? get localPhotoPath; Map<String, String> get localPhotoPaths; DateTime get createdAt; int get retryCount;
/// Create a copy of SyncTaskModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncTaskModelCopyWith<SyncTaskModel> get copyWith => _$SyncTaskModelCopyWithImpl<SyncTaskModel>(this as SyncTaskModel, _$identity);

  /// Serializes this SyncTaskModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncTaskModel&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.actionType, actionType) || other.actionType == actionType)&&(identical(other.siteId, siteId) || other.siteId == siteId)&&const DeepCollectionEquality().equals(other.payload, payload)&&(identical(other.localPhotoPath, localPhotoPath) || other.localPhotoPath == localPhotoPath)&&const DeepCollectionEquality().equals(other.localPhotoPaths, localPhotoPaths)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.retryCount, retryCount) || other.retryCount == retryCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,taskId,actionType,siteId,const DeepCollectionEquality().hash(payload),localPhotoPath,const DeepCollectionEquality().hash(localPhotoPaths),createdAt,retryCount);

@override
String toString() {
  return 'SyncTaskModel(taskId: $taskId, actionType: $actionType, siteId: $siteId, payload: $payload, localPhotoPath: $localPhotoPath, localPhotoPaths: $localPhotoPaths, createdAt: $createdAt, retryCount: $retryCount)';
}


}

/// @nodoc
abstract mixin class $SyncTaskModelCopyWith<$Res>  {
  factory $SyncTaskModelCopyWith(SyncTaskModel value, $Res Function(SyncTaskModel) _then) = _$SyncTaskModelCopyWithImpl;
@useResult
$Res call({
 String taskId, SyncActionType actionType, String siteId, Map<String, dynamic> payload, String? localPhotoPath, Map<String, String> localPhotoPaths, DateTime createdAt, int retryCount
});




}
/// @nodoc
class _$SyncTaskModelCopyWithImpl<$Res>
    implements $SyncTaskModelCopyWith<$Res> {
  _$SyncTaskModelCopyWithImpl(this._self, this._then);

  final SyncTaskModel _self;
  final $Res Function(SyncTaskModel) _then;

/// Create a copy of SyncTaskModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? taskId = null,Object? actionType = null,Object? siteId = null,Object? payload = null,Object? localPhotoPath = freezed,Object? localPhotoPaths = null,Object? createdAt = null,Object? retryCount = null,}) {
  return _then(_self.copyWith(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,actionType: null == actionType ? _self.actionType : actionType // ignore: cast_nullable_to_non_nullable
as SyncActionType,siteId: null == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,localPhotoPath: freezed == localPhotoPath ? _self.localPhotoPath : localPhotoPath // ignore: cast_nullable_to_non_nullable
as String?,localPhotoPaths: null == localPhotoPaths ? _self.localPhotoPaths : localPhotoPaths // ignore: cast_nullable_to_non_nullable
as Map<String, String>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,retryCount: null == retryCount ? _self.retryCount : retryCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncTaskModel].
extension SyncTaskModelPatterns on SyncTaskModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncTaskModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncTaskModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncTaskModel value)  $default,){
final _that = this;
switch (_that) {
case _SyncTaskModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncTaskModel value)?  $default,){
final _that = this;
switch (_that) {
case _SyncTaskModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String taskId,  SyncActionType actionType,  String siteId,  Map<String, dynamic> payload,  String? localPhotoPath,  Map<String, String> localPhotoPaths,  DateTime createdAt,  int retryCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncTaskModel() when $default != null:
return $default(_that.taskId,_that.actionType,_that.siteId,_that.payload,_that.localPhotoPath,_that.localPhotoPaths,_that.createdAt,_that.retryCount);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String taskId,  SyncActionType actionType,  String siteId,  Map<String, dynamic> payload,  String? localPhotoPath,  Map<String, String> localPhotoPaths,  DateTime createdAt,  int retryCount)  $default,) {final _that = this;
switch (_that) {
case _SyncTaskModel():
return $default(_that.taskId,_that.actionType,_that.siteId,_that.payload,_that.localPhotoPath,_that.localPhotoPaths,_that.createdAt,_that.retryCount);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String taskId,  SyncActionType actionType,  String siteId,  Map<String, dynamic> payload,  String? localPhotoPath,  Map<String, String> localPhotoPaths,  DateTime createdAt,  int retryCount)?  $default,) {final _that = this;
switch (_that) {
case _SyncTaskModel() when $default != null:
return $default(_that.taskId,_that.actionType,_that.siteId,_that.payload,_that.localPhotoPath,_that.localPhotoPaths,_that.createdAt,_that.retryCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncTaskModel implements SyncTaskModel {
  const _SyncTaskModel({required this.taskId, required this.actionType, required this.siteId, required final  Map<String, dynamic> payload, this.localPhotoPath, final  Map<String, String> localPhotoPaths = const {}, required this.createdAt, this.retryCount = 0}): _payload = payload,_localPhotoPaths = localPhotoPaths;
  factory _SyncTaskModel.fromJson(Map<String, dynamic> json) => _$SyncTaskModelFromJson(json);

@override final  String taskId;
@override final  SyncActionType actionType;
@override final  String siteId;
 final  Map<String, dynamic> _payload;
@override Map<String, dynamic> get payload {
  if (_payload is EqualUnmodifiableMapView) return _payload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_payload);
}

@override final  String? localPhotoPath;
 final  Map<String, String> _localPhotoPaths;
@override@JsonKey() Map<String, String> get localPhotoPaths {
  if (_localPhotoPaths is EqualUnmodifiableMapView) return _localPhotoPaths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_localPhotoPaths);
}

@override final  DateTime createdAt;
@override@JsonKey() final  int retryCount;

/// Create a copy of SyncTaskModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncTaskModelCopyWith<_SyncTaskModel> get copyWith => __$SyncTaskModelCopyWithImpl<_SyncTaskModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncTaskModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncTaskModel&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.actionType, actionType) || other.actionType == actionType)&&(identical(other.siteId, siteId) || other.siteId == siteId)&&const DeepCollectionEquality().equals(other._payload, _payload)&&(identical(other.localPhotoPath, localPhotoPath) || other.localPhotoPath == localPhotoPath)&&const DeepCollectionEquality().equals(other._localPhotoPaths, _localPhotoPaths)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.retryCount, retryCount) || other.retryCount == retryCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,taskId,actionType,siteId,const DeepCollectionEquality().hash(_payload),localPhotoPath,const DeepCollectionEquality().hash(_localPhotoPaths),createdAt,retryCount);

@override
String toString() {
  return 'SyncTaskModel(taskId: $taskId, actionType: $actionType, siteId: $siteId, payload: $payload, localPhotoPath: $localPhotoPath, localPhotoPaths: $localPhotoPaths, createdAt: $createdAt, retryCount: $retryCount)';
}


}

/// @nodoc
abstract mixin class _$SyncTaskModelCopyWith<$Res> implements $SyncTaskModelCopyWith<$Res> {
  factory _$SyncTaskModelCopyWith(_SyncTaskModel value, $Res Function(_SyncTaskModel) _then) = __$SyncTaskModelCopyWithImpl;
@override @useResult
$Res call({
 String taskId, SyncActionType actionType, String siteId, Map<String, dynamic> payload, String? localPhotoPath, Map<String, String> localPhotoPaths, DateTime createdAt, int retryCount
});




}
/// @nodoc
class __$SyncTaskModelCopyWithImpl<$Res>
    implements _$SyncTaskModelCopyWith<$Res> {
  __$SyncTaskModelCopyWithImpl(this._self, this._then);

  final _SyncTaskModel _self;
  final $Res Function(_SyncTaskModel) _then;

/// Create a copy of SyncTaskModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? taskId = null,Object? actionType = null,Object? siteId = null,Object? payload = null,Object? localPhotoPath = freezed,Object? localPhotoPaths = null,Object? createdAt = null,Object? retryCount = null,}) {
  return _then(_SyncTaskModel(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,actionType: null == actionType ? _self.actionType : actionType // ignore: cast_nullable_to_non_nullable
as SyncActionType,siteId: null == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String,payload: null == payload ? _self._payload : payload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,localPhotoPath: freezed == localPhotoPath ? _self.localPhotoPath : localPhotoPath // ignore: cast_nullable_to_non_nullable
as String?,localPhotoPaths: null == localPhotoPaths ? _self._localPhotoPaths : localPhotoPaths // ignore: cast_nullable_to_non_nullable
as Map<String, String>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,retryCount: null == retryCount ? _self.retryCount : retryCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
