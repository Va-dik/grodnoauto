// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileDto {

 int get id;@JsonKey(name: 'name') String? get firstName;@JsonKey(name: 'first_name') String? get lastName;@JsonKey(name: 'middle_name') String? get middleName; String? get phone; String? get email; String? get image;@JsonKey(fromJson: _asBool) bool get consent1;@JsonKey(fromJson: _asBool) bool get consent2;@JsonKey(fromJson: _asBool) bool get consent3;
/// Create a copy of ProfileDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileDtoCopyWith<ProfileDto> get copyWith => _$ProfileDtoCopyWithImpl<ProfileDto>(this as ProfileDto, _$identity);

  /// Serializes this ProfileDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProfileDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.middleName, _this.middleName) || other.middleName == _this.middleName)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.consent1, _this.consent1) || other.consent1 == _this.consent1)&&(identical(other.consent2, _this.consent2) || other.consent2 == _this.consent2)&&(identical(other.consent3, _this.consent3) || other.consent3 == _this.consent3));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfileDto;
  return Object.hash(runtimeType,_this.id,_this.firstName,_this.lastName,_this.middleName,_this.phone,_this.email,_this.image,_this.consent1,_this.consent2,_this.consent3);
}

@override
String toString() {
  final _this = this as ProfileDto;
  return 'ProfileDto(id: ${_this.id}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, middleName: ${_this.middleName}, phone: ${_this.phone}, email: ${_this.email}, image: ${_this.image}, consent1: ${_this.consent1}, consent2: ${_this.consent2}, consent3: ${_this.consent3})';
}


}

/// @nodoc
abstract mixin class $ProfileDtoCopyWith<$Res>  {
  factory $ProfileDtoCopyWith(ProfileDto value, $Res Function(ProfileDto) _then) = _$ProfileDtoCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'name') String? firstName,@JsonKey(name: 'first_name') String? lastName,@JsonKey(name: 'middle_name') String? middleName, String? phone, String? email, String? image,@JsonKey(fromJson: _asBool) bool consent1,@JsonKey(fromJson: _asBool) bool consent2,@JsonKey(fromJson: _asBool) bool consent3
});




}
/// @nodoc
class _$ProfileDtoCopyWithImpl<$Res>
    implements $ProfileDtoCopyWith<$Res> {
  _$ProfileDtoCopyWithImpl(this._self, this._then);

  final ProfileDto _self;
  final $Res Function(ProfileDto) _then;

/// Create a copy of ProfileDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? firstName = freezed,Object? lastName = freezed,Object? middleName = freezed,Object? phone = freezed,Object? email = freezed,Object? image = freezed,Object? consent1 = null,Object? consent2 = null,Object? consent3 = null,}) {
  return _then(ProfileDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,middleName: freezed == middleName ? _self.middleName : middleName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,consent1: null == consent1 ? _self.consent1 : consent1 // ignore: cast_nullable_to_non_nullable
as bool,consent2: null == consent2 ? _self.consent2 : consent2 // ignore: cast_nullable_to_non_nullable
as bool,consent3: null == consent3 ? _self.consent3 : consent3 // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileDto].
extension ProfileDtoPatterns on ProfileDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileDto value)  $default,){
final _that = this;
switch (_that) {
case _ProfileDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'name')  String? firstName, @JsonKey(name: 'first_name')  String? lastName, @JsonKey(name: 'middle_name')  String? middleName,  String? phone,  String? email,  String? image, @JsonKey(fromJson: _asBool)  bool consent1, @JsonKey(fromJson: _asBool)  bool consent2, @JsonKey(fromJson: _asBool)  bool consent3)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileDto() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.middleName,_that.phone,_that.email,_that.image,_that.consent1,_that.consent2,_that.consent3);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'name')  String? firstName, @JsonKey(name: 'first_name')  String? lastName, @JsonKey(name: 'middle_name')  String? middleName,  String? phone,  String? email,  String? image, @JsonKey(fromJson: _asBool)  bool consent1, @JsonKey(fromJson: _asBool)  bool consent2, @JsonKey(fromJson: _asBool)  bool consent3)  $default,) {final _that = this;
switch (_that) {
case _ProfileDto():
return $default(_that.id,_that.firstName,_that.lastName,_that.middleName,_that.phone,_that.email,_that.image,_that.consent1,_that.consent2,_that.consent3);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'name')  String? firstName, @JsonKey(name: 'first_name')  String? lastName, @JsonKey(name: 'middle_name')  String? middleName,  String? phone,  String? email,  String? image, @JsonKey(fromJson: _asBool)  bool consent1, @JsonKey(fromJson: _asBool)  bool consent2, @JsonKey(fromJson: _asBool)  bool consent3)?  $default,) {final _that = this;
switch (_that) {
case _ProfileDto() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.middleName,_that.phone,_that.email,_that.image,_that.consent1,_that.consent2,_that.consent3);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileDto implements ProfileDto {
  const _ProfileDto({required this.id, @JsonKey(name: 'name') this.firstName, @JsonKey(name: 'first_name') this.lastName, @JsonKey(name: 'middle_name') this.middleName, this.phone, this.email, this.image, @JsonKey(fromJson: _asBool) this.consent1 = false, @JsonKey(fromJson: _asBool) this.consent2 = false, @JsonKey(fromJson: _asBool) this.consent3 = false});
  factory _ProfileDto.fromJson(Map<String, dynamic> json) => _$ProfileDtoFromJson(json);

@override final  int id;
@override@JsonKey(name: 'name') final  String? firstName;
@override@JsonKey(name: 'first_name') final  String? lastName;
@override@JsonKey(name: 'middle_name') final  String? middleName;
@override final  String? phone;
@override final  String? email;
@override final  String? image;
@override@JsonKey(fromJson: _asBool) final  bool consent1;
@override@JsonKey(fromJson: _asBool) final  bool consent2;
@override@JsonKey(fromJson: _asBool) final  bool consent3;

/// Create a copy of ProfileDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileDtoCopyWith<_ProfileDto> get copyWith => __$ProfileDtoCopyWithImpl<_ProfileDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileDto&&(identical(other.id, id) || other.id == id)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.middleName, middleName) || other.middleName == middleName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.image, image) || other.image == image)&&(identical(other.consent1, consent1) || other.consent1 == consent1)&&(identical(other.consent2, consent2) || other.consent2 == consent2)&&(identical(other.consent3, consent3) || other.consent3 == consent3));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,firstName,lastName,middleName,phone,email,image,consent1,consent2,consent3);
}

@override
String toString() {
    return 'ProfileDto(id: $id, firstName: $firstName, lastName: $lastName, middleName: $middleName, phone: $phone, email: $email, image: $image, consent1: $consent1, consent2: $consent2, consent3: $consent3)';
}


}

