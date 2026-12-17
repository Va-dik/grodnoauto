// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_center_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServiceCenterModel {

 int get id; String get name; String? get city; String? get description; String? get address; String? get phone; String? get openingHours; String? get email; String? get image;
/// Create a copy of ServiceCenterModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceCenterModelCopyWith<ServiceCenterModel> get copyWith => _$ServiceCenterModelCopyWithImpl<ServiceCenterModel>(this as ServiceCenterModel, _$identity);

  /// Serializes this ServiceCenterModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServiceCenterModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceCenterModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.openingHours, _this.openingHours) || other.openingHours == _this.openingHours)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.image, _this.image) || other.image == _this.image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServiceCenterModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.city,_this.description,_this.address,_this.phone,_this.openingHours,_this.email,_this.image);
}

@override
String toString() {
  final _this = this as ServiceCenterModel;
  return 'ServiceCenterModel(id: ${_this.id}, name: ${_this.name}, city: ${_this.city}, description: ${_this.description}, address: ${_this.address}, phone: ${_this.phone}, openingHours: ${_this.openingHours}, email: ${_this.email}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $ServiceCenterModelCopyWith<$Res>  {
  factory $ServiceCenterModelCopyWith(ServiceCenterModel value, $Res Function(ServiceCenterModel) _then) = _$ServiceCenterModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? city, String? description, String? address, String? phone, String? openingHours, String? email, String? image
});




}
/// @nodoc
class _$ServiceCenterModelCopyWithImpl<$Res>
    implements $ServiceCenterModelCopyWith<$Res> {
  _$ServiceCenterModelCopyWithImpl(this._self, this._then);

  final ServiceCenterModel _self;
  final $Res Function(ServiceCenterModel) _then;

/// Create a copy of ServiceCenterModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? city = freezed,Object? description = freezed,Object? address = freezed,Object? phone = freezed,Object? openingHours = freezed,Object? email = freezed,Object? image = freezed,}) {
  return _then(ServiceCenterModel(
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


/// Adds pattern-matching-related methods to [ServiceCenterModel].
extension ServiceCenterModelPatterns on ServiceCenterModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceCenterModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceCenterModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceCenterModel value)  $default,){
final _that = this;
switch (_that) {
case _ServiceCenterModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceCenterModel value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceCenterModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? city,  String? description,  String? address,  String? phone,  String? openingHours,  String? email,  String? image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceCenterModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? city,  String? description,  String? address,  String? phone,  String? openingHours,  String? email,  String? image)  $default,) {final _that = this;
switch (_that) {
case _ServiceCenterModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? city,  String? description,  String? address,  String? phone,  String? openingHours,  String? email,  String? image)?  $default,) {final _that = this;
switch (_that) {
case _ServiceCenterModel() when $default != null:
return $default(_that.id,_that.name,_that.city,_that.description,_that.address,_that.phone,_that.openingHours,_that.email,_that.image);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServiceCenterModel implements ServiceCenterModel {
  const _ServiceCenterModel({required this.id, required this.name, this.city, this.description, this.address, this.phone, this.openingHours, this.email, this.image});
  factory _ServiceCenterModel.fromJson(Map<String, dynamic> json) => _$ServiceCenterModelFromJson(json);

@override final  int id;
@override final  String name;
@override final  String? city;
@override final  String? description;
@override final  String? address;
@override final  String? phone;
@override final  String? openingHours;
@override final  String? email;
@override final  String? image;

/// Create a copy of ServiceCenterModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceCenterModelCopyWith<_ServiceCenterModel> get copyWith => __$ServiceCenterModelCopyWithImpl<_ServiceCenterModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServiceCenterModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceCenterModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.city, city) || other.city == city)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.openingHours, openingHours) || other.openingHours == openingHours)&&(identical(other.email, email) || other.email == email)&&(identical(other.image, image) || other.image == image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,city,description,address,phone,openingHours,email,image);
}

@override
String toString() {
    return 'ServiceCenterModel(id: $id, name: $name, city: $city, description: $description, address: $address, phone: $phone, openingHours: $openingHours, email: $email, image: $image)';
}


}

/// @nodoc
abstract mixin class _$ServiceCenterModelCopyWith<$Res> implements $ServiceCenterModelCopyWith<$Res> {
  factory _$ServiceCenterModelCopyWith(_ServiceCenterModel value, $Res Function(_ServiceCenterModel) _then) = __$ServiceCenterModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? city, String? description, String? address, String? phone, String? openingHours, String? email, String? image
});




}
/// @nodoc
class __$ServiceCenterModelCopyWithImpl<$Res>
    implements _$ServiceCenterModelCopyWith<$Res> {
  __$ServiceCenterModelCopyWithImpl(this._self, this._then);

  final _ServiceCenterModel _self;
  final $Res Function(_ServiceCenterModel) _then;

/// Create a copy of ServiceCenterModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? city = freezed,Object? description = freezed,Object? address = freezed,Object? phone = freezed,Object? openingHours = freezed,Object? email = freezed,Object? image = freezed,}) {
  return _then(_ServiceCenterModel(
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
