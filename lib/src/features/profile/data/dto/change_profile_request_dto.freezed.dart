// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'change_profile_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChangeProfileRequestDto {

 String get type;@JsonKey(includeIfNull: false) String? get name;@JsonKey(name: 'first_name', includeIfNull: false) String? get firstName;@JsonKey(name: 'middle_name', includeIfNull: false) String? get middleName;@JsonKey(includeIfNull: false) String? get email;
/// Create a copy of ChangeProfileRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeProfileRequestDtoCopyWith<ChangeProfileRequestDto> get copyWith => _$ChangeProfileRequestDtoCopyWithImpl<ChangeProfileRequestDto>(this as ChangeProfileRequestDto, _$identity);

  /// Serializes this ChangeProfileRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChangeProfileRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeProfileRequestDto&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.middleName, _this.middleName) || other.middleName == _this.middleName)&&(identical(other.email, _this.email) || other.email == _this.email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChangeProfileRequestDto;
  return Object.hash(runtimeType,_this.type,_this.name,_this.firstName,_this.middleName,_this.email);
}

@override
String toString() {
  final _this = this as ChangeProfileRequestDto;
  return 'ChangeProfileRequestDto(type: ${_this.type}, name: ${_this.name}, firstName: ${_this.firstName}, middleName: ${_this.middleName}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $ChangeProfileRequestDtoCopyWith<$Res>  {
  factory $ChangeProfileRequestDtoCopyWith(ChangeProfileRequestDto value, $Res Function(ChangeProfileRequestDto) _then) = _$ChangeProfileRequestDtoCopyWithImpl;
@useResult
$Res call({
 String type,@JsonKey(includeIfNull: false) String? name,@JsonKey(name: 'first_name', includeIfNull: false) String? firstName,@JsonKey(name: 'middle_name', includeIfNull: false) String? middleName,@JsonKey(includeIfNull: false) String? email
});




}
/// @nodoc
class _$ChangeProfileRequestDtoCopyWithImpl<$Res>
    implements $ChangeProfileRequestDtoCopyWith<$Res> {
  _$ChangeProfileRequestDtoCopyWithImpl(this._self, this._then);

  final ChangeProfileRequestDto _self;
  final $Res Function(ChangeProfileRequestDto) _then;

/// Create a copy of ChangeProfileRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? name = freezed,Object? firstName = freezed,Object? middleName = freezed,Object? email = freezed,}) {
  return _then(ChangeProfileRequestDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,middleName: freezed == middleName ? _self.middleName : middleName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChangeProfileRequestDto].
extension ChangeProfileRequestDtoPatterns on ChangeProfileRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChangeProfileRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChangeProfileRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChangeProfileRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _ChangeProfileRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChangeProfileRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _ChangeProfileRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type, @JsonKey(includeIfNull: false)  String? name, @JsonKey(name: 'first_name', includeIfNull: false)  String? firstName, @JsonKey(name: 'middle_name', includeIfNull: false)  String? middleName, @JsonKey(includeIfNull: false)  String? email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChangeProfileRequestDto() when $default != null:
return $default(_that.type,_that.name,_that.firstName,_that.middleName,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type, @JsonKey(includeIfNull: false)  String? name, @JsonKey(name: 'first_name', includeIfNull: false)  String? firstName, @JsonKey(name: 'middle_name', includeIfNull: false)  String? middleName, @JsonKey(includeIfNull: false)  String? email)  $default,) {final _that = this;
switch (_that) {
case _ChangeProfileRequestDto():
return $default(_that.type,_that.name,_that.firstName,_that.middleName,_that.email);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type, @JsonKey(includeIfNull: false)  String? name, @JsonKey(name: 'first_name', includeIfNull: false)  String? firstName, @JsonKey(name: 'middle_name', includeIfNull: false)  String? middleName, @JsonKey(includeIfNull: false)  String? email)?  $default,) {final _that = this;
switch (_that) {
case _ChangeProfileRequestDto() when $default != null:
return $default(_that.type,_that.name,_that.firstName,_that.middleName,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChangeProfileRequestDto implements ChangeProfileRequestDto {
  const _ChangeProfileRequestDto({required this.type, @JsonKey(includeIfNull: false) this.name, @JsonKey(name: 'first_name', includeIfNull: false) this.firstName, @JsonKey(name: 'middle_name', includeIfNull: false) this.middleName, @JsonKey(includeIfNull: false) this.email});
  factory _ChangeProfileRequestDto.fromJson(Map<String, dynamic> json) => _$ChangeProfileRequestDtoFromJson(json);

@override final  String type;
@override@JsonKey(includeIfNull: false) final  String? name;
@override@JsonKey(name: 'first_name', includeIfNull: false) final  String? firstName;
@override@JsonKey(name: 'middle_name', includeIfNull: false) final  String? middleName;
@override@JsonKey(includeIfNull: false) final  String? email;

/// Create a copy of ChangeProfileRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeProfileRequestDtoCopyWith<_ChangeProfileRequestDto> get copyWith => __$ChangeProfileRequestDtoCopyWithImpl<_ChangeProfileRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChangeProfileRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeProfileRequestDto&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.middleName, middleName) || other.middleName == middleName)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,name,firstName,middleName,email);
}

@override
String toString() {
    return 'ChangeProfileRequestDto(type: $type, name: $name, firstName: $firstName, middleName: $middleName, email: $email)';
}


}

/// @nodoc
abstract mixin class _$ChangeProfileRequestDtoCopyWith<$Res> implements $ChangeProfileRequestDtoCopyWith<$Res> {
  factory _$ChangeProfileRequestDtoCopyWith(_ChangeProfileRequestDto value, $Res Function(_ChangeProfileRequestDto) _then) = __$ChangeProfileRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String type,@JsonKey(includeIfNull: false) String? name,@JsonKey(name: 'first_name', includeIfNull: false) String? firstName,@JsonKey(name: 'middle_name', includeIfNull: false) String? middleName,@JsonKey(includeIfNull: false) String? email
});




}
/// @nodoc
class __$ChangeProfileRequestDtoCopyWithImpl<$Res>
    implements _$ChangeProfileRequestDtoCopyWith<$Res> {
  __$ChangeProfileRequestDtoCopyWithImpl(this._self, this._then);

  final _ChangeProfileRequestDto _self;
  final $Res Function(_ChangeProfileRequestDto) _then;

/// Create a copy of ChangeProfileRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? name = freezed,Object? firstName = freezed,Object? middleName = freezed,Object? email = freezed,}) {
  return _then(_ChangeProfileRequestDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,middleName: freezed == middleName ? _self.middleName : middleName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
