// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Profile {

 int get id; String? get firstName; String? get lastName; String? get middleName; String? get phone; String? get email; String? get imageUrl; bool get consent1; bool get consent2; bool get consent3;
/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileCopyWith<Profile> get copyWith => _$ProfileCopyWithImpl<Profile>(this as Profile, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Profile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Profile&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.middleName, _this.middleName) || other.middleName == _this.middleName)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.consent1, _this.consent1) || other.consent1 == _this.consent1)&&(identical(other.consent2, _this.consent2) || other.consent2 == _this.consent2)&&(identical(other.consent3, _this.consent3) || other.consent3 == _this.consent3));
}


@override
int get hashCode {
  final _this = this as Profile;
  return Object.hash(runtimeType,_this.id,_this.firstName,_this.lastName,_this.middleName,_this.phone,_this.email,_this.imageUrl,_this.consent1,_this.consent2,_this.consent3);
}

@override
String toString() {
  final _this = this as Profile;
  return 'Profile(id: ${_this.id}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, middleName: ${_this.middleName}, phone: ${_this.phone}, email: ${_this.email}, imageUrl: ${_this.imageUrl}, consent1: ${_this.consent1}, consent2: ${_this.consent2}, consent3: ${_this.consent3})';
}


}

/// @nodoc
abstract mixin class $ProfileCopyWith<$Res>  {
  factory $ProfileCopyWith(Profile value, $Res Function(Profile) _then) = _$ProfileCopyWithImpl;
@useResult
$Res call({
 int id, String? firstName, String? lastName, String? middleName, String? phone, String? email, String? imageUrl, bool consent1, bool consent2, bool consent3
});




}
/// @nodoc
class _$ProfileCopyWithImpl<$Res>
    implements $ProfileCopyWith<$Res> {
  _$ProfileCopyWithImpl(this._self, this._then);

  final Profile _self;
  final $Res Function(Profile) _then;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? firstName = freezed,Object? lastName = freezed,Object? middleName = freezed,Object? phone = freezed,Object? email = freezed,Object? imageUrl = freezed,Object? consent1 = null,Object? consent2 = null,Object? consent3 = null,}) {
  return _then(Profile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,middleName: freezed == middleName ? _self.middleName : middleName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,consent1: null == consent1 ? _self.consent1 : consent1 // ignore: cast_nullable_to_non_nullable
as bool,consent2: null == consent2 ? _self.consent2 : consent2 // ignore: cast_nullable_to_non_nullable
as bool,consent3: null == consent3 ? _self.consent3 : consent3 // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Profile].
extension ProfilePatterns on Profile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Profile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Profile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Profile value)  $default,){
final _that = this;
switch (_that) {
case _Profile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Profile value)?  $default,){
final _that = this;
switch (_that) {
case _Profile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? firstName,  String? lastName,  String? middleName,  String? phone,  String? email,  String? imageUrl,  bool consent1,  bool consent2,  bool consent3)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Profile() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.middleName,_that.phone,_that.email,_that.imageUrl,_that.consent1,_that.consent2,_that.consent3);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? firstName,  String? lastName,  String? middleName,  String? phone,  String? email,  String? imageUrl,  bool consent1,  bool consent2,  bool consent3)  $default,) {final _that = this;
switch (_that) {
case _Profile():
return $default(_that.id,_that.firstName,_that.lastName,_that.middleName,_that.phone,_that.email,_that.imageUrl,_that.consent1,_that.consent2,_that.consent3);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? firstName,  String? lastName,  String? middleName,  String? phone,  String? email,  String? imageUrl,  bool consent1,  bool consent2,  bool consent3)?  $default,) {final _that = this;
switch (_that) {
case _Profile() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.middleName,_that.phone,_that.email,_that.imageUrl,_that.consent1,_that.consent2,_that.consent3);case _:
  return null;

}
}

}

/// @nodoc


class _Profile implements Profile {
  const _Profile({required this.id, this.firstName, this.lastName, this.middleName, this.phone, this.email, this.imageUrl, this.consent1 = false, this.consent2 = false, this.consent3 = false});
  

@override final  int id;
@override final  String? firstName;
@override final  String? lastName;
@override final  String? middleName;
@override final  String? phone;
@override final  String? email;
@override final  String? imageUrl;
@override@JsonKey() final  bool consent1;
@override@JsonKey() final  bool consent2;
@override@JsonKey() final  bool consent3;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileCopyWith<_Profile> get copyWith => __$ProfileCopyWithImpl<_Profile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Profile&&(identical(other.id, id) || other.id == id)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.middleName, middleName) || other.middleName == middleName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.consent1, consent1) || other.consent1 == consent1)&&(identical(other.consent2, consent2) || other.consent2 == consent2)&&(identical(other.consent3, consent3) || other.consent3 == consent3));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,firstName,lastName,middleName,phone,email,imageUrl,consent1,consent2,consent3);
}

@override
String toString() {
    return 'Profile(id: $id, firstName: $firstName, lastName: $lastName, middleName: $middleName, phone: $phone, email: $email, imageUrl: $imageUrl, consent1: $consent1, consent2: $consent2, consent3: $consent3)';
}


}

