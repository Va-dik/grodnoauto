// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserDto {

 int get id;@JsonKey(name: 'name') String get lastName;@JsonKey(name: 'first_name') String get firstName;@JsonKey(name: 'otchestvo') String? get middleName;@JsonKey(name: 'middle_name') String? get apiMiddleName; String get phone; String? get email;@JsonKey(name: 'birthdate') String? get birthDate; String? get gender; String? get country; String? get role; String? get image;@JsonKey(name: 'bonus_balance', fromJson: _stringFromApi) String? get bonusBalance;@JsonKey(fromJson: _boolFromApi, toJson: _boolToApi) bool get consent1;@JsonKey(fromJson: _boolFromApi, toJson: _boolToApi) bool get consent2;@JsonKey(fromJson: _boolFromApi, toJson: _boolToApi) bool get consent3;
/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserDtoCopyWith<UserDto> get copyWith => _$UserDtoCopyWithImpl<UserDto>(this as UserDto, _$identity);

  /// Serializes this UserDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.middleName, _this.middleName) || other.middleName == _this.middleName)&&(identical(other.apiMiddleName, _this.apiMiddleName) || other.apiMiddleName == _this.apiMiddleName)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.birthDate, _this.birthDate) || other.birthDate == _this.birthDate)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.bonusBalance, _this.bonusBalance) || other.bonusBalance == _this.bonusBalance)&&(identical(other.consent1, _this.consent1) || other.consent1 == _this.consent1)&&(identical(other.consent2, _this.consent2) || other.consent2 == _this.consent2)&&(identical(other.consent3, _this.consent3) || other.consent3 == _this.consent3));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserDto;
  return Object.hash(runtimeType,_this.id,_this.lastName,_this.firstName,_this.middleName,_this.apiMiddleName,_this.phone,_this.email,_this.birthDate,_this.gender,_this.country,_this.role,_this.image,_this.bonusBalance,_this.consent1,_this.consent2,_this.consent3);
}

@override
String toString() {
  final _this = this as UserDto;
  return 'UserDto(id: ${_this.id}, lastName: ${_this.lastName}, firstName: ${_this.firstName}, middleName: ${_this.middleName}, apiMiddleName: ${_this.apiMiddleName}, phone: ${_this.phone}, email: ${_this.email}, birthDate: ${_this.birthDate}, gender: ${_this.gender}, country: ${_this.country}, role: ${_this.role}, image: ${_this.image}, bonusBalance: ${_this.bonusBalance}, consent1: ${_this.consent1}, consent2: ${_this.consent2}, consent3: ${_this.consent3})';
}


}