/// @nodoc
abstract mixin class _$ProfileDtoCopyWith<$Res> implements $ProfileDtoCopyWith<$Res> {
  factory _$ProfileDtoCopyWith(_ProfileDto value, $Res Function(_ProfileDto) _then) = __$ProfileDtoCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'name') String? firstName,@JsonKey(name: 'first_name') String? lastName,@JsonKey(name: 'middle_name') String? middleName, String? phone, String? email, String? image,@JsonKey(fromJson: _asBool) bool consent1,@JsonKey(fromJson: _asBool) bool consent2,@JsonKey(fromJson: _asBool) bool consent3
});




}
/// @nodoc
class __$ProfileDtoCopyWithImpl<$Res>
    implements _$ProfileDtoCopyWith<$Res> {
  __$ProfileDtoCopyWithImpl(this._self, this._then);

  final _ProfileDto _self;
  final $Res Function(_ProfileDto) _then;

/// Create a copy of ProfileDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? firstName = freezed,Object? lastName = freezed,Object? middleName = freezed,Object? phone = freezed,Object? email = freezed,Object? image = freezed,Object? consent1 = null,Object? consent2 = null,Object? consent3 = null,}) {
  return _then(_ProfileDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,middleName: freezed == middleName ? _self.middleName : middleName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,consent1: null == consent1 ? _self.consent1 : consent1 // ignore: cast_nullable_to_non_nullable
as bool,consent2: null == consent2 ? _self.consent2 : consent2 // ignore: cast_nullable_to_non_nullable
as bool,consent3: null == consent3 ? _self.consent3 : consent3 // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ProfileCountsDto {

 int get wishlist; int get tickets; int get cars;
/// Create a copy of ProfileCountsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileCountsDtoCopyWith<ProfileCountsDto> get copyWith => _$ProfileCountsDtoCopyWithImpl<ProfileCountsDto>(this as ProfileCountsDto, _$identity);

  /// Serializes this ProfileCountsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProfileCountsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileCountsDto&&(identical(other.wishlist, _this.wishlist) || other.wishlist == _this.wishlist)&&(identical(other.tickets, _this.tickets) || other.tickets == _this.tickets)&&(identical(other.cars, _this.cars) || other.cars == _this.cars));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfileCountsDto;
  return Object.hash(runtimeType,_this.wishlist,_this.tickets,_this.cars);
}

@override
String toString() {
  final _this = this as ProfileCountsDto;
  return 'ProfileCountsDto(wishlist: ${_this.wishlist}, tickets: ${_this.tickets}, cars: ${_this.cars})';
}


}