/// @nodoc
abstract mixin class _$ProfileCopyWith<$Res> implements $ProfileCopyWith<$Res> {
  factory _$ProfileCopyWith(_Profile value, $Res Function(_Profile) _then) = __$ProfileCopyWithImpl;
@override @useResult
$Res call({
 int id, String? firstName, String? lastName, String? middleName, String? phone, String? email, String? imageUrl, bool consent1, bool consent2, bool consent3
});




}
/// @nodoc
class __$ProfileCopyWithImpl<$Res>
    implements _$ProfileCopyWith<$Res> {
  __$ProfileCopyWithImpl(this._self, this._then);

  final _Profile _self;
  final $Res Function(_Profile) _then;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? firstName = freezed,Object? lastName = freezed,Object? middleName = freezed,Object? phone = freezed,Object? email = freezed,Object? imageUrl = freezed,Object? consent1 = null,Object? consent2 = null,Object? consent3 = null,}) {
  return _then(_Profile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,middleName: freezed == middleName ? _self.middleName : middleName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,consent1: null == consent1 ? _self.consent1 : consent1 // ignore: cast_nullable_to_non_nullable
as bool,consent2: null == consent2 ? _self.consent2 : consent2 // ignore: cast_nullable_to_non_nullable
as bool,consent3: null == consent3 ? _self.consent3 : consent3 // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$ProfileCounts {

 int get wishlist; int get tickets; int get cars;
/// Create a copy of ProfileCounts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileCountsCopyWith<ProfileCounts> get copyWith => _$ProfileCountsCopyWithImpl<ProfileCounts>(this as ProfileCounts, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProfileCounts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileCounts&&(identical(other.wishlist, _this.wishlist) || other.wishlist == _this.wishlist)&&(identical(other.tickets, _this.tickets) || other.tickets == _this.tickets)&&(identical(other.cars, _this.cars) || other.cars == _this.cars));
}


@override
int get hashCode {
  final _this = this as ProfileCounts;
  return Object.hash(runtimeType,_this.wishlist,_this.tickets,_this.cars);
}

@override
String toString() {
  final _this = this as ProfileCounts;
  return 'ProfileCounts(wishlist: ${_this.wishlist}, tickets: ${_this.tickets}, cars: ${_this.cars})';
}


}

/// @nodoc
abstract mixin class $ProfileCountsCopyWith<$Res>  {
  factory $ProfileCountsCopyWith(ProfileCounts value, $Res Function(ProfileCounts) _then) = _$ProfileCountsCopyWithImpl;
@useResult
$Res call({
 int wishlist, int tickets, int cars
});




}
/// @nodoc
class _$ProfileCountsCopyWithImpl<$Res>
    implements $ProfileCountsCopyWith<$Res> {
  _$ProfileCountsCopyWithImpl(this._self, this._then);

  final ProfileCounts _self;
  final $Res Function(ProfileCounts) _then;

/// Create a copy of ProfileCounts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wishlist = null,Object? tickets = null,Object? cars = null,}) {
  return _then(ProfileCounts(
wishlist: null == wishlist ? _self.wishlist : wishlist // ignore: cast_nullable_to_non_nullable
as int,tickets: null == tickets ? _self.tickets : tickets // ignore: cast_nullable_to_non_nullable
as int,cars: null == cars ? _self.cars : cars // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileCounts].
extension ProfileCountsPatterns on ProfileCounts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileCounts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileCounts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileCounts value)  $default,){
final _that = this;
switch (_that) {
case _ProfileCounts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileCounts value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileCounts() when $default != null:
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
case _ProfileCounts() when $default != null:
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
case _ProfileCounts():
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
case _ProfileCounts() when $default != null:
return $default(_that.wishlist,_that.tickets,_that.cars);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileCounts implements ProfileCounts {
  const _ProfileCounts({this.wishlist = 0, this.tickets = 0, this.cars = 0});
  

@override@JsonKey() final  int wishlist;
@override@JsonKey() final  int tickets;
@override@JsonKey() final  int cars;

/// Create a copy of ProfileCounts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileCountsCopyWith<_ProfileCounts> get copyWith => __$ProfileCountsCopyWithImpl<_ProfileCounts>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileCounts&&(identical(other.wishlist, wishlist) || other.wishlist == wishlist)&&(identical(other.tickets, tickets) || other.tickets == tickets)&&(identical(other.cars, cars) || other.cars == cars));
}


@override
int get hashCode {
    return Object.hash(runtimeType,wishlist,tickets,cars);
}

@override
String toString() {
    return 'ProfileCounts(wishlist: $wishlist, tickets: $tickets, cars: $cars)';
}


}

/// @nodoc
abstract mixin class _$ProfileCountsCopyWith<$Res> implements $ProfileCountsCopyWith<$Res> {
  factory _$ProfileCountsCopyWith(_ProfileCounts value, $Res Function(_ProfileCounts) _then) = __$ProfileCountsCopyWithImpl;
@override @useResult
$Res call({
 int wishlist, int tickets, int cars
});




}
/// @nodoc
class __$ProfileCountsCopyWithImpl<$Res>
    implements _$ProfileCountsCopyWith<$Res> {
  __$ProfileCountsCopyWithImpl(this._self, this._then);

  final _ProfileCounts _self;
  final $Res Function(_ProfileCounts) _then;

/// Create a copy of ProfileCounts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wishlist = null,Object? tickets = null,Object? cars = null,}) {
  return _then(_ProfileCounts(
wishlist: null == wishlist ? _self.wishlist : wishlist // ignore: cast_nullable_to_non_nullable
as int,tickets: null == tickets ? _self.tickets : tickets // ignore: cast_nullable_to_non_nullable
as int,cars: null == cars ? _self.cars : cars // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
