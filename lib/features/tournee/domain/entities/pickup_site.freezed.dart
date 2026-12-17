// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pickup_site.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PickupSite {

 String get id;@JsonKey(name: 'tournee_id') String get tourneeId;@JsonKey(name: 'site_code') String get siteCode; String get name; String get address; double get latitude; double get longitude;@JsonKey(name: 'access_instructions') String get accessInstructions;@JsonKey(name: 'scheduled_time') DateTime get scheduledTime;@JsonKey(name: 'cut_off_time') DateTime get cutOffTime;@JsonKey(name: 'is_urgent') bool get isUrgent;@JsonKey(name: 'urgent_reason') String? get urgentReason;@JsonKey(name: 'contact_phone') String? get contactPhone;@JsonKey(name: 'is_photo_required') bool get isPhotoRequired; SiteStatus get status;@JsonKey(name: 'arrival_timestamp') DateTime? get arrivalTimestamp;@JsonKey(name: 'arrival_lat') double? get arrivalLatitude;@JsonKey(name: 'arrival_lng') double? get arrivalLongitude;@JsonKey(name: 'departure_timestamp') DateTime? get departureTimestamp;@JsonKey(name: 'collected_tubes') Map<String, int> get collectedTubes; String? get localPhotoPath;@JsonKey(name: 'remote_photo_url') String? get remotePhotoUrl;@JsonKey(name: 'incident_report') String? get incidentReport;
/// Create a copy of PickupSite
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickupSiteCopyWith<PickupSite> get copyWith => _$PickupSiteCopyWithImpl<PickupSite>(this as PickupSite, _$identity);

  /// Serializes this PickupSite to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PickupSite&&(identical(other.id, id) || other.id == id)&&(identical(other.tourneeId, tourneeId) || other.tourneeId == tourneeId)&&(identical(other.siteCode, siteCode) || other.siteCode == siteCode)&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.accessInstructions, accessInstructions) || other.accessInstructions == accessInstructions)&&(identical(other.scheduledTime, scheduledTime) || other.scheduledTime == scheduledTime)&&(identical(other.cutOffTime, cutOffTime) || other.cutOffTime == cutOffTime)&&(identical(other.isUrgent, isUrgent) || other.isUrgent == isUrgent)&&(identical(other.urgentReason, urgentReason) || other.urgentReason == urgentReason)&&(identical(other.contactPhone, contactPhone) || other.contactPhone == contactPhone)&&(identical(other.isPhotoRequired, isPhotoRequired) || other.isPhotoRequired == isPhotoRequired)&&(identical(other.status, status) || other.status == status)&&(identical(other.arrivalTimestamp, arrivalTimestamp) || other.arrivalTimestamp == arrivalTimestamp)&&(identical(other.arrivalLatitude, arrivalLatitude) || other.arrivalLatitude == arrivalLatitude)&&(identical(other.arrivalLongitude, arrivalLongitude) || other.arrivalLongitude == arrivalLongitude)&&(identical(other.departureTimestamp, departureTimestamp) || other.departureTimestamp == departureTimestamp)&&const DeepCollectionEquality().equals(other.collectedTubes, collectedTubes)&&(identical(other.localPhotoPath, localPhotoPath) || other.localPhotoPath == localPhotoPath)&&(identical(other.remotePhotoUrl, remotePhotoUrl) || other.remotePhotoUrl == remotePhotoUrl)&&(identical(other.incidentReport, incidentReport) || other.incidentReport == incidentReport));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,tourneeId,siteCode,name,address,latitude,longitude,accessInstructions,scheduledTime,cutOffTime,isUrgent,urgentReason,contactPhone,isPhotoRequired,status,arrivalTimestamp,arrivalLatitude,arrivalLongitude,departureTimestamp,const DeepCollectionEquality().hash(collectedTubes),localPhotoPath,remotePhotoUrl,incidentReport]);

@override
String toString() {
  return 'PickupSite(id: $id, tourneeId: $tourneeId, siteCode: $siteCode, name: $name, address: $address, latitude: $latitude, longitude: $longitude, accessInstructions: $accessInstructions, scheduledTime: $scheduledTime, cutOffTime: $cutOffTime, isUrgent: $isUrgent, urgentReason: $urgentReason, contactPhone: $contactPhone, isPhotoRequired: $isPhotoRequired, status: $status, arrivalTimestamp: $arrivalTimestamp, arrivalLatitude: $arrivalLatitude, arrivalLongitude: $arrivalLongitude, departureTimestamp: $departureTimestamp, collectedTubes: $collectedTubes, localPhotoPath: $localPhotoPath, remotePhotoUrl: $remotePhotoUrl, incidentReport: $incidentReport)';
}


}

