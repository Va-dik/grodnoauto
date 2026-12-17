// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuthResponseDto {

 String? get status; String? get token; UserDto? get user; AuthorisationDto? get authorisation;
/// Create a copy of AuthResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthResponseDtoCopyWith<AuthResponseDto> get copyWith => _$AuthResponseDtoCopyWithImpl<AuthResponseDto>(this as AuthResponseDto, _$identity);

  /// Serializes this AuthResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthResponseDto&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.user, _this.user) || other.user == _this.user)&&(identical(other.authorisation, _this.authorisation) || other.authorisation == _this.authorisation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthResponseDto;
  return Object.hash(runtimeType,_this.status,_this.token,_this.user,_this.authorisation);
}

@override
String toString() {
  final _this = this as AuthResponseDto;
  return 'AuthResponseDto(status: ${_this.status}, token: ${_this.token}, user: ${_this.user}, authorisation: ${_this.authorisation})';
}


}

/// @nodoc
abstract mixin class $AuthResponseDtoCopyWith<$Res>  {
  factory $AuthResponseDtoCopyWith(AuthResponseDto value, $Res Function(AuthResponseDto) _then) = _$AuthResponseDtoCopyWithImpl;
@useResult
$Res call({
 String? status, String? token, UserDto? user, AuthorisationDto? authorisation
});


$UserDtoCopyWith<$Res>? get user;$AuthorisationDtoCopyWith<$Res>? get authorisation;

}
/// @nodoc
class _$AuthResponseDtoCopyWithImpl<$Res>
    implements $AuthResponseDtoCopyWith<$Res> {
  _$AuthResponseDtoCopyWithImpl(this._self, this._then);

  final AuthResponseDto _self;
  final $Res Function(AuthResponseDto) _then;

/// Create a copy of AuthResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = freezed,Object? token = freezed,Object? user = freezed,Object? authorisation = freezed,}) {
  return _then(AuthResponseDto(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserDto?,authorisation: freezed == authorisation ? _self.authorisation : authorisation // ignore: cast_nullable_to_non_nullable
as AuthorisationDto?,
  ));
}
/// Create a copy of AuthResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserDtoCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserDtoCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AuthResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthorisationDtoCopyWith<$Res>? get authorisation {
    if (_self.authorisation == null) {
    return null;
  }

  return $AuthorisationDtoCopyWith<$Res>(_self.authorisation!, (value) {
    return _then(_self.copyWith(authorisation: value));
  });
}
}


/// Adds pattern-matching-related methods to [AuthResponseDto].
extension AuthResponseDtoPatterns on AuthResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AuthResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AuthResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? status,  String? token,  UserDto? user,  AuthorisationDto? authorisation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthResponseDto() when $default != null:
return $default(_that.status,_that.token,_that.user,_that.authorisation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? status,  String? token,  UserDto? user,  AuthorisationDto? authorisation)  $default,) {final _that = this;
switch (_that) {
case _AuthResponseDto():
return $default(_that.status,_that.token,_that.user,_that.authorisation);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? status,  String? token,  UserDto? user,  AuthorisationDto? authorisation)?  $default,) {final _that = this;
switch (_that) {
case _AuthResponseDto() when $default != null:
return $default(_that.status,_that.token,_that.user,_that.authorisation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthResponseDto implements AuthResponseDto {
  const _AuthResponseDto({this.status, this.token, this.user, this.authorisation});
  factory _AuthResponseDto.fromJson(Map<String, dynamic> json) => _$AuthResponseDtoFromJson(json);

@override final  String? status;
@override final  String? token;
@override final  UserDto? user;
@override final  AuthorisationDto? authorisation;

/// Create a copy of AuthResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthResponseDtoCopyWith<_AuthResponseDto> get copyWith => __$AuthResponseDtoCopyWithImpl<_AuthResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthResponseDto&&(identical(other.status, status) || other.status == status)&&(identical(other.token, token) || other.token == token)&&(identical(other.user, user) || other.user == user)&&(identical(other.authorisation, authorisation) || other.authorisation == authorisation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,token,user,authorisation);
}

@override
String toString() {
    return 'AuthResponseDto(status: $status, token: $token, user: $user, authorisation: $authorisation)';
}


}

/// @nodoc
abstract mixin class _$AuthResponseDtoCopyWith<$Res> implements $AuthResponseDtoCopyWith<$Res> {
  factory _$AuthResponseDtoCopyWith(_AuthResponseDto value, $Res Function(_AuthResponseDto) _then) = __$AuthResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String? status, String? token, UserDto? user, AuthorisationDto? authorisation
});


@override $UserDtoCopyWith<$Res>? get user;@override $AuthorisationDtoCopyWith<$Res>? get authorisation;

}
/// @nodoc
class __$AuthResponseDtoCopyWithImpl<$Res>
    implements _$AuthResponseDtoCopyWith<$Res> {
  __$AuthResponseDtoCopyWithImpl(this._self, this._then);

  final _AuthResponseDto _self;
  final $Res Function(_AuthResponseDto) _then;

/// Create a copy of AuthResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? token = freezed,Object? user = freezed,Object? authorisation = freezed,}) {
  return _then(_AuthResponseDto(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserDto?,authorisation: freezed == authorisation ? _self.authorisation : authorisation // ignore: cast_nullable_to_non_nullable
as AuthorisationDto?,
  ));
}

