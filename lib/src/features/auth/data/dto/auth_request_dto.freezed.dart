// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginRequestDto {

 String get phone;
/// Create a copy of LoginRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginRequestDtoCopyWith<LoginRequestDto> get copyWith => _$LoginRequestDtoCopyWithImpl<LoginRequestDto>(this as LoginRequestDto, _$identity);

  /// Serializes this LoginRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LoginRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginRequestDto&&(identical(other.phone, _this.phone) || other.phone == _this.phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LoginRequestDto;
  return Object.hash(runtimeType,_this.phone);
}

@override
String toString() {
  final _this = this as LoginRequestDto;
  return 'LoginRequestDto(phone: ${_this.phone})';
}


}

/// @nodoc
abstract mixin class $LoginRequestDtoCopyWith<$Res>  {
  factory $LoginRequestDtoCopyWith(LoginRequestDto value, $Res Function(LoginRequestDto) _then) = _$LoginRequestDtoCopyWithImpl;
@useResult
$Res call({
 String phone
});




}
/// @nodoc
class _$LoginRequestDtoCopyWithImpl<$Res>
    implements $LoginRequestDtoCopyWith<$Res> {
  _$LoginRequestDtoCopyWithImpl(this._self, this._then);

  final LoginRequestDto _self;
  final $Res Function(LoginRequestDto) _then;

/// Create a copy of LoginRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phone = null,}) {
  return _then(LoginRequestDto(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginRequestDto].
extension LoginRequestDtoPatterns on LoginRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _LoginRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _LoginRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String phone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginRequestDto() when $default != null:
return $default(_that.phone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String phone)  $default,) {final _that = this;
switch (_that) {
case _LoginRequestDto():
return $default(_that.phone);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String phone)?  $default,) {final _that = this;
switch (_that) {
case _LoginRequestDto() when $default != null:
return $default(_that.phone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoginRequestDto implements LoginRequestDto {
  const _LoginRequestDto({required this.phone});
  factory _LoginRequestDto.fromJson(Map<String, dynamic> json) => _$LoginRequestDtoFromJson(json);

@override final  String phone;

/// Create a copy of LoginRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginRequestDtoCopyWith<_LoginRequestDto> get copyWith => __$LoginRequestDtoCopyWithImpl<_LoginRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoginRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginRequestDto&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,phone);
}

@override
String toString() {
    return 'LoginRequestDto(phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$LoginRequestDtoCopyWith<$Res> implements $LoginRequestDtoCopyWith<$Res> {
  factory _$LoginRequestDtoCopyWith(_LoginRequestDto value, $Res Function(_LoginRequestDto) _then) = __$LoginRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String phone
});




}
/// @nodoc
class __$LoginRequestDtoCopyWithImpl<$Res>
    implements _$LoginRequestDtoCopyWith<$Res> {
  __$LoginRequestDtoCopyWithImpl(this._self, this._then);

  final _LoginRequestDto _self;
  final $Res Function(_LoginRequestDto) _then;

/// Create a copy of LoginRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phone = null,}) {
  return _then(_LoginRequestDto(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RegisterRequestDto {

 String get phone; String get lastName; String get firstName; String? get middleName; String? get birthDate; String? get email; bool? get consent1; bool? get consent2; bool? get consent3;
/// Create a copy of RegisterRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterRequestDtoCopyWith<RegisterRequestDto> get copyWith => _$RegisterRequestDtoCopyWithImpl<RegisterRequestDto>(this as RegisterRequestDto, _$identity);

  /// Serializes this RegisterRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RegisterRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterRequestDto&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.middleName, _this.middleName) || other.middleName == _this.middleName)&&(identical(other.birthDate, _this.birthDate) || other.birthDate == _this.birthDate)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.consent1, _this.consent1) || other.consent1 == _this.consent1)&&(identical(other.consent2, _this.consent2) || other.consent2 == _this.consent2)&&(identical(other.consent3, _this.consent3) || other.consent3 == _this.consent3));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RegisterRequestDto;
  return Object.hash(runtimeType,_this.phone,_this.lastName,_this.firstName,_this.middleName,_this.birthDate,_this.email,_this.consent1,_this.consent2,_this.consent3);
}

@override
String toString() {
  final _this = this as RegisterRequestDto;
  return 'RegisterRequestDto(phone: ${_this.phone}, lastName: ${_this.lastName}, firstName: ${_this.firstName}, middleName: ${_this.middleName}, birthDate: ${_this.birthDate}, email: ${_this.email}, consent1: ${_this.consent1}, consent2: ${_this.consent2}, consent3: ${_this.consent3})';
}


}

/// @nodoc
abstract mixin class $RegisterRequestDtoCopyWith<$Res>  {
  factory $RegisterRequestDtoCopyWith(RegisterRequestDto value, $Res Function(RegisterRequestDto) _then) = _$RegisterRequestDtoCopyWithImpl;
@useResult
$Res call({
 String phone, String lastName, String firstName, String? middleName, String? birthDate, String? email, bool? consent1, bool? consent2, bool? consent3
});




}
/// @nodoc
class _$RegisterRequestDtoCopyWithImpl<$Res>
    implements $RegisterRequestDtoCopyWith<$Res> {
  _$RegisterRequestDtoCopyWithImpl(this._self, this._then);

  final RegisterRequestDto _self;
  final $Res Function(RegisterRequestDto) _then;

/// Create a copy of RegisterRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phone = null,Object? lastName = null,Object? firstName = null,Object? middleName = freezed,Object? birthDate = freezed,Object? email = freezed,Object? consent1 = freezed,Object? consent2 = freezed,Object? consent3 = freezed,}) {
  return _then(RegisterRequestDto(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,middleName: freezed == middleName ? _self.middleName : middleName // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,consent1: freezed == consent1 ? _self.consent1 : consent1 // ignore: cast_nullable_to_non_nullable
as bool?,consent2: freezed == consent2 ? _self.consent2 : consent2 // ignore: cast_nullable_to_non_nullable
as bool?,consent3: freezed == consent3 ? _self.consent3 : consent3 // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [RegisterRequestDto].
extension RegisterRequestDtoPatterns on RegisterRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegisterRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegisterRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegisterRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _RegisterRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegisterRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _RegisterRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String phone,  String lastName,  String firstName,  String? middleName,  String? birthDate,  String? email,  bool? consent1,  bool? consent2,  bool? consent3)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegisterRequestDto() when $default != null:
return $default(_that.phone,_that.lastName,_that.firstName,_that.middleName,_that.birthDate,_that.email,_that.consent1,_that.consent2,_that.consent3);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String phone,  String lastName,  String firstName,  String? middleName,  String? birthDate,  String? email,  bool? consent1,  bool? consent2,  bool? consent3)  $default,) {final _that = this;
switch (_that) {
case _RegisterRequestDto():
return $default(_that.phone,_that.lastName,_that.firstName,_that.middleName,_that.birthDate,_that.email,_that.consent1,_that.consent2,_that.consent3);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String phone,  String lastName,  String firstName,  String? middleName,  String? birthDate,  String? email,  bool? consent1,  bool? consent2,  bool? consent3)?  $default,) {final _that = this;
switch (_that) {
case _RegisterRequestDto() when $default != null:
return $default(_that.phone,_that.lastName,_that.firstName,_that.middleName,_that.birthDate,_that.email,_that.consent1,_that.consent2,_that.consent3);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RegisterRequestDto implements RegisterRequestDto {
  const _RegisterRequestDto({required this.phone, required this.lastName, required this.firstName, this.middleName, this.birthDate, this.email, this.consent1, this.consent2, this.consent3});
  factory _RegisterRequestDto.fromJson(Map<String, dynamic> json) => _$RegisterRequestDtoFromJson(json);

@override final  String phone;
@override final  String lastName;
@override final  String firstName;
@override final  String? middleName;
@override final  String? birthDate;
@override final  String? email;
@override final  bool? consent1;
@override final  bool? consent2;
@override final  bool? consent3;

/// Create a copy of RegisterRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterRequestDtoCopyWith<_RegisterRequestDto> get copyWith => __$RegisterRequestDtoCopyWithImpl<_RegisterRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RegisterRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterRequestDto&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.middleName, middleName) || other.middleName == middleName)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.email, email) || other.email == email)&&(identical(other.consent1, consent1) || other.consent1 == consent1)&&(identical(other.consent2, consent2) || other.consent2 == consent2)&&(identical(other.consent3, consent3) || other.consent3 == consent3));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,phone,lastName,firstName,middleName,birthDate,email,consent1,consent2,consent3);
}

@override
String toString() {
    return 'RegisterRequestDto(phone: $phone, lastName: $lastName, firstName: $firstName, middleName: $middleName, birthDate: $birthDate, email: $email, consent1: $consent1, consent2: $consent2, consent3: $consent3)';
}


}

/// @nodoc
abstract mixin class _$RegisterRequestDtoCopyWith<$Res> implements $RegisterRequestDtoCopyWith<$Res> {
  factory _$RegisterRequestDtoCopyWith(_RegisterRequestDto value, $Res Function(_RegisterRequestDto) _then) = __$RegisterRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String phone, String lastName, String firstName, String? middleName, String? birthDate, String? email, bool? consent1, bool? consent2, bool? consent3
});




}
/// @nodoc
class __$RegisterRequestDtoCopyWithImpl<$Res>
    implements _$RegisterRequestDtoCopyWith<$Res> {
  __$RegisterRequestDtoCopyWithImpl(this._self, this._then);

  final _RegisterRequestDto _self;
  final $Res Function(_RegisterRequestDto) _then;

/// Create a copy of RegisterRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phone = null,Object? lastName = null,Object? firstName = null,Object? middleName = freezed,Object? birthDate = freezed,Object? email = freezed,Object? consent1 = freezed,Object? consent2 = freezed,Object? consent3 = freezed,}) {
  return _then(_RegisterRequestDto(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,middleName: freezed == middleName ? _self.middleName : middleName // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,consent1: freezed == consent1 ? _self.consent1 : consent1 // ignore: cast_nullable_to_non_nullable
as bool?,consent2: freezed == consent2 ? _self.consent2 : consent2 // ignore: cast_nullable_to_non_nullable
as bool?,consent3: freezed == consent3 ? _self.consent3 : consent3 // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$VerifyCodeRequestDto {

 String get phone; String get code;
/// Create a copy of VerifyCodeRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerifyCodeRequestDtoCopyWith<VerifyCodeRequestDto> get copyWith => _$VerifyCodeRequestDtoCopyWithImpl<VerifyCodeRequestDto>(this as VerifyCodeRequestDto, _$identity);

  /// Serializes this VerifyCodeRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VerifyCodeRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerifyCodeRequestDto&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.code, _this.code) || other.code == _this.code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VerifyCodeRequestDto;
  return Object.hash(runtimeType,_this.phone,_this.code);
}

@override
String toString() {
  final _this = this as VerifyCodeRequestDto;
  return 'VerifyCodeRequestDto(phone: ${_this.phone}, code: ${_this.code})';
}


}

/// @nodoc
abstract mixin class $VerifyCodeRequestDtoCopyWith<$Res>  {
  factory $VerifyCodeRequestDtoCopyWith(VerifyCodeRequestDto value, $Res Function(VerifyCodeRequestDto) _then) = _$VerifyCodeRequestDtoCopyWithImpl;
@useResult
$Res call({
 String phone, String code
});




}
/// @nodoc
class _$VerifyCodeRequestDtoCopyWithImpl<$Res>
    implements $VerifyCodeRequestDtoCopyWith<$Res> {
  _$VerifyCodeRequestDtoCopyWithImpl(this._self, this._then);

  final VerifyCodeRequestDto _self;
  final $Res Function(VerifyCodeRequestDto) _then;

/// Create a copy of VerifyCodeRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phone = null,Object? code = null,}) {
  return _then(VerifyCodeRequestDto(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VerifyCodeRequestDto].
extension VerifyCodeRequestDtoPatterns on VerifyCodeRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerifyCodeRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerifyCodeRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerifyCodeRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _VerifyCodeRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerifyCodeRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _VerifyCodeRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String phone,  String code)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VerifyCodeRequestDto() when $default != null:
return $default(_that.phone,_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String phone,  String code)  $default,) {final _that = this;
switch (_that) {
case _VerifyCodeRequestDto():
return $default(_that.phone,_that.code);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String phone,  String code)?  $default,) {final _that = this;
switch (_that) {
case _VerifyCodeRequestDto() when $default != null:
return $default(_that.phone,_that.code);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VerifyCodeRequestDto implements VerifyCodeRequestDto {
  const _VerifyCodeRequestDto({required this.phone, required this.code});
  factory _VerifyCodeRequestDto.fromJson(Map<String, dynamic> json) => _$VerifyCodeRequestDtoFromJson(json);

@override final  String phone;
@override final  String code;

/// Create a copy of VerifyCodeRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyCodeRequestDtoCopyWith<_VerifyCodeRequestDto> get copyWith => __$VerifyCodeRequestDtoCopyWithImpl<_VerifyCodeRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VerifyCodeRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyCodeRequestDto&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.code, code) || other.code == code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,phone,code);
}

@override
String toString() {
    return 'VerifyCodeRequestDto(phone: $phone, code: $code)';
}


}

/// @nodoc
abstract mixin class _$VerifyCodeRequestDtoCopyWith<$Res> implements $VerifyCodeRequestDtoCopyWith<$Res> {
  factory _$VerifyCodeRequestDtoCopyWith(_VerifyCodeRequestDto value, $Res Function(_VerifyCodeRequestDto) _then) = __$VerifyCodeRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String phone, String code
});




}
/// @nodoc
class __$VerifyCodeRequestDtoCopyWithImpl<$Res>
    implements _$VerifyCodeRequestDtoCopyWith<$Res> {
  __$VerifyCodeRequestDtoCopyWithImpl(this._self, this._then);

  final _VerifyCodeRequestDto _self;
  final $Res Function(_VerifyCodeRequestDto) _then;

/// Create a copy of VerifyCodeRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phone = null,Object? code = null,}) {
  return _then(_VerifyCodeRequestDto(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ResendCodeRequestDto {

 String get type; String get phone;
/// Create a copy of ResendCodeRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResendCodeRequestDtoCopyWith<ResendCodeRequestDto> get copyWith => _$ResendCodeRequestDtoCopyWithImpl<ResendCodeRequestDto>(this as ResendCodeRequestDto, _$identity);

  /// Serializes this ResendCodeRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ResendCodeRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResendCodeRequestDto&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.phone, _this.phone) || other.phone == _this.phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ResendCodeRequestDto;
  return Object.hash(runtimeType,_this.type,_this.phone);
}

@override
String toString() {
  final _this = this as ResendCodeRequestDto;
  return 'ResendCodeRequestDto(type: ${_this.type}, phone: ${_this.phone})';
}


}

/// @nodoc
abstract mixin class $ResendCodeRequestDtoCopyWith<$Res>  {
  factory $ResendCodeRequestDtoCopyWith(ResendCodeRequestDto value, $Res Function(ResendCodeRequestDto) _then) = _$ResendCodeRequestDtoCopyWithImpl;
@useResult
$Res call({
 String type, String phone
});




}
/// @nodoc
class _$ResendCodeRequestDtoCopyWithImpl<$Res>
    implements $ResendCodeRequestDtoCopyWith<$Res> {
  _$ResendCodeRequestDtoCopyWithImpl(this._self, this._then);

  final ResendCodeRequestDto _self;
  final $Res Function(ResendCodeRequestDto) _then;

/// Create a copy of ResendCodeRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? phone = null,}) {
  return _then(ResendCodeRequestDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ResendCodeRequestDto].
extension ResendCodeRequestDtoPatterns on ResendCodeRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResendCodeRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResendCodeRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResendCodeRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _ResendCodeRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResendCodeRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _ResendCodeRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String phone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResendCodeRequestDto() when $default != null:
return $default(_that.type,_that.phone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String phone)  $default,) {final _that = this;
switch (_that) {
case _ResendCodeRequestDto():
return $default(_that.type,_that.phone);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String phone)?  $default,) {final _that = this;
switch (_that) {
case _ResendCodeRequestDto() when $default != null:
return $default(_that.type,_that.phone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResendCodeRequestDto implements ResendCodeRequestDto {
  const _ResendCodeRequestDto({required this.type, required this.phone});
  factory _ResendCodeRequestDto.fromJson(Map<String, dynamic> json) => _$ResendCodeRequestDtoFromJson(json);

@override final  String type;
@override final  String phone;

/// Create a copy of ResendCodeRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResendCodeRequestDtoCopyWith<_ResendCodeRequestDto> get copyWith => __$ResendCodeRequestDtoCopyWithImpl<_ResendCodeRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResendCodeRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResendCodeRequestDto&&(identical(other.type, type) || other.type == type)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,phone);
}

@override
String toString() {
    return 'ResendCodeRequestDto(type: $type, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$ResendCodeRequestDtoCopyWith<$Res> implements $ResendCodeRequestDtoCopyWith<$Res> {
  factory _$ResendCodeRequestDtoCopyWith(_ResendCodeRequestDto value, $Res Function(_ResendCodeRequestDto) _then) = __$ResendCodeRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String type, String phone
});




}
/// @nodoc
class __$ResendCodeRequestDtoCopyWithImpl<$Res>
    implements _$ResendCodeRequestDtoCopyWith<$Res> {
  __$ResendCodeRequestDtoCopyWithImpl(this._self, this._then);

  final _ResendCodeRequestDto _self;
  final $Res Function(_ResendCodeRequestDto) _then;

/// Create a copy of ResendCodeRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? phone = null,}) {
  return _then(_ResendCodeRequestDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
