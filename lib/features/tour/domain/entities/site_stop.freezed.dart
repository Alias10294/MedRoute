// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'site_stop.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SiteStop {

 String get id; String get establishmentName; String get address; String get accessInstructions; DateTime get scheduledTime; DateTime get cutOffTime; bool get isUrgent; SiteStatus get status; DateTime? get arrivalTimestamp; DateTime? get departureTimestamp; String? get localPhotoPath; String? get incidentNote; List<SampleTube> get tubes;
/// Create a copy of SiteStop
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SiteStopCopyWith<SiteStop> get copyWith => _$SiteStopCopyWithImpl<SiteStop>(this as SiteStop, _$identity);

  /// Serializes this SiteStop to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SiteStop;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SiteStop&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.establishmentName, _this.establishmentName) || other.establishmentName == _this.establishmentName)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.accessInstructions, _this.accessInstructions) || other.accessInstructions == _this.accessInstructions)&&(identical(other.scheduledTime, _this.scheduledTime) || other.scheduledTime == _this.scheduledTime)&&(identical(other.cutOffTime, _this.cutOffTime) || other.cutOffTime == _this.cutOffTime)&&(identical(other.isUrgent, _this.isUrgent) || other.isUrgent == _this.isUrgent)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.arrivalTimestamp, _this.arrivalTimestamp) || other.arrivalTimestamp == _this.arrivalTimestamp)&&(identical(other.departureTimestamp, _this.departureTimestamp) || other.departureTimestamp == _this.departureTimestamp)&&(identical(other.localPhotoPath, _this.localPhotoPath) || other.localPhotoPath == _this.localPhotoPath)&&(identical(other.incidentNote, _this.incidentNote) || other.incidentNote == _this.incidentNote)&&const DeepCollectionEquality().equals(other.tubes, _this.tubes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SiteStop;
  return Object.hash(runtimeType,_this.id,_this.establishmentName,_this.address,_this.accessInstructions,_this.scheduledTime,_this.cutOffTime,_this.isUrgent,_this.status,_this.arrivalTimestamp,_this.departureTimestamp,_this.localPhotoPath,_this.incidentNote,const DeepCollectionEquality().hash(_this.tubes));
}

@override
String toString() {
  final _this = this as SiteStop;
  return 'SiteStop(id: ${_this.id}, establishmentName: ${_this.establishmentName}, address: ${_this.address}, accessInstructions: ${_this.accessInstructions}, scheduledTime: ${_this.scheduledTime}, cutOffTime: ${_this.cutOffTime}, isUrgent: ${_this.isUrgent}, status: ${_this.status}, arrivalTimestamp: ${_this.arrivalTimestamp}, departureTimestamp: ${_this.departureTimestamp}, localPhotoPath: ${_this.localPhotoPath}, incidentNote: ${_this.incidentNote}, tubes: ${_this.tubes})';
}


}

/// @nodoc
abstract mixin class $SiteStopCopyWith<$Res>  {
  factory $SiteStopCopyWith(SiteStop value, $Res Function(SiteStop) _then) = _$SiteStopCopyWithImpl;
@useResult
$Res call({
 String id, String establishmentName, String address, String accessInstructions, DateTime scheduledTime, DateTime cutOffTime, bool isUrgent, SiteStatus status, DateTime? arrivalTimestamp, DateTime? departureTimestamp, String? localPhotoPath, String? incidentNote, List<SampleTube> tubes
});




}
/// @nodoc
class _$SiteStopCopyWithImpl<$Res>
    implements $SiteStopCopyWith<$Res> {
  _$SiteStopCopyWithImpl(this._self, this._then);

  final SiteStop _self;
  final $Res Function(SiteStop) _then;

/// Create a copy of SiteStop
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? establishmentName = null,Object? address = null,Object? accessInstructions = null,Object? scheduledTime = null,Object? cutOffTime = null,Object? isUrgent = null,Object? status = null,Object? arrivalTimestamp = freezed,Object? departureTimestamp = freezed,Object? localPhotoPath = freezed,Object? incidentNote = freezed,Object? tubes = null,}) {
  return _then(SiteStop(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,establishmentName: null == establishmentName ? _self.establishmentName : establishmentName // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,accessInstructions: null == accessInstructions ? _self.accessInstructions : accessInstructions // ignore: cast_nullable_to_non_nullable
as String,scheduledTime: null == scheduledTime ? _self.scheduledTime : scheduledTime // ignore: cast_nullable_to_non_nullable
as DateTime,cutOffTime: null == cutOffTime ? _self.cutOffTime : cutOffTime // ignore: cast_nullable_to_non_nullable
as DateTime,isUrgent: null == isUrgent ? _self.isUrgent : isUrgent // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SiteStatus,arrivalTimestamp: freezed == arrivalTimestamp ? _self.arrivalTimestamp : arrivalTimestamp // ignore: cast_nullable_to_non_nullable
as DateTime?,departureTimestamp: freezed == departureTimestamp ? _self.departureTimestamp : departureTimestamp // ignore: cast_nullable_to_non_nullable
as DateTime?,localPhotoPath: freezed == localPhotoPath ? _self.localPhotoPath : localPhotoPath // ignore: cast_nullable_to_non_nullable
as String?,incidentNote: freezed == incidentNote ? _self.incidentNote : incidentNote // ignore: cast_nullable_to_non_nullable
as String?,tubes: null == tubes ? _self.tubes : tubes // ignore: cast_nullable_to_non_nullable
as List<SampleTube>,
  ));
}

}