/// @nodoc
abstract mixin class $PickupSiteCopyWith<$Res>  {
  factory $PickupSiteCopyWith(PickupSite value, $Res Function(PickupSite) _then) = _$PickupSiteCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'tournee_id') String tourneeId,@JsonKey(name: 'site_code') String siteCode, String name, String address, double latitude, double longitude,@JsonKey(name: 'access_instructions') String accessInstructions,@JsonKey(name: 'scheduled_time') DateTime scheduledTime,@JsonKey(name: 'cut_off_time') DateTime cutOffTime,@JsonKey(name: 'is_urgent') bool isUrgent,@JsonKey(name: 'urgent_reason') String? urgentReason,@JsonKey(name: 'contact_phone') String? contactPhone,@JsonKey(name: 'is_photo_required') bool isPhotoRequired, SiteStatus status,@JsonKey(name: 'arrival_timestamp') DateTime? arrivalTimestamp,@JsonKey(name: 'arrival_lat') double? arrivalLatitude,@JsonKey(name: 'arrival_lng') double? arrivalLongitude,@JsonKey(name: 'departure_timestamp') DateTime? departureTimestamp,@JsonKey(name: 'collected_tubes') Map<String, int> collectedTubes, String? localPhotoPath,@JsonKey(name: 'remote_photo_url') String? remotePhotoUrl,@JsonKey(name: 'incident_report') String? incidentReport
});




}
/// @nodoc
class _$PickupSiteCopyWithImpl<$Res>
    implements $PickupSiteCopyWith<$Res> {
  _$PickupSiteCopyWithImpl(this._self, this._then);

  final PickupSite _self;
  final $Res Function(PickupSite) _then;

/// Create a copy of PickupSite
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tourneeId = null,Object? siteCode = null,Object? name = null,Object? address = null,Object? latitude = null,Object? longitude = null,Object? accessInstructions = null,Object? scheduledTime = null,Object? cutOffTime = null,Object? isUrgent = null,Object? urgentReason = freezed,Object? contactPhone = freezed,Object? isPhotoRequired = null,Object? status = null,Object? arrivalTimestamp = freezed,Object? arrivalLatitude = freezed,Object? arrivalLongitude = freezed,Object? departureTimestamp = freezed,Object? collectedTubes = null,Object? localPhotoPath = freezed,Object? remotePhotoUrl = freezed,Object? incidentReport = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tourneeId: null == tourneeId ? _self.tourneeId : tourneeId // ignore: cast_nullable_to_non_nullable
as String,siteCode: null == siteCode ? _self.siteCode : siteCode // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,accessInstructions: null == accessInstructions ? _self.accessInstructions : accessInstructions // ignore: cast_nullable_to_non_nullable
as String,scheduledTime: null == scheduledTime ? _self.scheduledTime : scheduledTime // ignore: cast_nullable_to_non_nullable
as DateTime,cutOffTime: null == cutOffTime ? _self.cutOffTime : cutOffTime // ignore: cast_nullable_to_non_nullable
as DateTime,isUrgent: null == isUrgent ? _self.isUrgent : isUrgent // ignore: cast_nullable_to_non_nullable
as bool,urgentReason: freezed == urgentReason ? _self.urgentReason : urgentReason // ignore: cast_nullable_to_non_nullable
as String?,contactPhone: freezed == contactPhone ? _self.contactPhone : contactPhone // ignore: cast_nullable_to_non_nullable
as String?,isPhotoRequired: null == isPhotoRequired ? _self.isPhotoRequired : isPhotoRequired // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SiteStatus,arrivalTimestamp: freezed == arrivalTimestamp ? _self.arrivalTimestamp : arrivalTimestamp // ignore: cast_nullable_to_non_nullable
as DateTime?,arrivalLatitude: freezed == arrivalLatitude ? _self.arrivalLatitude : arrivalLatitude // ignore: cast_nullable_to_non_nullable
as double?,arrivalLongitude: freezed == arrivalLongitude ? _self.arrivalLongitude : arrivalLongitude // ignore: cast_nullable_to_non_nullable
as double?,departureTimestamp: freezed == departureTimestamp ? _self.departureTimestamp : departureTimestamp // ignore: cast_nullable_to_non_nullable
as DateTime?,collectedTubes: null == collectedTubes ? _self.collectedTubes : collectedTubes // ignore: cast_nullable_to_non_nullable
as Map<String, int>,localPhotoPath: freezed == localPhotoPath ? _self.localPhotoPath : localPhotoPath // ignore: cast_nullable_to_non_nullable
as String?,remotePhotoUrl: freezed == remotePhotoUrl ? _self.remotePhotoUrl : remotePhotoUrl // ignore: cast_nullable_to_non_nullable
as String?,incidentReport: freezed == incidentReport ? _self.incidentReport : incidentReport // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PickupSite].
extension PickupSitePatterns on PickupSite {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PickupSite value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PickupSite() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PickupSite value)  $default,){
final _that = this;
switch (_that) {
case _PickupSite():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PickupSite value)?  $default,){
final _that = this;
switch (_that) {
case _PickupSite() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'tournee_id')  String tourneeId, @JsonKey(name: 'site_code')  String siteCode,  String name,  String address,  double latitude,  double longitude, @JsonKey(name: 'access_instructions')  String accessInstructions, @JsonKey(name: 'scheduled_time')  DateTime scheduledTime, @JsonKey(name: 'cut_off_time')  DateTime cutOffTime, @JsonKey(name: 'is_urgent')  bool isUrgent, @JsonKey(name: 'urgent_reason')  String? urgentReason, @JsonKey(name: 'contact_phone')  String? contactPhone, @JsonKey(name: 'is_photo_required')  bool isPhotoRequired,  SiteStatus status, @JsonKey(name: 'arrival_timestamp')  DateTime? arrivalTimestamp, @JsonKey(name: 'arrival_lat')  double? arrivalLatitude, @JsonKey(name: 'arrival_lng')  double? arrivalLongitude, @JsonKey(name: 'departure_timestamp')  DateTime? departureTimestamp, @JsonKey(name: 'collected_tubes')  Map<String, int> collectedTubes,  String? localPhotoPath, @JsonKey(name: 'remote_photo_url')  String? remotePhotoUrl, @JsonKey(name: 'incident_report')  String? incidentReport)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PickupSite() when $default != null:
return $default(_that.id,_that.tourneeId,_that.siteCode,_that.name,_that.address,_that.latitude,_that.longitude,_that.accessInstructions,_that.scheduledTime,_that.cutOffTime,_that.isUrgent,_that.urgentReason,_that.contactPhone,_that.isPhotoRequired,_that.status,_that.arrivalTimestamp,_that.arrivalLatitude,_that.arrivalLongitude,_that.departureTimestamp,_that.collectedTubes,_that.localPhotoPath,_that.remotePhotoUrl,_that.incidentReport);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'tournee_id')  String tourneeId, @JsonKey(name: 'site_code')  String siteCode,  String name,  String address,  double latitude,  double longitude, @JsonKey(name: 'access_instructions')  String accessInstructions, @JsonKey(name: 'scheduled_time')  DateTime scheduledTime, @JsonKey(name: 'cut_off_time')  DateTime cutOffTime, @JsonKey(name: 'is_urgent')  bool isUrgent, @JsonKey(name: 'urgent_reason')  String? urgentReason, @JsonKey(name: 'contact_phone')  String? contactPhone, @JsonKey(name: 'is_photo_required')  bool isPhotoRequired,  SiteStatus status, @JsonKey(name: 'arrival_timestamp')  DateTime? arrivalTimestamp, @JsonKey(name: 'arrival_lat')  double? arrivalLatitude, @JsonKey(name: 'arrival_lng')  double? arrivalLongitude, @JsonKey(name: 'departure_timestamp')  DateTime? departureTimestamp, @JsonKey(name: 'collected_tubes')  Map<String, int> collectedTubes,  String? localPhotoPath, @JsonKey(name: 'remote_photo_url')  String? remotePhotoUrl, @JsonKey(name: 'incident_report')  String? incidentReport)  $default,) {final _that = this;
switch (_that) {
case _PickupSite():
return $default(_that.id,_that.tourneeId,_that.siteCode,_that.name,_that.address,_that.latitude,_that.longitude,_that.accessInstructions,_that.scheduledTime,_that.cutOffTime,_that.isUrgent,_that.urgentReason,_that.contactPhone,_that.isPhotoRequired,_that.status,_that.arrivalTimestamp,_that.arrivalLatitude,_that.arrivalLongitude,_that.departureTimestamp,_that.collectedTubes,_that.localPhotoPath,_that.remotePhotoUrl,_that.incidentReport);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'tournee_id')  String tourneeId, @JsonKey(name: 'site_code')  String siteCode,  String name,  String address,  double latitude,  double longitude, @JsonKey(name: 'access_instructions')  String accessInstructions, @JsonKey(name: 'scheduled_time')  DateTime scheduledTime, @JsonKey(name: 'cut_off_time')  DateTime cutOffTime, @JsonKey(name: 'is_urgent')  bool isUrgent, @JsonKey(name: 'urgent_reason')  String? urgentReason, @JsonKey(name: 'contact_phone')  String? contactPhone, @JsonKey(name: 'is_photo_required')  bool isPhotoRequired,  SiteStatus status, @JsonKey(name: 'arrival_timestamp')  DateTime? arrivalTimestamp, @JsonKey(name: 'arrival_lat')  double? arrivalLatitude, @JsonKey(name: 'arrival_lng')  double? arrivalLongitude, @JsonKey(name: 'departure_timestamp')  DateTime? departureTimestamp, @JsonKey(name: 'collected_tubes')  Map<String, int> collectedTubes,  String? localPhotoPath, @JsonKey(name: 'remote_photo_url')  String? remotePhotoUrl, @JsonKey(name: 'incident_report')  String? incidentReport)?  $default,) {final _that = this;
switch (_that) {
case _PickupSite() when $default != null:
return $default(_that.id,_that.tourneeId,_that.siteCode,_that.name,_that.address,_that.latitude,_that.longitude,_that.accessInstructions,_that.scheduledTime,_that.cutOffTime,_that.isUrgent,_that.urgentReason,_that.contactPhone,_that.isPhotoRequired,_that.status,_that.arrivalTimestamp,_that.arrivalLatitude,_that.arrivalLongitude,_that.departureTimestamp,_that.collectedTubes,_that.localPhotoPath,_that.remotePhotoUrl,_that.incidentReport);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PickupSite implements PickupSite {
  const _PickupSite({required this.id, @JsonKey(name: 'tournee_id') required this.tourneeId, @JsonKey(name: 'site_code') required this.siteCode, required this.name, required this.address, required this.latitude, required this.longitude, @JsonKey(name: 'access_instructions') this.accessInstructions = '', @JsonKey(name: 'scheduled_time') required this.scheduledTime, @JsonKey(name: 'cut_off_time') required this.cutOffTime, @JsonKey(name: 'is_urgent') this.isUrgent = false, @JsonKey(name: 'urgent_reason') this.urgentReason, @JsonKey(name: 'contact_phone') this.contactPhone, @JsonKey(name: 'is_photo_required') this.isPhotoRequired = false, this.status = SiteStatus.pending, @JsonKey(name: 'arrival_timestamp') this.arrivalTimestamp, @JsonKey(name: 'arrival_lat') this.arrivalLatitude, @JsonKey(name: 'arrival_lng') this.arrivalLongitude, @JsonKey(name: 'departure_timestamp') this.departureTimestamp, @JsonKey(name: 'collected_tubes') final  Map<String, int> collectedTubes = const {}, this.localPhotoPath, @JsonKey(name: 'remote_photo_url') this.remotePhotoUrl, @JsonKey(name: 'incident_report') this.incidentReport}): _collectedTubes = collectedTubes;
  factory _PickupSite.fromJson(Map<String, dynamic> json) => _$PickupSiteFromJson(json);

@override final  String id;
@override@JsonKey(name: 'tournee_id') final  String tourneeId;
@override@JsonKey(name: 'site_code') final  String siteCode;
@override final  String name;
@override final  String address;
@override final  double latitude;
@override final  double longitude;
@override@JsonKey(name: 'access_instructions') final  String accessInstructions;
@override@JsonKey(name: 'scheduled_time') final  DateTime scheduledTime;
@override@JsonKey(name: 'cut_off_time') final  DateTime cutOffTime;
@override@JsonKey(name: 'is_urgent') final  bool isUrgent;
@override@JsonKey(name: 'urgent_reason') final  String? urgentReason;
@override@JsonKey(name: 'contact_phone') final  String? contactPhone;
@override@JsonKey(name: 'is_photo_required') final  bool isPhotoRequired;
@override@JsonKey() final  SiteStatus status;
@override@JsonKey(name: 'arrival_timestamp') final  DateTime? arrivalTimestamp;
@override@JsonKey(name: 'arrival_lat') final  double? arrivalLatitude;
@override@JsonKey(name: 'arrival_lng') final  double? arrivalLongitude;
@override@JsonKey(name: 'departure_timestamp') final  DateTime? departureTimestamp;
 final  Map<String, int> _collectedTubes;
@override@JsonKey(name: 'collected_tubes') Map<String, int> get collectedTubes {
  if (_collectedTubes is EqualUnmodifiableMapView) return _collectedTubes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_collectedTubes);
}

@override final  String? localPhotoPath;
@override@JsonKey(name: 'remote_photo_url') final  String? remotePhotoUrl;
@override@JsonKey(name: 'incident_report') final  String? incidentReport;

/// Create a copy of PickupSite
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PickupSiteCopyWith<_PickupSite> get copyWith => __$PickupSiteCopyWithImpl<_PickupSite>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PickupSiteToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PickupSite&&(identical(other.id, id) || other.id == id)&&(identical(other.tourneeId, tourneeId) || other.tourneeId == tourneeId)&&(identical(other.siteCode, siteCode) || other.siteCode == siteCode)&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.accessInstructions, accessInstructions) || other.accessInstructions == accessInstructions)&&(identical(other.scheduledTime, scheduledTime) || other.scheduledTime == scheduledTime)&&(identical(other.cutOffTime, cutOffTime) || other.cutOffTime == cutOffTime)&&(identical(other.isUrgent, isUrgent) || other.isUrgent == isUrgent)&&(identical(other.urgentReason, urgentReason) || other.urgentReason == urgentReason)&&(identical(other.contactPhone, contactPhone) || other.contactPhone == contactPhone)&&(identical(other.isPhotoRequired, isPhotoRequired) || other.isPhotoRequired == isPhotoRequired)&&(identical(other.status, status) || other.status == status)&&(identical(other.arrivalTimestamp, arrivalTimestamp) || other.arrivalTimestamp == arrivalTimestamp)&&(identical(other.arrivalLatitude, arrivalLatitude) || other.arrivalLatitude == arrivalLatitude)&&(identical(other.arrivalLongitude, arrivalLongitude) || other.arrivalLongitude == arrivalLongitude)&&(identical(other.departureTimestamp, departureTimestamp) || other.departureTimestamp == departureTimestamp)&&const DeepCollectionEquality().equals(other._collectedTubes, _collectedTubes)&&(identical(other.localPhotoPath, localPhotoPath) || other.localPhotoPath == localPhotoPath)&&(identical(other.remotePhotoUrl, remotePhotoUrl) || other.remotePhotoUrl == remotePhotoUrl)&&(identical(other.incidentReport, incidentReport) || other.incidentReport == incidentReport));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,tourneeId,siteCode,name,address,latitude,longitude,accessInstructions,scheduledTime,cutOffTime,isUrgent,urgentReason,contactPhone,isPhotoRequired,status,arrivalTimestamp,arrivalLatitude,arrivalLongitude,departureTimestamp,const DeepCollectionEquality().hash(_collectedTubes),localPhotoPath,remotePhotoUrl,incidentReport]);

