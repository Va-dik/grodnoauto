// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'services_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServicesResponseDto {

 bool get success; ServicesDataDto? get data; String? get message;
/// Create a copy of ServicesResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServicesResponseDtoCopyWith<ServicesResponseDto> get copyWith => _$ServicesResponseDtoCopyWithImpl<ServicesResponseDto>(this as ServicesResponseDto, _$identity);

  /// Serializes this ServicesResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServicesResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServicesResponseDto&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.data, _this.data) || other.data == _this.data)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServicesResponseDto;
  return Object.hash(runtimeType,_this.success,_this.data,_this.message);
}

@override
String toString() {
  final _this = this as ServicesResponseDto;
  return 'ServicesResponseDto(success: ${_this.success}, data: ${_this.data}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $ServicesResponseDtoCopyWith<$Res>  {
  factory $ServicesResponseDtoCopyWith(ServicesResponseDto value, $Res Function(ServicesResponseDto) _then) = _$ServicesResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool success, ServicesDataDto? data, String? message
});


$ServicesDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$ServicesResponseDtoCopyWithImpl<$Res>
    implements $ServicesResponseDtoCopyWith<$Res> {
  _$ServicesResponseDtoCopyWithImpl(this._self, this._then);

  final ServicesResponseDto _self;
  final $Res Function(ServicesResponseDto) _then;

/// Create a copy of ServicesResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? data = freezed,Object? message = freezed,}) {
  return _then(ServicesResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ServicesDataDto?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ServicesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServicesDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $ServicesDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [ServicesResponseDto].
extension ServicesResponseDtoPatterns on ServicesResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServicesResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServicesResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServicesResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ServicesResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServicesResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ServicesResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  ServicesDataDto? data,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServicesResponseDto() when $default != null:
return $default(_that.success,_that.data,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  ServicesDataDto? data,  String? message)  $default,) {final _that = this;
switch (_that) {
case _ServicesResponseDto():
return $default(_that.success,_that.data,_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  ServicesDataDto? data,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _ServicesResponseDto() when $default != null:
return $default(_that.success,_that.data,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServicesResponseDto implements ServicesResponseDto {
  const _ServicesResponseDto({required this.success, this.data, this.message});
  factory _ServicesResponseDto.fromJson(Map<String, dynamic> json) => _$ServicesResponseDtoFromJson(json);

@override final  bool success;
@override final  ServicesDataDto? data;
@override final  String? message;

/// Create a copy of ServicesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServicesResponseDtoCopyWith<_ServicesResponseDto> get copyWith => __$ServicesResponseDtoCopyWithImpl<_ServicesResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServicesResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServicesResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.data, data) || other.data == data)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,data,message);
}

@override
String toString() {
    return 'ServicesResponseDto(success: $success, data: $data, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ServicesResponseDtoCopyWith<$Res> implements $ServicesResponseDtoCopyWith<$Res> {
  factory _$ServicesResponseDtoCopyWith(_ServicesResponseDto value, $Res Function(_ServicesResponseDto) _then) = __$ServicesResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool success, ServicesDataDto? data, String? message
});


@override $ServicesDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$ServicesResponseDtoCopyWithImpl<$Res>
    implements _$ServicesResponseDtoCopyWith<$Res> {
  __$ServicesResponseDtoCopyWithImpl(this._self, this._then);

  final _ServicesResponseDto _self;
  final $Res Function(_ServicesResponseDto) _then;

/// Create a copy of ServicesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? data = freezed,Object? message = freezed,}) {
  return _then(_ServicesResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ServicesDataDto?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ServicesResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServicesDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $ServicesDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$ServicesDataDto {

 List<ServiceCenterDto> get shops;
/// Create a copy of ServicesDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServicesDataDtoCopyWith<ServicesDataDto> get copyWith => _$ServicesDataDtoCopyWithImpl<ServicesDataDto>(this as ServicesDataDto, _$identity);

  /// Serializes this ServicesDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServicesDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServicesDataDto&&const DeepCollectionEquality().equals(other.shops, _this.shops));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServicesDataDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.shops));
}

@override
String toString() {
  final _this = this as ServicesDataDto;
  return 'ServicesDataDto(shops: ${_this.shops})';
}


}

/// @nodoc
abstract mixin class $ServicesDataDtoCopyWith<$Res>  {
  factory $ServicesDataDtoCopyWith(ServicesDataDto value, $Res Function(ServicesDataDto) _then) = _$ServicesDataDtoCopyWithImpl;
@useResult
$Res call({
 List<ServiceCenterDto> shops
});




}
/// @nodoc
class _$ServicesDataDtoCopyWithImpl<$Res>
    implements $ServicesDataDtoCopyWith<$Res> {
  _$ServicesDataDtoCopyWithImpl(this._self, this._then);

  final ServicesDataDto _self;
  final $Res Function(ServicesDataDto) _then;

/// Create a copy of ServicesDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shops = null,}) {
  return _then(ServicesDataDto(
shops: null == shops ? _self.shops : shops // ignore: cast_nullable_to_non_nullable
as List<ServiceCenterDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ServicesDataDto].
extension ServicesDataDtoPatterns on ServicesDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServicesDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServicesDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServicesDataDto value)  $default,){
final _that = this;
switch (_that) {
case _ServicesDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServicesDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _ServicesDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ServiceCenterDto> shops)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServicesDataDto() when $default != null:
return $default(_that.shops);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ServiceCenterDto> shops)  $default,) {final _that = this;
switch (_that) {
case _ServicesDataDto():
return $default(_that.shops);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ServiceCenterDto> shops)?  $default,) {final _that = this;
switch (_that) {
case _ServicesDataDto() when $default != null:
return $default(_that.shops);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServicesDataDto implements ServicesDataDto {
  const _ServicesDataDto({ List<ServiceCenterDto> shops = const []}): _shops = shops;
  factory _ServicesDataDto.fromJson(Map<String, dynamic> json) => _$ServicesDataDtoFromJson(json);

 final  List<ServiceCenterDto> _shops;
@override@JsonKey() List<ServiceCenterDto> get shops {
  if (_shops is EqualUnmodifiableListView) return _shops;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shops);
}


/// Create a copy of ServicesDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServicesDataDtoCopyWith<_ServicesDataDto> get copyWith => __$ServicesDataDtoCopyWithImpl<_ServicesDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServicesDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServicesDataDto&&const DeepCollectionEquality().equals(other.shops, _shops));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_shops));
}

@override
String toString() {
    return 'ServicesDataDto(shops: $shops)';
}


}

/// @nodoc
abstract mixin class _$ServicesDataDtoCopyWith<$Res> implements $ServicesDataDtoCopyWith<$Res> {
  factory _$ServicesDataDtoCopyWith(_ServicesDataDto value, $Res Function(_ServicesDataDto) _then) = __$ServicesDataDtoCopyWithImpl;
@override @useResult
$Res call({
 List<ServiceCenterDto> shops
});




}
/// @nodoc
class __$ServicesDataDtoCopyWithImpl<$Res>
    implements _$ServicesDataDtoCopyWith<$Res> {
  __$ServicesDataDtoCopyWithImpl(this._self, this._then);

  final _ServicesDataDto _self;
  final $Res Function(_ServicesDataDto) _then;

/// Create a copy of ServicesDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shops = null,}) {
  return _then(_ServicesDataDto(
shops: null == shops ? _self._shops : shops // ignore: cast_nullable_to_non_nullable
as List<ServiceCenterDto>,
  ));
}


}


/// @nodoc
mixin _$ServiceCenterDto {

 int get id; String get name; String? get city; String? get description; String? get address; String? get phone;@JsonKey(name: 'oclock') String? get openingHours; String? get email; String? get image;
/// Create a copy of ServiceCenterDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceCenterDtoCopyWith<ServiceCenterDto> get copyWith => _$ServiceCenterDtoCopyWithImpl<ServiceCenterDto>(this as ServiceCenterDto, _$identity);

  /// Serializes this ServiceCenterDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServiceCenterDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceCenterDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.openingHours, _this.openingHours) || other.openingHours == _this.openingHours)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.image, _this.image) || other.image == _this.image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServiceCenterDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.city,_this.description,_this.address,_this.phone,_this.openingHours,_this.email,_this.image);
}

@override
String toString() {
  final _this = this as ServiceCenterDto;
  return 'ServiceCenterDto(id: ${_this.id}, name: ${_this.name}, city: ${_this.city}, description: ${_this.description}, address: ${_this.address}, phone: ${_this.phone}, openingHours: ${_this.openingHours}, email: ${_this.email}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $ServiceCenterDtoCopyWith<$Res>  {
  factory $ServiceCenterDtoCopyWith(ServiceCenterDto value, $Res Function(ServiceCenterDto) _then) = _$ServiceCenterDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? city, String? description, String? address, String? phone,@JsonKey(name: 'oclock') String? openingHours, String? email, String? image
});




}
/// @nodoc
class _$ServiceCenterDtoCopyWithImpl<$Res>
    implements $ServiceCenterDtoCopyWith<$Res> {
  _$ServiceCenterDtoCopyWithImpl(this._self, this._then);

  final ServiceCenterDto _self;
  final $Res Function(ServiceCenterDto) _then;

/// Create a copy of ServiceCenterDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? city = freezed,Object? description = freezed,Object? address = freezed,Object? phone = freezed,Object? openingHours = freezed,Object? email = freezed,Object? image = freezed,}) {
  return _then(ServiceCenterDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,openingHours: freezed == openingHours ? _self.openingHours : openingHours // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ServiceCenterDto].
extension ServiceCenterDtoPatterns on ServiceCenterDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceCenterDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceCenterDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceCenterDto value)  $default,){
final _that = this;
switch (_that) {
case _ServiceCenterDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceCenterDto value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceCenterDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? city,  String? description,  String? address,  String? phone, @JsonKey(name: 'oclock')  String? openingHours,  String? email,  String? image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceCenterDto() when $default != null:
return $default(_that.id,_that.name,_that.city,_that.description,_that.address,_that.phone,_that.openingHours,_that.email,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? city,  String? description,  String? address,  String? phone, @JsonKey(name: 'oclock')  String? openingHours,  String? email,  String? image)  $default,) {final _that = this;
switch (_that) {
case _ServiceCenterDto():
return $default(_that.id,_that.name,_that.city,_that.description,_that.address,_that.phone,_that.openingHours,_that.email,_that.image);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? city,  String? description,  String? address,  String? phone, @JsonKey(name: 'oclock')  String? openingHours,  String? email,  String? image)?  $default,) {final _that = this;
switch (_that) {
case _ServiceCenterDto() when $default != null:
return $default(_that.id,_that.name,_that.city,_that.description,_that.address,_that.phone,_that.openingHours,_that.email,_that.image);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServiceCenterDto implements ServiceCenterDto {
  const _ServiceCenterDto({required this.id, required this.name, this.city, this.description, this.address, this.phone, @JsonKey(name: 'oclock') this.openingHours, this.email, this.image});
  factory _ServiceCenterDto.fromJson(Map<String, dynamic> json) => _$ServiceCenterDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  String? city;
@override final  String? description;
@override final  String? address;
@override final  String? phone;
@override@JsonKey(name: 'oclock') final  String? openingHours;
@override final  String? email;
@override final  String? image;

/// Create a copy of ServiceCenterDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceCenterDtoCopyWith<_ServiceCenterDto> get copyWith => __$ServiceCenterDtoCopyWithImpl<_ServiceCenterDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServiceCenterDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceCenterDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.city, city) || other.city == city)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.openingHours, openingHours) || other.openingHours == openingHours)&&(identical(other.email, email) || other.email == email)&&(identical(other.image, image) || other.image == image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,city,description,address,phone,openingHours,email,image);
}

@override
String toString() {
    return 'ServiceCenterDto(id: $id, name: $name, city: $city, description: $description, address: $address, phone: $phone, openingHours: $openingHours, email: $email, image: $image)';
}


}

/// @nodoc
abstract mixin class _$ServiceCenterDtoCopyWith<$Res> implements $ServiceCenterDtoCopyWith<$Res> {
  factory _$ServiceCenterDtoCopyWith(_ServiceCenterDto value, $Res Function(_ServiceCenterDto) _then) = __$ServiceCenterDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? city, String? description, String? address, String? phone,@JsonKey(name: 'oclock') String? openingHours, String? email, String? image
});




}
/// @nodoc
class __$ServiceCenterDtoCopyWithImpl<$Res>
    implements _$ServiceCenterDtoCopyWith<$Res> {
  __$ServiceCenterDtoCopyWithImpl(this._self, this._then);

  final _ServiceCenterDto _self;
  final $Res Function(_ServiceCenterDto) _then;

/// Create a copy of ServiceCenterDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? city = freezed,Object? description = freezed,Object? address = freezed,Object? phone = freezed,Object? openingHours = freezed,Object? email = freezed,Object? image = freezed,}) {
  return _then(_ServiceCenterDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,openingHours: freezed == openingHours ? _self.openingHours : openingHours // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