/// Adds pattern-matching-related methods to [SiteStop].
extension SiteStopPatterns on SiteStop {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SiteStop value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SiteStop() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SiteStop value)  $default,){
final _that = this;
switch (_that) {
case _SiteStop():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SiteStop value)?  $default,){
final _that = this;
switch (_that) {
case _SiteStop() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String establishmentName,  String address,  String accessInstructions,  DateTime scheduledTime,  DateTime cutOffTime,  bool isUrgent,  SiteStatus status,  DateTime? arrivalTimestamp,  DateTime? departureTimestamp,  String? localPhotoPath,  String? incidentNote,  List<SampleTube> tubes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SiteStop() when $default != null:
return $default(_that.id,_that.establishmentName,_that.address,_that.accessInstructions,_that.scheduledTime,_that.cutOffTime,_that.isUrgent,_that.status,_that.arrivalTimestamp,_that.departureTimestamp,_that.localPhotoPath,_that.incidentNote,_that.tubes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String establishmentName,  String address,  String accessInstructions,  DateTime scheduledTime,  DateTime cutOffTime,  bool isUrgent,  SiteStatus status,  DateTime? arrivalTimestamp,  DateTime? departureTimestamp,  String? localPhotoPath,  String? incidentNote,  List<SampleTube> tubes)  $default,) {final _that = this;
switch (_that) {
case _SiteStop():
return $default(_that.id,_that.establishmentName,_that.address,_that.accessInstructions,_that.scheduledTime,_that.cutOffTime,_that.isUrgent,_that.status,_that.arrivalTimestamp,_that.departureTimestamp,_that.localPhotoPath,_that.incidentNote,_that.tubes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String establishmentName,  String address,  String accessInstructions,  DateTime scheduledTime,  DateTime cutOffTime,  bool isUrgent,  SiteStatus status,  DateTime? arrivalTimestamp,  DateTime? departureTimestamp,  String? localPhotoPath,  String? incidentNote,  List<SampleTube> tubes)?  $default,) {final _that = this;
switch (_that) {
case _SiteStop() when $default != null:
return $default(_that.id,_that.establishmentName,_that.address,_that.accessInstructions,_that.scheduledTime,_that.cutOffTime,_that.isUrgent,_that.status,_that.arrivalTimestamp,_that.departureTimestamp,_that.localPhotoPath,_that.incidentNote,_that.tubes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SiteStop implements SiteStop {
  const _SiteStop({required this.id, required this.establishmentName, required this.address, required this.accessInstructions, required this.scheduledTime, required this.cutOffTime, this.isUrgent = false, this.status = SiteStatus.pending, this.arrivalTimestamp, this.departureTimestamp, this.localPhotoPath, this.incidentNote,  List<SampleTube> tubes = const []}): _tubes = tubes;
  factory _SiteStop.fromJson(Map<String, dynamic> json) => _$SiteStopFromJson(json);

@override final  String id;
@override final  String establishmentName;
@override final  String address;
@override final  String accessInstructions;
@override final  DateTime scheduledTime;
@override final  DateTime cutOffTime;
@override@JsonKey() final  bool isUrgent;
@override@JsonKey() final  SiteStatus status;
@override final  DateTime? arrivalTimestamp;
@override final  DateTime? departureTimestamp;
@override final  String? localPhotoPath;
@override final  String? incidentNote;
 final  List<SampleTube> _tubes;
@override@JsonKey() List<SampleTube> get tubes {
  if (_tubes is EqualUnmodifiableListView) return _tubes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tubes);
}


/// Create a copy of SiteStop
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SiteStopCopyWith<_SiteStop> get copyWith => __$SiteStopCopyWithImpl<_SiteStop>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SiteStopToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SiteStop&&(identical(other.id, id) || other.id == id)&&(identical(other.establishmentName, establishmentName) || other.establishmentName == establishmentName)&&(identical(other.address, address) || other.address == address)&&(identical(other.accessInstructions, accessInstructions) || other.accessInstructions == accessInstructions)&&(identical(other.scheduledTime, scheduledTime) || other.scheduledTime == scheduledTime)&&(identical(other.cutOffTime, cutOffTime) || other.cutOffTime == cutOffTime)&&(identical(other.isUrgent, isUrgent) || other.isUrgent == isUrgent)&&(identical(other.status, status) || other.status == status)&&(identical(other.arrivalTimestamp, arrivalTimestamp) || other.arrivalTimestamp == arrivalTimestamp)&&(identical(other.departureTimestamp, departureTimestamp) || other.departureTimestamp == departureTimestamp)&&(identical(other.localPhotoPath, localPhotoPath) || other.localPhotoPath == localPhotoPath)&&(identical(other.incidentNote, incidentNote) || other.incidentNote == incidentNote)&&const DeepCollectionEquality().equals(other.tubes, _tubes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,establishmentName,address,accessInstructions,scheduledTime,cutOffTime,isUrgent,status,arrivalTimestamp,departureTimestamp,localPhotoPath,incidentNote,const DeepCollectionEquality().hash(_tubes));
}

@override
String toString() {
    return 'SiteStop(id: $id, establishmentName: $establishmentName, address: $address, accessInstructions: $accessInstructions, scheduledTime: $scheduledTime, cutOffTime: $cutOffTime, isUrgent: $isUrgent, status: $status, arrivalTimestamp: $arrivalTimestamp, departureTimestamp: $departureTimestamp, localPhotoPath: $localPhotoPath, incidentNote: $incidentNote, tubes: $tubes)';
}


}

/// @nodoc
abstract mixin class _$SiteStopCopyWith<$Res> implements $SiteStopCopyWith<$Res> {
  factory _$SiteStopCopyWith(_SiteStop value, $Res Function(_SiteStop) _then) = __$SiteStopCopyWithImpl;
@override @useResult
$Res call({
 String id, String establishmentName, String address, String accessInstructions, DateTime scheduledTime, DateTime cutOffTime, bool isUrgent, SiteStatus status, DateTime? arrivalTimestamp, DateTime? departureTimestamp, String? localPhotoPath, String? incidentNote, List<SampleTube> tubes
});




}
/// @nodoc
class __$SiteStopCopyWithImpl<$Res>
    implements _$SiteStopCopyWith<$Res> {
  __$SiteStopCopyWithImpl(this._self, this._then);

  final _SiteStop _self;
  final $Res Function(_SiteStop) _then;

/// Create a copy of SiteStop
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? establishmentName = null,Object? address = null,Object? accessInstructions = null,Object? scheduledTime = null,Object? cutOffTime = null,Object? isUrgent = null,Object? status = null,Object? arrivalTimestamp = freezed,Object? departureTimestamp = freezed,Object? localPhotoPath = freezed,Object? incidentNote = freezed,Object? tubes = null,}) {
  return _then(_SiteStop(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,establishmentName: null == establishmentName ? _self.establishmentName : establishmentName // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,accessInstructions: null == accessInstructions ? _self.accessInstructions : accessInstructions // ignore: cast_nullable_to_non_nullable
as String,scheduledTime: null == scheduledTime ? _self.scheduledTime : scheduledTime // ignore: cast_nullable_to_non_nullable
as DateTime,cutOffTime: null == cutOffTime ? _self.cutOffTime : cutOffTime // ignore: cast_nullable_to_non_nullable
as DateTime,isUrgent: null == isUrgent ? _self.isUrgent : isUrgent // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SiteStatus,arrivalTimestamp: freezed == arrivalTimestamp ? _self.arrivalTimestamp : arrivalTimestamp // ignore: cast_nullable_to_non_nullable
as DateTime?,departureTimestamp: freezed == departureTimestamp ? _self.departureTimestamp : departureTimestamp // ignore: cast_nullable_to_non_nullable
as DateTime?,localPhotoPath: freezed == localPhotoPath ? _self.localPhotoPath : localPhotoPath // ignore: cast_nullable_to_non_nullable
as String?,incidentNote: freezed == incidentNote ? _self.incidentNote : incidentNote // ignore: cast_nullable_to_non_nullable
as String?,tubes: null == tubes ? _self._tubes : tubes // ignore: cast_nullable_to_non_nullable
as List<SampleTube>,
  ));
}


}

// dart format on