@override
String toString() {
  return 'PickupSite(id: $id, tourneeId: $tourneeId, siteCode: $siteCode, name: $name, address: $address, latitude: $latitude, longitude: $longitude, accessInstructions: $accessInstructions, scheduledTime: $scheduledTime, cutOffTime: $cutOffTime, isUrgent: $isUrgent, urgentReason: $urgentReason, contactPhone: $contactPhone, isPhotoRequired: $isPhotoRequired, status: $status, arrivalTimestamp: $arrivalTimestamp, arrivalLatitude: $arrivalLatitude, arrivalLongitude: $arrivalLongitude, departureTimestamp: $departureTimestamp, collectedTubes: $collectedTubes, localPhotoPath: $localPhotoPath, remotePhotoUrl: $remotePhotoUrl, incidentReport: $incidentReport)';
}


}

/// @nodoc
abstract mixin class _$PickupSiteCopyWith<$Res> implements $PickupSiteCopyWith<$Res> {
  factory _$PickupSiteCopyWith(_PickupSite value, $Res Function(_PickupSite) _then) = __$PickupSiteCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'tournee_id') String tourneeId,@JsonKey(name: 'site_code') String siteCode, String name, String address, double latitude, double longitude,@JsonKey(name: 'access_instructions') String accessInstructions,@JsonKey(name: 'scheduled_time') DateTime scheduledTime,@JsonKey(name: 'cut_off_time') DateTime cutOffTime,@JsonKey(name: 'is_urgent') bool isUrgent,@JsonKey(name: 'urgent_reason') String? urgentReason,@JsonKey(name: 'contact_phone') String? contactPhone,@JsonKey(name: 'is_photo_required') bool isPhotoRequired, SiteStatus status,@JsonKey(name: 'arrival_timestamp') DateTime? arrivalTimestamp,@JsonKey(name: 'arrival_lat') double? arrivalLatitude,@JsonKey(name: 'arrival_lng') double? arrivalLongitude,@JsonKey(name: 'departure_timestamp') DateTime? departureTimestamp,@JsonKey(name: 'collected_tubes') Map<String, int> collectedTubes, String? localPhotoPath,@JsonKey(name: 'remote_photo_url') String? remotePhotoUrl,@JsonKey(name: 'incident_report') String? incidentReport
});




}
/// @nodoc
class __$PickupSiteCopyWithImpl<$Res>
    implements _$PickupSiteCopyWith<$Res> {
  __$PickupSiteCopyWithImpl(this._self, this._then);

  final _PickupSite _self;
  final $Res Function(_PickupSite) _then;

/// Create a copy of PickupSite
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tourneeId = null,Object? siteCode = null,Object? name = null,Object? address = null,Object? latitude = null,Object? longitude = null,Object? accessInstructions = null,Object? scheduledTime = null,Object? cutOffTime = null,Object? isUrgent = null,Object? urgentReason = freezed,Object? contactPhone = freezed,Object? isPhotoRequired = null,Object? status = null,Object? arrivalTimestamp = freezed,Object? arrivalLatitude = freezed,Object? arrivalLongitude = freezed,Object? departureTimestamp = freezed,Object? collectedTubes = null,Object? localPhotoPath = freezed,Object? remotePhotoUrl = freezed,Object? incidentReport = freezed,}) {
  return _then(_PickupSite(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tourneeId: null == tourneeId ? _self.tourneeId : tourneeId // ignore: cast_nullable_to_non_nullable
as String,siteCode: null == siteCode ? _self.siteCode : siteCode // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,accessInstructions: null == accessInstructions ? _self.accessInstructions : accessInstructions // ignore: cast_nullable_to_non_nullable
as String,scheduledTime: null == scheduledTime ? _self.scheduledTime : scheduledTime // ignore: cast_nullable_to_non_nullable
as DateTime,cutOffTime: null == cutOffTime ? _self.cutOffTime : cutOffTime // ignore: cast_nullable_to_non_nullable
as DateTime,isUrgent: null == isUrgent ? _self.isUrgent : isUrgent // ignore: cast_nullable_to_non_nullable
as bool,urgentReason: freezed == urgentReason ? _self.urgentReason : urgentReason // ignore: cast_nullable_to_non_nullable
as String?,contactPhone: freezed == contactPhone ? _self.contactPhone : contactPhone // ignore: cast_nullable_to_non_nullable
as String?,isPhotoRequired: null == isPhotoRequired ? _self.isPhotoRequired : isPhotoRequired // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SiteStatus,arrivalTimestamp: freezed == arrivalTimestamp ? _self.arrivalTimestamp : arrivalTimestamp // ignore: cast_nullable_to_non_nullable
as DateTime?,arrivalLatitude: freezed == arrivalLatitude ? _self.arrivalLatitude : arrivalLatitude // ignore: cast_nullable_to_non_nullable
as double?,arrivalLongitude: freezed == arrivalLongitude ? _self.arrivalLongitude : arrivalLongitude // ignore: cast_nullable_to_non_nullable
as double?,departureTimestamp: freezed == departureTimestamp ? _self.departureTimestamp : departureTimestamp // ignore: cast_nullable_to_non_nullable
as DateTime?,collectedTubes: null == collectedTubes ? _self._collectedTubes : collectedTubes // ignore: cast_nullable_to_non_nullable
as Map<String, int>,localPhotoPath: freezed == localPhotoPath ? _self.localPhotoPath : localPhotoPath // ignore: cast_nullable_to_non_nullable
as String?,remotePhotoUrl: freezed == remotePhotoUrl ? _self.remotePhotoUrl : remotePhotoUrl // ignore: cast_nullable_to_non_nullable
as String?,incidentReport: freezed == incidentReport ? _self.incidentReport : incidentReport // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
