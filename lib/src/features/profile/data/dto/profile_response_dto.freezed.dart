// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileResponseDto {

 bool? get success; ProfileDataDto? get data;
/// Create a copy of ProfileResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileResponseDtoCopyWith<ProfileResponseDto> get copyWith => _$ProfileResponseDtoCopyWithImpl<ProfileResponseDto>(this as ProfileResponseDto, _$identity);

  /// Serializes this ProfileResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProfileResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileResponseDto&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfileResponseDto;
  return Object.hash(runtimeType,_this.success,_this.data);
}

@override
String toString() {
  final _this = this as ProfileResponseDto;
  return 'ProfileResponseDto(success: ${_this.success}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $ProfileResponseDtoCopyWith<$Res>  {
  factory $ProfileResponseDtoCopyWith(ProfileResponseDto value, $Res Function(ProfileResponseDto) _then) = _$ProfileResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool? success, ProfileDataDto? data
});


$ProfileDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$ProfileResponseDtoCopyWithImpl<$Res>
    implements $ProfileResponseDtoCopyWith<$Res> {
  _$ProfileResponseDtoCopyWithImpl(this._self, this._then);

  final ProfileResponseDto _self;
  final $Res Function(ProfileResponseDto) _then;

/// Create a copy of ProfileResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? data = freezed,}) {
  return _then(ProfileResponseDto(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ProfileDataDto?,
  ));
}
/// Create a copy of ProfileResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $ProfileDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProfileResponseDto].
extension ProfileResponseDtoPatterns on ProfileResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ProfileResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  ProfileDataDto? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileResponseDto() when $default != null:
return $default(_that.success,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  ProfileDataDto? data)  $default,) {final _that = this;
switch (_that) {
case _ProfileResponseDto():
return $default(_that.success,_that.data);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  ProfileDataDto? data)?  $default,) {final _that = this;
switch (_that) {
case _ProfileResponseDto() when $default != null:
return $default(_that.success,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileResponseDto implements ProfileResponseDto {
  const _ProfileResponseDto({this.success, this.data});
  factory _ProfileResponseDto.fromJson(Map<String, dynamic> json) => _$ProfileResponseDtoFromJson(json);

@override final  bool? success;
@override final  ProfileDataDto? data;

/// Create a copy of ProfileResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileResponseDtoCopyWith<_ProfileResponseDto> get copyWith => __$ProfileResponseDtoCopyWithImpl<_ProfileResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,data);
}

@override
String toString() {
    return 'ProfileResponseDto(success: $success, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ProfileResponseDtoCopyWith<$Res> implements $ProfileResponseDtoCopyWith<$Res> {
  factory _$ProfileResponseDtoCopyWith(_ProfileResponseDto value, $Res Function(_ProfileResponseDto) _then) = __$ProfileResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool? success, ProfileDataDto? data
});


@override $ProfileDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$ProfileResponseDtoCopyWithImpl<$Res>
    implements _$ProfileResponseDtoCopyWith<$Res> {
  __$ProfileResponseDtoCopyWithImpl(this._self, this._then);

  final _ProfileResponseDto _self;
  final $Res Function(_ProfileResponseDto) _then;

/// Create a copy of ProfileResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? data = freezed,}) {
  return _then(_ProfileResponseDto(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ProfileDataDto?,
  ));
}

/// Create a copy of ProfileResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $ProfileDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$ProfileDataDto {

 ProfileDto? get user; ProfileCountsDto? get counts;
/// Create a copy of ProfileDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileDataDtoCopyWith<ProfileDataDto> get copyWith => _$ProfileDataDtoCopyWithImpl<ProfileDataDto>(this as ProfileDataDto, _$identity);

  /// Serializes this ProfileDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProfileDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileDataDto&&(identical(other.user, _this.user) || other.user == _this.user)&&(identical(other.counts, _this.counts) || other.counts == _this.counts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfileDataDto;
  return Object.hash(runtimeType,_this.user,_this.counts);
}

@override
String toString() {
  final _this = this as ProfileDataDto;
  return 'ProfileDataDto(user: ${_this.user}, counts: ${_this.counts})';
}


}