/// @nodoc
abstract mixin class $ProfileCountsDtoCopyWith<$Res>  {
  factory $ProfileCountsDtoCopyWith(ProfileCountsDto value, $Res Function(ProfileCountsDto) _then) = _$ProfileCountsDtoCopyWithImpl;
@useResult
$Res call({
 int wishlist, int tickets, int cars
});




}
/// @nodoc
class _$ProfileCountsDtoCopyWithImpl<$Res>
    implements $ProfileCountsDtoCopyWith<$Res> {
  _$ProfileCountsDtoCopyWithImpl(this._self, this._then);

  final ProfileCountsDto _self;
  final $Res Function(ProfileCountsDto) _then;

/// Create a copy of ProfileCountsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wishlist = null,Object? tickets = null,Object? cars = null,}) {
  return _then(ProfileCountsDto(
wishlist: null == wishlist ? _self.wishlist : wishlist // ignore: cast_nullable_to_non_nullable
as int,tickets: null == tickets ? _self.tickets : tickets // ignore: cast_nullable_to_non_nullable
as int,cars: null == cars ? _self.cars : cars // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileCountsDto].
extension ProfileCountsDtoPatterns on ProfileCountsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileCountsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileCountsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileCountsDto value)  $default,){
final _that = this;
switch (_that) {
case _ProfileCountsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileCountsDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileCountsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int wishlist,  int tickets,  int cars)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileCountsDto() when $default != null:
return $default(_that.wishlist,_that.tickets,_that.cars);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int wishlist,  int tickets,  int cars)  $default,) {final _that = this;
switch (_that) {
case _ProfileCountsDto():
return $default(_that.wishlist,_that.tickets,_that.cars);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int wishlist,  int tickets,  int cars)?  $default,) {final _that = this;
switch (_that) {
case _ProfileCountsDto() when $default != null:
return $default(_that.wishlist,_that.tickets,_that.cars);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileCountsDto implements ProfileCountsDto {
  const _ProfileCountsDto({this.wishlist = 0, this.tickets = 0, this.cars = 0});
  factory _ProfileCountsDto.fromJson(Map<String, dynamic> json) => _$ProfileCountsDtoFromJson(json);

@override@JsonKey() final  int wishlist;
@override@JsonKey() final  int tickets;
@override@JsonKey() final  int cars;

/// Create a copy of ProfileCountsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileCountsDtoCopyWith<_ProfileCountsDto> get copyWith => __$ProfileCountsDtoCopyWithImpl<_ProfileCountsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileCountsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileCountsDto&&(identical(other.wishlist, wishlist) || other.wishlist == wishlist)&&(identical(other.tickets, tickets) || other.tickets == tickets)&&(identical(other.cars, cars) || other.cars == cars));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,wishlist,tickets,cars);
}

@override
String toString() {
    return 'ProfileCountsDto(wishlist: $wishlist, tickets: $tickets, cars: $cars)';
}


}

/// @nodoc
abstract mixin class _$ProfileCountsDtoCopyWith<$Res> implements $ProfileCountsDtoCopyWith<$Res> {
  factory _$ProfileCountsDtoCopyWith(_ProfileCountsDto value, $Res Function(_ProfileCountsDto) _then) = __$ProfileCountsDtoCopyWithImpl;
@override @useResult
$Res call({
 int wishlist, int tickets, int cars
});




}
/// @nodoc
class __$ProfileCountsDtoCopyWithImpl<$Res>
    implements _$ProfileCountsDtoCopyWith<$Res> {
  __$ProfileCountsDtoCopyWithImpl(this._self, this._then);

  final _ProfileCountsDto _self;
  final $Res Function(_ProfileCountsDto) _then;

/// Create a copy of ProfileCountsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wishlist = null,Object? tickets = null,Object? cars = null,}) {
  return _then(_ProfileCountsDto(
wishlist: null == wishlist ? _self.wishlist : wishlist // ignore: cast_nullable_to_non_nullable
as int,tickets: null == tickets ? _self.tickets : tickets // ignore: cast_nullable_to_non_nullable
as int,cars: null == cars ? _self.cars : cars // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