/// Create a copy of AuthResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserDtoCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserDtoCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AuthResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthorisationDtoCopyWith<$Res>? get authorisation {
    if (_self.authorisation == null) {
    return null;
  }

  return $AuthorisationDtoCopyWith<$Res>(_self.authorisation!, (value) {
    return _then(_self.copyWith(authorisation: value));
  });
}
}


/// @nodoc
mixin _$AuthorisationDto {

 String? get token; String? get type;
/// Create a copy of AuthorisationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthorisationDtoCopyWith<AuthorisationDto> get copyWith => _$AuthorisationDtoCopyWithImpl<AuthorisationDto>(this as AuthorisationDto, _$identity);

  /// Serializes this AuthorisationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AuthorisationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthorisationDto&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.type, _this.type) || other.type == _this.type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AuthorisationDto;
  return Object.hash(runtimeType,_this.token,_this.type);
}

@override
String toString() {
  final _this = this as AuthorisationDto;
  return 'AuthorisationDto(token: ${_this.token}, type: ${_this.type})';
}


}

/// @nodoc
abstract mixin class $AuthorisationDtoCopyWith<$Res>  {
  factory $AuthorisationDtoCopyWith(AuthorisationDto value, $Res Function(AuthorisationDto) _then) = _$AuthorisationDtoCopyWithImpl;
@useResult
$Res call({
 String? token, String? type
});




}
/// @nodoc
class _$AuthorisationDtoCopyWithImpl<$Res>
    implements $AuthorisationDtoCopyWith<$Res> {
  _$AuthorisationDtoCopyWithImpl(this._self, this._then);

  final AuthorisationDto _self;
  final $Res Function(AuthorisationDto) _then;

/// Create a copy of AuthorisationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = freezed,Object? type = freezed,}) {
  return _then(AuthorisationDto(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthorisationDto].
extension AuthorisationDtoPatterns on AuthorisationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthorisationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthorisationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthorisationDto value)  $default,){
final _that = this;
switch (_that) {
case _AuthorisationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthorisationDto value)?  $default,){
final _that = this;
switch (_that) {
case _AuthorisationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? token,  String? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthorisationDto() when $default != null:
return $default(_that.token,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? token,  String? type)  $default,) {final _that = this;
switch (_that) {
case _AuthorisationDto():
return $default(_that.token,_that.type);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? token,  String? type)?  $default,) {final _that = this;
switch (_that) {
case _AuthorisationDto() when $default != null:
return $default(_that.token,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthorisationDto implements AuthorisationDto {
  const _AuthorisationDto({this.token, this.type});
  factory _AuthorisationDto.fromJson(Map<String, dynamic> json) => _$AuthorisationDtoFromJson(json);

@override final  String? token;
@override final  String? type;

/// Create a copy of AuthorisationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthorisationDtoCopyWith<_AuthorisationDto> get copyWith => __$AuthorisationDtoCopyWithImpl<_AuthorisationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthorisationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthorisationDto&&(identical(other.token, token) || other.token == token)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,token,type);
}

@override
String toString() {
    return 'AuthorisationDto(token: $token, type: $type)';
}


}

/// @nodoc
abstract mixin class _$AuthorisationDtoCopyWith<$Res> implements $AuthorisationDtoCopyWith<$Res> {
  factory _$AuthorisationDtoCopyWith(_AuthorisationDto value, $Res Function(_AuthorisationDto) _then) = __$AuthorisationDtoCopyWithImpl;
@override @useResult
$Res call({
 String? token, String? type
});




}
/// @nodoc
class __$AuthorisationDtoCopyWithImpl<$Res>
    implements _$AuthorisationDtoCopyWith<$Res> {
  __$AuthorisationDtoCopyWithImpl(this._self, this._then);

  final _AuthorisationDto _self;
  final $Res Function(_AuthorisationDto) _then;

/// Create a copy of AuthorisationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = freezed,Object? type = freezed,}) {
  return _then(_AuthorisationDto(
token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
