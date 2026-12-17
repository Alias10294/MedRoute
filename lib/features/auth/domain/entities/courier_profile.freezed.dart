// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'courier_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VehicleInfo {

 String get plateNumber; String get vehicleType;
/// Create a copy of VehicleInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VehicleInfoCopyWith<VehicleInfo> get copyWith => _$VehicleInfoCopyWithImpl<VehicleInfo>(this as VehicleInfo, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VehicleInfo&&(identical(other.plateNumber, plateNumber) || other.plateNumber == plateNumber)&&(identical(other.vehicleType, vehicleType) || other.vehicleType == vehicleType));
}


@override
int get hashCode => Object.hash(runtimeType,plateNumber,vehicleType);

@override
String toString() {
  return 'VehicleInfo(plateNumber: $plateNumber, vehicleType: $vehicleType)';
}


}

/// @nodoc
abstract mixin class $VehicleInfoCopyWith<$Res>  {
  factory $VehicleInfoCopyWith(VehicleInfo value, $Res Function(VehicleInfo) _then) = _$VehicleInfoCopyWithImpl;
@useResult
$Res call({
 String plateNumber, String vehicleType
});




}
/// @nodoc
class _$VehicleInfoCopyWithImpl<$Res>
    implements $VehicleInfoCopyWith<$Res> {
  _$VehicleInfoCopyWithImpl(this._self, this._then);

  final VehicleInfo _self;
  final $Res Function(VehicleInfo) _then;

/// Create a copy of VehicleInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? plateNumber = null,Object? vehicleType = null,}) {
  return _then(_self.copyWith(
plateNumber: null == plateNumber ? _self.plateNumber : plateNumber // ignore: cast_nullable_to_non_nullable
as String,vehicleType: null == vehicleType ? _self.vehicleType : vehicleType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VehicleInfo].
extension VehicleInfoPatterns on VehicleInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VehicleInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VehicleInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VehicleInfo value)  $default,){
final _that = this;
switch (_that) {
case _VehicleInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VehicleInfo value)?  $default,){
final _that = this;
switch (_that) {
case _VehicleInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String plateNumber,  String vehicleType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VehicleInfo() when $default != null:
return $default(_that.plateNumber,_that.vehicleType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String plateNumber,  String vehicleType)  $default,) {final _that = this;
switch (_that) {
case _VehicleInfo():
return $default(_that.plateNumber,_that.vehicleType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String plateNumber,  String vehicleType)?  $default,) {final _that = this;
switch (_that) {
case _VehicleInfo() when $default != null:
return $default(_that.plateNumber,_that.vehicleType);case _:
  return null;

}
}

}

/// @nodoc


class _VehicleInfo implements VehicleInfo {
  const _VehicleInfo({required this.plateNumber, required this.vehicleType});
  

@override final  String plateNumber;
@override final  String vehicleType;

/// Create a copy of VehicleInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VehicleInfoCopyWith<_VehicleInfo> get copyWith => __$VehicleInfoCopyWithImpl<_VehicleInfo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VehicleInfo&&(identical(other.plateNumber, plateNumber) || other.plateNumber == plateNumber)&&(identical(other.vehicleType, vehicleType) || other.vehicleType == vehicleType));
}


@override
int get hashCode => Object.hash(runtimeType,plateNumber,vehicleType);

@override
String toString() {
  return 'VehicleInfo(plateNumber: $plateNumber, vehicleType: $vehicleType)';
}


}