/// @nodoc
abstract mixin class $UserDtoCopyWith<$Res>  {
  factory $UserDtoCopyWith(UserDto value, $Res Function(UserDto) _then) = _$UserDtoCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'name') String lastName,@JsonKey(name: 'first_name') String firstName,@JsonKey(name: 'otchestvo') String? middleName,@JsonKey(name: 'middle_name') String? apiMiddleName, String phone, String? email,@JsonKey(name: 'birthdate') String? birthDate, String? gender, String? country, String? role, String? image,@JsonKey(name: 'bonus_balance', fromJson: _stringFromApi) String? bonusBalance,@JsonKey(fromJson: _boolFromApi, toJson: _boolToApi) bool consent1,@JsonKey(fromJson: _boolFromApi, toJson: _boolToApi) bool consent2,@JsonKey(fromJson: _boolFromApi, toJson: _boolToApi) bool consent3
});




}
/// @nodoc
class _$UserDtoCopyWithImpl<$Res>
    implements $UserDtoCopyWith<$Res> {
  _$UserDtoCopyWithImpl(this._self, this._then);

  final UserDto _self;
  final $Res Function(UserDto) _then;

/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? lastName = null,Object? firstName = null,Object? middleName = freezed,Object? apiMiddleName = freezed,Object? phone = null,Object? email = freezed,Object? birthDate = freezed,Object? gender = freezed,Object? country = freezed,Object? role = freezed,Object? image = freezed,Object? bonusBalance = freezed,Object? consent1 = null,Object? consent2 = null,Object? consent3 = null,}) {
  return _then(UserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,middleName: freezed == middleName ? _self.middleName : middleName // ignore: cast_nullable_to_non_nullable
as String?,apiMiddleName: freezed == apiMiddleName ? _self.apiMiddleName : apiMiddleName // ignore: cast_nullable_to_non_nullable
as String?,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,bonusBalance: freezed == bonusBalance ? _self.bonusBalance : bonusBalance // ignore: cast_nullable_to_non_nullable
as String?,consent1: null == consent1 ? _self.consent1 : consent1 // ignore: cast_nullable_to_non_nullable
as bool,consent2: null == consent2 ? _self.consent2 : consent2 // ignore: cast_nullable_to_non_nullable
as bool,consent3: null == consent3 ? _self.consent3 : consent3 // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [UserDto].
extension UserDtoPatterns on UserDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserDto value)  $default,){
final _that = this;
switch (_that) {
case _UserDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserDto value)?  $default,){
final _that = this;
switch (_that) {
case _UserDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'name')  String lastName, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'otchestvo')  String? middleName, @JsonKey(name: 'middle_name')  String? apiMiddleName,  String phone,  String? email, @JsonKey(name: 'birthdate')  String? birthDate,  String? gender,  String? country,  String? role,  String? image, @JsonKey(name: 'bonus_balance', fromJson: _stringFromApi)  String? bonusBalance, @JsonKey(fromJson: _boolFromApi, toJson: _boolToApi)  bool consent1, @JsonKey(fromJson: _boolFromApi, toJson: _boolToApi)  bool consent2, @JsonKey(fromJson: _boolFromApi, toJson: _boolToApi)  bool consent3)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserDto() when $default != null:
return $default(_that.id,_that.lastName,_that.firstName,_that.middleName,_that.apiMiddleName,_that.phone,_that.email,_that.birthDate,_that.gender,_that.country,_that.role,_that.image,_that.bonusBalance,_that.consent1,_that.consent2,_that.consent3);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'name')  String lastName, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'otchestvo')  String? middleName, @JsonKey(name: 'middle_name')  String? apiMiddleName,  String phone,  String? email, @JsonKey(name: 'birthdate')  String? birthDate,  String? gender,  String? country,  String? role,  String? image, @JsonKey(name: 'bonus_balance', fromJson: _stringFromApi)  String? bonusBalance, @JsonKey(fromJson: _boolFromApi, toJson: _boolToApi)  bool consent1, @JsonKey(fromJson: _boolFromApi, toJson: _boolToApi)  bool consent2, @JsonKey(fromJson: _boolFromApi, toJson: _boolToApi)  bool consent3)  $default,) {final _that = this;
switch (_that) {
case _UserDto():
return $default(_that.id,_that.lastName,_that.firstName,_that.middleName,_that.apiMiddleName,_that.phone,_that.email,_that.birthDate,_that.gender,_that.country,_that.role,_that.image,_that.bonusBalance,_that.consent1,_that.consent2,_that.consent3);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'name')  String lastName, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'otchestvo')  String? middleName, @JsonKey(name: 'middle_name')  String? apiMiddleName,  String phone,  String? email, @JsonKey(name: 'birthdate')  String? birthDate,  String? gender,  String? country,  String? role,  String? image, @JsonKey(name: 'bonus_balance', fromJson: _stringFromApi)  String? bonusBalance, @JsonKey(fromJson: _boolFromApi, toJson: _boolToApi)  bool consent1, @JsonKey(fromJson: _boolFromApi, toJson: _boolToApi)  bool consent2, @JsonKey(fromJson: _boolFromApi, toJson: _boolToApi)  bool consent3)?  $default,) {final _that = this;
switch (_that) {
case _UserDto() when $default != null:
return $default(_that.id,_that.lastName,_that.firstName,_that.middleName,_that.apiMiddleName,_that.phone,_that.email,_that.birthDate,_that.gender,_that.country,_that.role,_that.image,_that.bonusBalance,_that.consent1,_that.consent2,_that.consent3);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserDto implements UserDto {
  const _UserDto({required this.id, @JsonKey(name: 'name') required this.lastName, @JsonKey(name: 'first_name') required this.firstName, @JsonKey(name: 'otchestvo') this.middleName, @JsonKey(name: 'middle_name') this.apiMiddleName, required this.phone, this.email, @JsonKey(name: 'birthdate') this.birthDate, this.gender, this.country, this.role, this.image, @JsonKey(name: 'bonus_balance', fromJson: _stringFromApi) this.bonusBalance, @JsonKey(fromJson: _boolFromApi, toJson: _boolToApi) this.consent1 = false, @JsonKey(fromJson: _boolFromApi, toJson: _boolToApi) this.consent2 = false, @JsonKey(fromJson: _boolFromApi, toJson: _boolToApi) this.consent3 = false});
  factory _UserDto.fromJson(Map<String, dynamic> json) => _$UserDtoFromJson(json);

@override final  int id;
@override@JsonKey(name: 'name') final  String lastName;
@override@JsonKey(name: 'first_name') final  String firstName;
@override@JsonKey(name: 'otchestvo') final  String? middleName;
@override@JsonKey(name: 'middle_name') final  String? apiMiddleName;
@override final  String phone;
@override final  String? email;
@override@JsonKey(name: 'birthdate') final  String? birthDate;
@override final  String? gender;
@override final  String? country;
@override final  String? role;
@override final  String? image;
@override@JsonKey(name: 'bonus_balance', fromJson: _stringFromApi) final  String? bonusBalance;
@override@JsonKey(fromJson: _boolFromApi, toJson: _boolToApi) final  bool consent1;
@override@JsonKey(fromJson: _boolFromApi, toJson: _boolToApi) final  bool consent2;
@override@JsonKey(fromJson: _boolFromApi, toJson: _boolToApi) final  bool consent3;

/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserDtoCopyWith<_UserDto> get copyWith => __$UserDtoCopyWithImpl<_UserDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.middleName, middleName) || other.middleName == middleName)&&(identical(other.apiMiddleName, apiMiddleName) || other.apiMiddleName == apiMiddleName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.country, country) || other.country == country)&&(identical(other.role, role) || other.role == role)&&(identical(other.image, image) || other.image == image)&&(identical(other.bonusBalance, bonusBalance) || other.bonusBalance == bonusBalance)&&(identical(other.consent1, consent1) || other.consent1 == consent1)&&(identical(other.consent2, consent2) || other.consent2 == consent2)&&(identical(other.consent3, consent3) || other.consent3 == consent3));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,lastName,firstName,middleName,apiMiddleName,phone,email,birthDate,gender,country,role,image,bonusBalance,consent1,consent2,consent3);
}