/// @nodoc
abstract mixin class $ProfileDataDtoCopyWith<$Res>  {
  factory $ProfileDataDtoCopyWith(ProfileDataDto value, $Res Function(ProfileDataDto) _then) = _$ProfileDataDtoCopyWithImpl;
@useResult
$Res call({
 ProfileDto? user, ProfileCountsDto? counts
});


$ProfileDtoCopyWith<$Res>? get user;$ProfileCountsDtoCopyWith<$Res>? get counts;

}
/// @nodoc
class _$ProfileDataDtoCopyWithImpl<$Res>
    implements $ProfileDataDtoCopyWith<$Res> {
  _$ProfileDataDtoCopyWithImpl(this._self, this._then);

  final ProfileDataDto _self;
  final $Res Function(ProfileDataDto) _then;

/// Create a copy of ProfileDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = freezed,Object? counts = freezed,}) {
  return _then(ProfileDataDto(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as ProfileDto?,counts: freezed == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as ProfileCountsDto?,
  ));
}
/// Create a copy of ProfileDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileDtoCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $ProfileDtoCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of ProfileDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCountsDtoCopyWith<$Res>? get counts {
    if (_self.counts == null) {
    return null;
  }

  return $ProfileCountsDtoCopyWith<$Res>(_self.counts!, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProfileDataDto].