/// @nodoc
abstract mixin class _$VehicleInfoCopyWith<$Res> implements $VehicleInfoCopyWith<$Res> {
  factory _$VehicleInfoCopyWith(_VehicleInfo value, $Res Function(_VehicleInfo) _then) = __$VehicleInfoCopyWithImpl;
@override @useResult
$Res call({
 String plateNumber, String vehicleType
});




}
/// @nodoc
class __$VehicleInfoCopyWithImpl<$Res>
    implements _$VehicleInfoCopyWith<$Res> {
  __$VehicleInfoCopyWithImpl(this._self, this._then);

  final _VehicleInfo _self;
  final $Res Function(_VehicleInfo) _then;

/// Create a copy of VehicleInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? plateNumber = null,Object? vehicleType = null,}) {
  return _then(_VehicleInfo(
plateNumber: null == plateNumber ? _self.plateNumber : plateNumber // ignore: cast_nullable_to_non_nullable
as String,vehicleType: null == vehicleType ? _self.vehicleType : vehicleType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CourierProfile {

 String get id; String get fullName; String get email; String get phone; UserRole get role; bool get isActive; List<String> get habilitations; VehicleInfo? get assignedVehicle; bool get hasPinConfigured;
/// Create a copy of CourierProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CourierProfileCopyWith<CourierProfile> get copyWith => _$CourierProfileCopyWithImpl<CourierProfile>(this as CourierProfile, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourierProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.role, role) || other.role == role)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&const DeepCollectionEquality().equals(other.habilitations, habilitations)&&(identical(other.assignedVehicle, assignedVehicle) || other.assignedVehicle == assignedVehicle)&&(identical(other.hasPinConfigured, hasPinConfigured) || other.hasPinConfigured == hasPinConfigured));
}


@override
int get hashCode => Object.hash(runtimeType,id,fullName,email,phone,role,isActive,const DeepCollectionEquality().hash(habilitations),assignedVehicle,hasPinConfigured);

@override
String toString() {
  return 'CourierProfile(id: $id, fullName: $fullName, email: $email, phone: $phone, role: $role, isActive: $isActive, habilitations: $habilitations, assignedVehicle: $assignedVehicle, hasPinConfigured: $hasPinConfigured)';
}


}

/// @nodoc
abstract mixin class $CourierProfileCopyWith<$Res>  {
  factory $CourierProfileCopyWith(CourierProfile value, $Res Function(CourierProfile) _then) = _$CourierProfileCopyWithImpl;
@useResult
$Res call({
 String id, String fullName, String email, String phone, UserRole role, bool isActive, List<String> habilitations, VehicleInfo? assignedVehicle, bool hasPinConfigured
});


$VehicleInfoCopyWith<$Res>? get assignedVehicle;

}
/// @nodoc
class _$CourierProfileCopyWithImpl<$Res>
    implements $CourierProfileCopyWith<$Res> {
  _$CourierProfileCopyWithImpl(this._self, this._then);

  final CourierProfile _self;
  final $Res Function(CourierProfile) _then;

/// Create a copy of CourierProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fullName = null,Object? email = null,Object? phone = null,Object? role = null,Object? isActive = null,Object? habilitations = null,Object? assignedVehicle = freezed,Object? hasPinConfigured = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as UserRole,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,habilitations: null == habilitations ? _self.habilitations : habilitations // ignore: cast_nullable_to_non_nullable
as List<String>,assignedVehicle: freezed == assignedVehicle ? _self.assignedVehicle : assignedVehicle // ignore: cast_nullable_to_non_nullable
as VehicleInfo?,hasPinConfigured: null == hasPinConfigured ? _self.hasPinConfigured : hasPinConfigured // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of CourierProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehicleInfoCopyWith<$Res>? get assignedVehicle {
    if (_self.assignedVehicle == null) {
    return null;
  }

  return $VehicleInfoCopyWith<$Res>(_self.assignedVehicle!, (value) {
    return _then(_self.copyWith(assignedVehicle: value));
  });
}
}


/// Adds pattern-matching-related methods to [CourierProfile].
extension CourierProfilePatterns on CourierProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CourierProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CourierProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CourierProfile value)  $default,){
final _that = this;
switch (_that) {
case _CourierProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CourierProfile value)?  $default,){
final _that = this;
switch (_that) {
case _CourierProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String fullName,  String email,  String phone,  UserRole role,  bool isActive,  List<String> habilitations,  VehicleInfo? assignedVehicle,  bool hasPinConfigured)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CourierProfile() when $default != null:
return $default(_that.id,_that.fullName,_that.email,_that.phone,_that.role,_that.isActive,_that.habilitations,_that.assignedVehicle,_that.hasPinConfigured);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String fullName,  String email,  String phone,  UserRole role,  bool isActive,  List<String> habilitations,  VehicleInfo? assignedVehicle,  bool hasPinConfigured)  $default,) {final _that = this;
switch (_that) {
case _CourierProfile():
return $default(_that.id,_that.fullName,_that.email,_that.phone,_that.role,_that.isActive,_that.habilitations,_that.assignedVehicle,_that.hasPinConfigured);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String fullName,  String email,  String phone,  UserRole role,  bool isActive,  List<String> habilitations,  VehicleInfo? assignedVehicle,  bool hasPinConfigured)?  $default,) {final _that = this;
switch (_that) {
case _CourierProfile() when $default != null:
return $default(_that.id,_that.fullName,_that.email,_that.phone,_that.role,_that.isActive,_that.habilitations,_that.assignedVehicle,_that.hasPinConfigured);case _:
  return null;

}
}

}

