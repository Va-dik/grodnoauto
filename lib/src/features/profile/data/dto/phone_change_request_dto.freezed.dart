// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'phone_change_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PhoneChangeRequestDto {

 String get type;@JsonKey(includeIfNull: false) String? get phone;@JsonKey(includeIfNull: false) String? get code;
/// Create a copy of PhoneChangeRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhoneChangeRequestDtoCopyWith<PhoneChangeRequestDto> get copyWith => _$PhoneChangeRequestDtoCopyWithImpl<PhoneChangeRequestDto>(this as PhoneChangeRequestDto, _$identity);

  /// Serializes this PhoneChangeRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PhoneChangeRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneChangeRequestDto&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.code, _this.code) || other.code == _this.code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PhoneChangeRequestDto;
  return Object.hash(runtimeType,_this.type,_this.phone,_this.code);
}

@override
String toString() {
  final _this = this as PhoneChangeRequestDto;
  return 'PhoneChangeRequestDto(type: ${_this.type}, phone: ${_this.phone}, code: ${_this.code})';
}


}

/// @nodoc
abstract mixin class $PhoneChangeRequestDtoCopyWith<$Res>  {
  factory $PhoneChangeRequestDtoCopyWith(PhoneChangeRequestDto value, $Res Function(PhoneChangeRequestDto) _then) = _$PhoneChangeRequestDtoCopyWithImpl;
@useResult
$Res call({
 String type,@JsonKey(includeIfNull: false) String? phone,@JsonKey(includeIfNull: false) String? code
});




}
/// @nodoc
class _$PhoneChangeRequestDtoCopyWithImpl<$Res>
    implements $PhoneChangeRequestDtoCopyWith<$Res> {
  _$PhoneChangeRequestDtoCopyWithImpl(this._self, this._then);

  final PhoneChangeRequestDto _self;
  final $Res Function(PhoneChangeRequestDto) _then;

/// Create a copy of PhoneChangeRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? phone = freezed,Object? code = freezed,}) {
  return _then(PhoneChangeRequestDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PhoneChangeRequestDto].
extension PhoneChangeRequestDtoPatterns on PhoneChangeRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhoneChangeRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhoneChangeRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhoneChangeRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _PhoneChangeRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhoneChangeRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _PhoneChangeRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type, @JsonKey(includeIfNull: false)  String? phone, @JsonKey(includeIfNull: false)  String? code)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhoneChangeRequestDto() when $default != null:
return $default(_that.type,_that.phone,_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type, @JsonKey(includeIfNull: false)  String? phone, @JsonKey(includeIfNull: false)  String? code)  $default,) {final _that = this;
switch (_that) {
case _PhoneChangeRequestDto():
return $default(_that.type,_that.phone,_that.code);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type, @JsonKey(includeIfNull: false)  String? phone, @JsonKey(includeIfNull: false)  String? code)?  $default,) {final _that = this;
switch (_that) {
case _PhoneChangeRequestDto() when $default != null:
return $default(_that.type,_that.phone,_that.code);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhoneChangeRequestDto implements PhoneChangeRequestDto {
  const _PhoneChangeRequestDto({required this.type, @JsonKey(includeIfNull: false) this.phone, @JsonKey(includeIfNull: false) this.code});
  factory _PhoneChangeRequestDto.fromJson(Map<String, dynamic> json) => _$PhoneChangeRequestDtoFromJson(json);

@override final  String type;
@override@JsonKey(includeIfNull: false) final  String? phone;
@override@JsonKey(includeIfNull: false) final  String? code;

/// Create a copy of PhoneChangeRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhoneChangeRequestDtoCopyWith<_PhoneChangeRequestDto> get copyWith => __$PhoneChangeRequestDtoCopyWithImpl<_PhoneChangeRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhoneChangeRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhoneChangeRequestDto&&(identical(other.type, type) || other.type == type)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.code, code) || other.code == code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,phone,code);
}

@override
String toString() {
    return 'PhoneChangeRequestDto(type: $type, phone: $phone, code: $code)';
}


}

/// @nodoc
abstract mixin class _$PhoneChangeRequestDtoCopyWith<$Res> implements $PhoneChangeRequestDtoCopyWith<$Res> {
  factory _$PhoneChangeRequestDtoCopyWith(_PhoneChangeRequestDto value, $Res Function(_PhoneChangeRequestDto) _then) = __$PhoneChangeRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String type,@JsonKey(includeIfNull: false) String? phone,@JsonKey(includeIfNull: false) String? code
});




}
/// @nodoc
class __$PhoneChangeRequestDtoCopyWithImpl<$Res>
    implements _$PhoneChangeRequestDtoCopyWith<$Res> {
  __$PhoneChangeRequestDtoCopyWithImpl(this._self, this._then);

  final _PhoneChangeRequestDto _self;
  final $Res Function(_PhoneChangeRequestDto) _then;

/// Create a copy of PhoneChangeRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? phone = freezed,Object? code = freezed,}) {
  return _then(_PhoneChangeRequestDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
