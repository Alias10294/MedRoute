// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sample_tube.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SampleTube {

 String get id; String get name; String get colorHex; String get temperature; int get displayOrder; int get collectedCount;
/// Create a copy of SampleTube
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SampleTubeCopyWith<SampleTube> get copyWith => _$SampleTubeCopyWithImpl<SampleTube>(this as SampleTube, _$identity);

  /// Serializes this SampleTube to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SampleTube;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SampleTube&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.colorHex, _this.colorHex) || other.colorHex == _this.colorHex)&&(identical(other.temperature, _this.temperature) || other.temperature == _this.temperature)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder)&&(identical(other.collectedCount, _this.collectedCount) || other.collectedCount == _this.collectedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SampleTube;
  return Object.hash(runtimeType,_this.id,_this.name,_this.colorHex,_this.temperature,_this.displayOrder,_this.collectedCount);
}

@override
String toString() {
  final _this = this as SampleTube;
  return 'SampleTube(id: ${_this.id}, name: ${_this.name}, colorHex: ${_this.colorHex}, temperature: ${_this.temperature}, displayOrder: ${_this.displayOrder}, collectedCount: ${_this.collectedCount})';
}


}

/// @nodoc
abstract mixin class $SampleTubeCopyWith<$Res>  {
  factory $SampleTubeCopyWith(SampleTube value, $Res Function(SampleTube) _then) = _$SampleTubeCopyWithImpl;
@useResult
$Res call({
 String id, String name, String colorHex, String temperature, int displayOrder, int collectedCount
});




}
/// @nodoc
class _$SampleTubeCopyWithImpl<$Res>
    implements $SampleTubeCopyWith<$Res> {
  _$SampleTubeCopyWithImpl(this._self, this._then);

  final SampleTube _self;
  final $Res Function(SampleTube) _then;

/// Create a copy of SampleTube
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? colorHex = null,Object? temperature = null,Object? displayOrder = null,Object? collectedCount = null,}) {
  return _then(SampleTube(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,collectedCount: null == collectedCount ? _self.collectedCount : collectedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SampleTube].
extension SampleTubePatterns on SampleTube {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SampleTube value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SampleTube() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SampleTube value)  $default,){
final _that = this;
switch (_that) {
case _SampleTube():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SampleTube value)?  $default,){
final _that = this;
switch (_that) {
case _SampleTube() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String colorHex,  String temperature,  int displayOrder,  int collectedCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SampleTube() when $default != null:
return $default(_that.id,_that.name,_that.colorHex,_that.temperature,_that.displayOrder,_that.collectedCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String colorHex,  String temperature,  int displayOrder,  int collectedCount)  $default,) {final _that = this;
switch (_that) {
case _SampleTube():
return $default(_that.id,_that.name,_that.colorHex,_that.temperature,_that.displayOrder,_that.collectedCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String colorHex,  String temperature,  int displayOrder,  int collectedCount)?  $default,) {final _that = this;
switch (_that) {
case _SampleTube() when $default != null:
return $default(_that.id,_that.name,_that.colorHex,_that.temperature,_that.displayOrder,_that.collectedCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SampleTube implements SampleTube {
  const _SampleTube({required this.id, required this.name, required this.colorHex, required this.temperature, required this.displayOrder, this.collectedCount = 0});
  factory _SampleTube.fromJson(Map<String, dynamic> json) => _$SampleTubeFromJson(json);

@override final  String id;
@override final  String name;
@override final  String colorHex;
@override final  String temperature;
@override final  int displayOrder;
@override@JsonKey() final  int collectedCount;

/// Create a copy of SampleTube
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SampleTubeCopyWith<_SampleTube> get copyWith => __$SampleTubeCopyWithImpl<_SampleTube>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SampleTubeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SampleTube&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex)&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder)&&(identical(other.collectedCount, collectedCount) || other.collectedCount == collectedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,colorHex,temperature,displayOrder,collectedCount);
}

@override
String toString() {
    return 'SampleTube(id: $id, name: $name, colorHex: $colorHex, temperature: $temperature, displayOrder: $displayOrder, collectedCount: $collectedCount)';
}


}

/// @nodoc
abstract mixin class _$SampleTubeCopyWith<$Res> implements $SampleTubeCopyWith<$Res> {
  factory _$SampleTubeCopyWith(_SampleTube value, $Res Function(_SampleTube) _then) = __$SampleTubeCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String colorHex, String temperature, int displayOrder, int collectedCount
});




}
/// @nodoc
class __$SampleTubeCopyWithImpl<$Res>
    implements _$SampleTubeCopyWith<$Res> {
  __$SampleTubeCopyWithImpl(this._self, this._then);

  final _SampleTube _self;
  final $Res Function(_SampleTube) _then;

/// Create a copy of SampleTube
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? colorHex = null,Object? temperature = null,Object? displayOrder = null,Object? collectedCount = null,}) {
  return _then(_SampleTube(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,collectedCount: null == collectedCount ? _self.collectedCount : collectedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
