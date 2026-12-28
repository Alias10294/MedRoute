// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tube_type.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TubeType {

 String get id; String get label; String get capColorHex; String get storageTemp; int get displayOrder;
/// Create a copy of TubeType
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TubeTypeCopyWith<TubeType> get copyWith => _$TubeTypeCopyWithImpl<TubeType>(this as TubeType, _$identity);

  /// Serializes this TubeType to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TubeType;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TubeType&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.capColorHex, _this.capColorHex) || other.capColorHex == _this.capColorHex)&&(identical(other.storageTemp, _this.storageTemp) || other.storageTemp == _this.storageTemp)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TubeType;
  return Object.hash(runtimeType,_this.id,_this.label,_this.capColorHex,_this.storageTemp,_this.displayOrder);
}

@override
String toString() {
  final _this = this as TubeType;
  return 'TubeType(id: ${_this.id}, label: ${_this.label}, capColorHex: ${_this.capColorHex}, storageTemp: ${_this.storageTemp}, displayOrder: ${_this.displayOrder})';
}


}

/// @nodoc
abstract mixin class $TubeTypeCopyWith<$Res>  {
  factory $TubeTypeCopyWith(TubeType value, $Res Function(TubeType) _then) = _$TubeTypeCopyWithImpl;
@useResult
$Res call({
 String id, String label, String capColorHex, String storageTemp, int displayOrder
});




}
/// @nodoc
class _$TubeTypeCopyWithImpl<$Res>
    implements $TubeTypeCopyWith<$Res> {
  _$TubeTypeCopyWithImpl(this._self, this._then);

  final TubeType _self;
  final $Res Function(TubeType) _then;

/// Create a copy of TubeType
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? capColorHex = null,Object? storageTemp = null,Object? displayOrder = null,}) {
  return _then(TubeType(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,capColorHex: null == capColorHex ? _self.capColorHex : capColorHex // ignore: cast_nullable_to_non_nullable
as String,storageTemp: null == storageTemp ? _self.storageTemp : storageTemp // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TubeType].
extension TubeTypePatterns on TubeType {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TubeType value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TubeType() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TubeType value)  $default,){
final _that = this;
switch (_that) {
case _TubeType():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TubeType value)?  $default,){
final _that = this;
switch (_that) {
case _TubeType() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label,  String capColorHex,  String storageTemp,  int displayOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TubeType() when $default != null:
return $default(_that.id,_that.label,_that.capColorHex,_that.storageTemp,_that.displayOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label,  String capColorHex,  String storageTemp,  int displayOrder)  $default,) {final _that = this;
switch (_that) {
case _TubeType():
return $default(_that.id,_that.label,_that.capColorHex,_that.storageTemp,_that.displayOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label,  String capColorHex,  String storageTemp,  int displayOrder)?  $default,) {final _that = this;
switch (_that) {
case _TubeType() when $default != null:
return $default(_that.id,_that.label,_that.capColorHex,_that.storageTemp,_that.displayOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TubeType implements TubeType {
  const _TubeType({required this.id, required this.label, required this.capColorHex, required this.storageTemp, required this.displayOrder});
  factory _TubeType.fromJson(Map<String, dynamic> json) => _$TubeTypeFromJson(json);

@override final  String id;
@override final  String label;
@override final  String capColorHex;
@override final  String storageTemp;
@override final  int displayOrder;

/// Create a copy of TubeType
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TubeTypeCopyWith<_TubeType> get copyWith => __$TubeTypeCopyWithImpl<_TubeType>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TubeTypeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TubeType&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.capColorHex, capColorHex) || other.capColorHex == capColorHex)&&(identical(other.storageTemp, storageTemp) || other.storageTemp == storageTemp)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,label,capColorHex,storageTemp,displayOrder);
}

@override
String toString() {
    return 'TubeType(id: $id, label: $label, capColorHex: $capColorHex, storageTemp: $storageTemp, displayOrder: $displayOrder)';
}


}

/// @nodoc
abstract mixin class _$TubeTypeCopyWith<$Res> implements $TubeTypeCopyWith<$Res> {
  factory _$TubeTypeCopyWith(_TubeType value, $Res Function(_TubeType) _then) = __$TubeTypeCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, String capColorHex, String storageTemp, int displayOrder
});




}
/// @nodoc
class __$TubeTypeCopyWithImpl<$Res>
    implements _$TubeTypeCopyWith<$Res> {
  __$TubeTypeCopyWithImpl(this._self, this._then);

  final _TubeType _self;
  final $Res Function(_TubeType) _then;

/// Create a copy of TubeType
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? capColorHex = null,Object? storageTemp = null,Object? displayOrder = null,}) {
  return _then(_TubeType(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,capColorHex: null == capColorHex ? _self.capColorHex : capColorHex // ignore: cast_nullable_to_non_nullable
as String,storageTemp: null == storageTemp ? _self.storageTemp : storageTemp // ignore: cast_nullable_to_non_nullable
as String,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
