// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_consent_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateConsentRequestDto {

 String get name; bool get value;
/// Create a copy of UpdateConsentRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateConsentRequestDtoCopyWith<UpdateConsentRequestDto> get copyWith => _$UpdateConsentRequestDtoCopyWithImpl<UpdateConsentRequestDto>(this as UpdateConsentRequestDto, _$identity);

  /// Serializes this UpdateConsentRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpdateConsentRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateConsentRequestDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.value, _this.value) || other.value == _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpdateConsentRequestDto;
  return Object.hash(runtimeType,_this.name,_this.value);
}

@override
String toString() {
  final _this = this as UpdateConsentRequestDto;
  return 'UpdateConsentRequestDto(name: ${_this.name}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $UpdateConsentRequestDtoCopyWith<$Res>  {
  factory $UpdateConsentRequestDtoCopyWith(UpdateConsentRequestDto value, $Res Function(UpdateConsentRequestDto) _then) = _$UpdateConsentRequestDtoCopyWithImpl;
@useResult
$Res call({
 String name, bool value
});




}
/// @nodoc
class _$UpdateConsentRequestDtoCopyWithImpl<$Res>
    implements $UpdateConsentRequestDtoCopyWith<$Res> {
  _$UpdateConsentRequestDtoCopyWithImpl(this._self, this._then);

  final UpdateConsentRequestDto _self;
  final $Res Function(UpdateConsentRequestDto) _then;

/// Create a copy of UpdateConsentRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? value = null,}) {
  return _then(UpdateConsentRequestDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateConsentRequestDto].
extension UpdateConsentRequestDtoPatterns on UpdateConsentRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateConsentRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateConsentRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateConsentRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _UpdateConsentRequestDto():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateConsentRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateConsentRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  bool value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateConsentRequestDto() when $default != null:
return $default(_that.name,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  bool value)  $default,) {final _that = this;
switch (_that) {
case _UpdateConsentRequestDto():
return $default(_that.name,_that.value);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  bool value)?  $default,) {final _that = this;
switch (_that) {
case _UpdateConsentRequestDto() when $default != null:
return $default(_that.name,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateConsentRequestDto implements UpdateConsentRequestDto {
  const _UpdateConsentRequestDto({required this.name, required this.value});
  factory _UpdateConsentRequestDto.fromJson(Map<String, dynamic> json) => _$UpdateConsentRequestDtoFromJson(json);

@override final  String name;
@override final  bool value;

/// Create a copy of UpdateConsentRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateConsentRequestDtoCopyWith<_UpdateConsentRequestDto> get copyWith => __$UpdateConsentRequestDtoCopyWithImpl<_UpdateConsentRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateConsentRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateConsentRequestDto&&(identical(other.name, name) || other.name == name)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,value);
}

@override
String toString() {
    return 'UpdateConsentRequestDto(name: $name, value: $value)';
}


}

/// @nodoc
abstract mixin class _$UpdateConsentRequestDtoCopyWith<$Res> implements $UpdateConsentRequestDtoCopyWith<$Res> {
  factory _$UpdateConsentRequestDtoCopyWith(_UpdateConsentRequestDto value, $Res Function(_UpdateConsentRequestDto) _then) = __$UpdateConsentRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String name, bool value
});




}
/// @nodoc
class __$UpdateConsentRequestDtoCopyWithImpl<$Res>
    implements _$UpdateConsentRequestDtoCopyWith<$Res> {
  __$UpdateConsentRequestDtoCopyWithImpl(this._self, this._then);

  final _UpdateConsentRequestDto _self;
  final $Res Function(_UpdateConsentRequestDto) _then;

/// Create a copy of UpdateConsentRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? value = null,}) {
  return _then(_UpdateConsentRequestDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