/// @nodoc


class _CourierProfile extends CourierProfile {
  const _CourierProfile({required this.id, required this.fullName, required this.email, required this.phone, required this.role, required this.isActive, final  List<String> habilitations = const [], this.assignedVehicle, this.hasPinConfigured = false}): _habilitations = habilitations,super._();
  

@override final  String id;
@override final  String fullName;
@override final  String email;
@override final  String phone;
@override final  UserRole role;
@override final  bool isActive;
 final  List<String> _habilitations;
@override@JsonKey() List<String> get habilitations {
  if (_habilitations is EqualUnmodifiableListView) return _habilitations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habilitations);
}

@override final  VehicleInfo? assignedVehicle;
@override@JsonKey() final  bool hasPinConfigured;

/// Create a copy of CourierProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CourierProfileCopyWith<_CourierProfile> get copyWith => __$CourierProfileCopyWithImpl<_CourierProfile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CourierProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.role, role) || other.role == role)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&const DeepCollectionEquality().equals(other._habilitations, _habilitations)&&(identical(other.assignedVehicle, assignedVehicle) || other.assignedVehicle == assignedVehicle)&&(identical(other.hasPinConfigured, hasPinConfigured) || other.hasPinConfigured == hasPinConfigured));
}


@override
int get hashCode => Object.hash(runtimeType,id,fullName,email,phone,role,isActive,const DeepCollectionEquality().hash(_habilitations),assignedVehicle,hasPinConfigured);

@override
String toString() {
  return 'CourierProfile(id: $id, fullName: $fullName, email: $email, phone: $phone, role: $role, isActive: $isActive, habilitations: $habilitations, assignedVehicle: $assignedVehicle, hasPinConfigured: $hasPinConfigured)';
}


}

/// @nodoc
abstract mixin class _$CourierProfileCopyWith<$Res> implements $CourierProfileCopyWith<$Res> {
  factory _$CourierProfileCopyWith(_CourierProfile value, $Res Function(_CourierProfile) _then) = __$CourierProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String fullName, String email, String phone, UserRole role, bool isActive, List<String> habilitations, VehicleInfo? assignedVehicle, bool hasPinConfigured
});


@override $VehicleInfoCopyWith<$Res>? get assignedVehicle;

}
/// @nodoc
class __$CourierProfileCopyWithImpl<$Res>
    implements _$CourierProfileCopyWith<$Res> {
  __$CourierProfileCopyWithImpl(this._self, this._then);

  final _CourierProfile _self;
  final $Res Function(_CourierProfile) _then;

/// Create a copy of CourierProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fullName = null,Object? email = null,Object? phone = null,Object? role = null,Object? isActive = null,Object? habilitations = null,Object? assignedVehicle = freezed,Object? hasPinConfigured = null,}) {
  return _then(_CourierProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as UserRole,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,habilitations: null == habilitations ? _self._habilitations : habilitations // ignore: cast_nullable_to_non_nullable
as List<String>,assignedVehicle: freezed == assignedVehicle ? _self.assignedVehicle : assignedVehicle // ignore: cast_nullable_to_non_nullable
as VehicleInfo?,hasPinConfigured: null == hasPinConfigured ? _self.hasPinConfigured : hasPinConfigured // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of CourierProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehicleInfoCopyWith<$Res>? get assignedVehicle {
    if (_self.assignedVehicle == null) {
    return null;
  }

  return $VehicleInfoCopyWith<$Res>(_self.assignedVehicle!, (value) {
    return _then(_self.copyWith(assignedVehicle: value));
  });
}
}

// dart format on