@override
String toString() {
    return 'UserDto(id: $id, lastName: $lastName, firstName: $firstName, middleName: $middleName, apiMiddleName: $apiMiddleName, phone: $phone, email: $email, birthDate: $birthDate, gender: $gender, country: $country, role: $role, image: $image, bonusBalance: $bonusBalance, consent1: $consent1, consent2: $consent2, consent3: $consent3)';
}


}

/// @nodoc
abstract mixin class _$UserDtoCopyWith<$Res> implements $UserDtoCopyWith<$Res> {
  factory _$UserDtoCopyWith(_UserDto value, $Res Function(_UserDto) _then) = __$UserDtoCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'name') String lastName,@JsonKey(name: 'first_name') String firstName,@JsonKey(name: 'otchestvo') String? middleName,@JsonKey(name: 'middle_name') String? apiMiddleName, String phone, String? email,@JsonKey(name: 'birthdate') String? birthDate, String? gender, String? country, String? role, String? image,@JsonKey(name: 'bonus_balance', fromJson: _stringFromApi) String? bonusBalance,@JsonKey(fromJson: _boolFromApi, toJson: _boolToApi) bool consent1,@JsonKey(fromJson: _boolFromApi, toJson: _boolToApi) bool consent2,@JsonKey(fromJson: _boolFromApi, toJson: _boolToApi) bool consent3
});




}
/// @nodoc
class __$UserDtoCopyWithImpl<$Res>
    implements _$UserDtoCopyWith<$Res> {
  __$UserDtoCopyWithImpl(this._self, this._then);

  final _UserDto _self;
  final $Res Function(_UserDto) _then;

/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? lastName = null,Object? firstName = null,Object? middleName = freezed,Object? apiMiddleName = freezed,Object? phone = null,Object? email = freezed,Object? birthDate = freezed,Object? gender = freezed,Object? country = freezed,Object? role = freezed,Object? image = freezed,Object? bonusBalance = freezed,Object? consent1 = null,Object? consent2 = null,Object? consent3 = null,}) {
  return _then(_UserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,middleName: freezed == middleName ? _self.middleName : middleName // ignore: cast_nullable_to_non_nullable
as String?,apiMiddleName: freezed == apiMiddleName ? _self.apiMiddleName : apiMiddleName // ignore: cast_nullable_to_non_nullable
as String?,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,bonusBalance: freezed == bonusBalance ? _self.bonusBalance : bonusBalance // ignore: cast_nullable_to_non_nullable
as String?,consent1: null == consent1 ? _self.consent1 : consent1 // ignore: cast_nullable_to_non_nullable
as bool,consent2: null == consent2 ? _self.consent2 : consent2 // ignore: cast_nullable_to_non_nullable
as bool,consent3: null == consent3 ? _self.consent3 : consent3 // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