extension ProfileDataDtoPatterns on ProfileDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileDataDto value)  $default,){
final _that = this;
switch (_that) {
case _ProfileDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProfileDto? user,  ProfileCountsDto? counts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileDataDto() when $default != null:
return $default(_that.user,_that.counts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProfileDto? user,  ProfileCountsDto? counts)  $default,) {final _that = this;
switch (_that) {
case _ProfileDataDto():
return $default(_that.user,_that.counts);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProfileDto? user,  ProfileCountsDto? counts)?  $default,) {final _that = this;
switch (_that) {
case _ProfileDataDto() when $default != null:
return $default(_that.user,_that.counts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileDataDto implements ProfileDataDto {
  const _ProfileDataDto({this.user, this.counts});
  factory _ProfileDataDto.fromJson(Map<String, dynamic> json) => _$ProfileDataDtoFromJson(json);

@override final  ProfileDto? user;
@override final  ProfileCountsDto? counts;

/// Create a copy of ProfileDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileDataDtoCopyWith<_ProfileDataDto> get copyWith => __$ProfileDataDtoCopyWithImpl<_ProfileDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileDataDto&&(identical(other.user, user) || other.user == user)&&(identical(other.counts, counts) || other.counts == counts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,user,counts);
}

@override
String toString() {
    return 'ProfileDataDto(user: $user, counts: $counts)';
}


}

/// @nodoc
abstract mixin class _$ProfileDataDtoCopyWith<$Res> implements $ProfileDataDtoCopyWith<$Res> {
  factory _$ProfileDataDtoCopyWith(_ProfileDataDto value, $Res Function(_ProfileDataDto) _then) = __$ProfileDataDtoCopyWithImpl;
@override @useResult
$Res call({
 ProfileDto? user, ProfileCountsDto? counts
});


@override $ProfileDtoCopyWith<$Res>? get user;@override $ProfileCountsDtoCopyWith<$Res>? get counts;

}
/// @nodoc
class __$ProfileDataDtoCopyWithImpl<$Res>
    implements _$ProfileDataDtoCopyWith<$Res> {
  __$ProfileDataDtoCopyWithImpl(this._self, this._then);

  final _ProfileDataDto _self;
  final $Res Function(_ProfileDataDto) _then;

/// Create a copy of ProfileDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = freezed,Object? counts = freezed,}) {
  return _then(_ProfileDataDto(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as ProfileDto?,counts: freezed == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as ProfileCountsDto?,
  ));
}

/// Create a copy of ProfileDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileDtoCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $ProfileDtoCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of ProfileDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCountsDtoCopyWith<$Res>? get counts {
    if (_self.counts == null) {
    return null;
  }

  return $ProfileCountsDtoCopyWith<$Res>(_self.counts!, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}


/// @nodoc
mixin _$ProfileActionResponseDto {

 bool? get success; String? get message; ProfileActionDataDto? get data;
/// Create a copy of ProfileActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileActionResponseDtoCopyWith<ProfileActionResponseDto> get copyWith => _$ProfileActionResponseDtoCopyWithImpl<ProfileActionResponseDto>(this as ProfileActionResponseDto, _$identity);

  /// Serializes this ProfileActionResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProfileActionResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileActionResponseDto&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfileActionResponseDto;
  return Object.hash(runtimeType,_this.success,_this.message,_this.data);
}

@override
String toString() {
  final _this = this as ProfileActionResponseDto;
  return 'ProfileActionResponseDto(success: ${_this.success}, message: ${_this.message}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $ProfileActionResponseDtoCopyWith<$Res>  {
  factory $ProfileActionResponseDtoCopyWith(ProfileActionResponseDto value, $Res Function(ProfileActionResponseDto) _then) = _$ProfileActionResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool? success, String? message, ProfileActionDataDto? data
});


$ProfileActionDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$ProfileActionResponseDtoCopyWithImpl<$Res>
    implements $ProfileActionResponseDtoCopyWith<$Res> {
  _$ProfileActionResponseDtoCopyWithImpl(this._self, this._then);

  final ProfileActionResponseDto _self;
  final $Res Function(ProfileActionResponseDto) _then;

/// Create a copy of ProfileActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(ProfileActionResponseDto(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ProfileActionDataDto?,
  ));
}
/// Create a copy of ProfileActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileActionDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $ProfileActionDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProfileActionResponseDto].
extension ProfileActionResponseDtoPatterns on ProfileActionResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileActionResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileActionResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileActionResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ProfileActionResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileActionResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileActionResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  String? message,  ProfileActionDataDto? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileActionResponseDto() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  String? message,  ProfileActionDataDto? data)  $default,) {final _that = this;
switch (_that) {
case _ProfileActionResponseDto():
return $default(_that.success,_that.message,_that.data);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  String? message,  ProfileActionDataDto? data)?  $default,) {final _that = this;
switch (_that) {
case _ProfileActionResponseDto() when $default != null:
return $default(_that.success,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileActionResponseDto implements ProfileActionResponseDto {
  const _ProfileActionResponseDto({this.success, this.message, this.data});
  factory _ProfileActionResponseDto.fromJson(Map<String, dynamic> json) => _$ProfileActionResponseDtoFromJson(json);

@override final  bool? success;
@override final  String? message;
@override final  ProfileActionDataDto? data;

/// Create a copy of ProfileActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileActionResponseDtoCopyWith<_ProfileActionResponseDto> get copyWith => __$ProfileActionResponseDtoCopyWithImpl<_ProfileActionResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileActionResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileActionResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,data);
}

@override
String toString() {
    return 'ProfileActionResponseDto(success: $success, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ProfileActionResponseDtoCopyWith<$Res> implements $ProfileActionResponseDtoCopyWith<$Res> {
  factory _$ProfileActionResponseDtoCopyWith(_ProfileActionResponseDto value, $Res Function(_ProfileActionResponseDto) _then) = __$ProfileActionResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool? success, String? message, ProfileActionDataDto? data
});


@override $ProfileActionDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$ProfileActionResponseDtoCopyWithImpl<$Res>
    implements _$ProfileActionResponseDtoCopyWith<$Res> {
  __$ProfileActionResponseDtoCopyWithImpl(this._self, this._then);

  final _ProfileActionResponseDto _self;
  final $Res Function(_ProfileActionResponseDto) _then;

/// Create a copy of ProfileActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? message = freezed,Object? data = freezed,}) {
  return _then(_ProfileActionResponseDto(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ProfileActionDataDto?,
  ));
}

/// Create a copy of ProfileActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileActionDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $ProfileActionDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$ProfileActionDataDto {

 String? get url; String? get field; Object? get value;
/// Create a copy of ProfileActionDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileActionDataDtoCopyWith<ProfileActionDataDto> get copyWith => _$ProfileActionDataDtoCopyWithImpl<ProfileActionDataDto>(this as ProfileActionDataDto, _$identity);

  /// Serializes this ProfileActionDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProfileActionDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileActionDataDto&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.field, _this.field) || other.field == _this.field)&&const DeepCollectionEquality().equals(other.value, _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfileActionDataDto;
  return Object.hash(runtimeType,_this.url,_this.field,const DeepCollectionEquality().hash(_this.value));
}

@override
String toString() {
  final _this = this as ProfileActionDataDto;
  return 'ProfileActionDataDto(url: ${_this.url}, field: ${_this.field}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $ProfileActionDataDtoCopyWith<$Res>  {
  factory $ProfileActionDataDtoCopyWith(ProfileActionDataDto value, $Res Function(ProfileActionDataDto) _then) = _$ProfileActionDataDtoCopyWithImpl;
@useResult
$Res call({
 String? url, String? field, Object? value
});




}
/// @nodoc
class _$ProfileActionDataDtoCopyWithImpl<$Res>
    implements $ProfileActionDataDtoCopyWith<$Res> {
  _$ProfileActionDataDtoCopyWithImpl(this._self, this._then);

  final ProfileActionDataDto _self;
  final $Res Function(ProfileActionDataDto) _then;

/// Create a copy of ProfileActionDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = freezed,Object? field = freezed,Object? value = freezed,}) {
  return _then(ProfileActionDataDto(
url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,value: freezed == value ? _self.value : value ,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileActionDataDto].
extension ProfileActionDataDtoPatterns on ProfileActionDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileActionDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileActionDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileActionDataDto value)  $default,){
final _that = this;
switch (_that) {
case _ProfileActionDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileActionDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileActionDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? url,  String? field,  Object? value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileActionDataDto() when $default != null:
return $default(_that.url,_that.field,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? url,  String? field,  Object? value)  $default,) {final _that = this;
switch (_that) {
case _ProfileActionDataDto():
return $default(_that.url,_that.field,_that.value);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? url,  String? field,  Object? value)?  $default,) {final _that = this;
switch (_that) {
case _ProfileActionDataDto() when $default != null:
return $default(_that.url,_that.field,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileActionDataDto implements ProfileActionDataDto {
  const _ProfileActionDataDto({this.url, this.field, this.value});
  factory _ProfileActionDataDto.fromJson(Map<String, dynamic> json) => _$ProfileActionDataDtoFromJson(json);

@override final  String? url;
@override final  String? field;
@override final  Object? value;

/// Create a copy of ProfileActionDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileActionDataDtoCopyWith<_ProfileActionDataDto> get copyWith => __$ProfileActionDataDtoCopyWithImpl<_ProfileActionDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileActionDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileActionDataDto&&(identical(other.url, url) || other.url == url)&&(identical(other.field, field) || other.field == field)&&const DeepCollectionEquality().equals(other.value, value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,url,field,const DeepCollectionEquality().hash(value));
}

@override
String toString() {
    return 'ProfileActionDataDto(url: $url, field: $field, value: $value)';
}


}

/// @nodoc
abstract mixin class _$ProfileActionDataDtoCopyWith<$Res> implements $ProfileActionDataDtoCopyWith<$Res> {
  factory _$ProfileActionDataDtoCopyWith(_ProfileActionDataDto value, $Res Function(_ProfileActionDataDto) _then) = __$ProfileActionDataDtoCopyWithImpl;
@override @useResult
$Res call({
 String? url, String? field, Object? value
});




}
/// @nodoc
class __$ProfileActionDataDtoCopyWithImpl<$Res>
    implements _$ProfileActionDataDtoCopyWith<$Res> {
  __$ProfileActionDataDtoCopyWithImpl(this._self, this._then);

  final _ProfileActionDataDto _self;
  final $Res Function(_ProfileActionDataDto) _then;

/// Create a copy of ProfileActionDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = freezed,Object? field = freezed,Object? value = freezed,}) {
  return _then(_ProfileActionDataDto(
url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,field: freezed == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String?,value: freezed == value ? _self.value : value ,
  ));
}


}

// dart format on
