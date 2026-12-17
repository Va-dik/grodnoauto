// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'garage_car_update_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GarageCarUpdateRequestDto {

 String get brand; String get model; int get year; String get vin;@JsonKey(name: 'car_mile') int? get mileage;@JsonKey(name: 'privod') String? get drive;@JsonKey(name: 'engine_type') String? get engineType;@JsonKey(name: 'engine_vol') double? get engineVolume;@JsonKey(name: 'engine_power') int? get enginePower;@JsonKey(name: 'engine_name') String? get engineName;@JsonKey(name: 'type_kuzov') int? get bodyType;@JsonKey(name: 'reg_number') String? get registrationNumber;@JsonKey(name: 'kpp') String? get transmission; String? get color; String? get description;@JsonKey(includeFromJson: false, includeToJson: false) List<String> get media;
/// Create a copy of GarageCarUpdateRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GarageCarUpdateRequestDtoCopyWith<GarageCarUpdateRequestDto> get copyWith => _$GarageCarUpdateRequestDtoCopyWithImpl<GarageCarUpdateRequestDto>(this as GarageCarUpdateRequestDto, _$identity);

  /// Serializes this GarageCarUpdateRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GarageCarUpdateRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GarageCarUpdateRequestDto&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.vin, _this.vin) || other.vin == _this.vin)&&(identical(other.mileage, _this.mileage) || other.mileage == _this.mileage)&&(identical(other.drive, _this.drive) || other.drive == _this.drive)&&(identical(other.engineType, _this.engineType) || other.engineType == _this.engineType)&&(identical(other.engineVolume, _this.engineVolume) || other.engineVolume == _this.engineVolume)&&(identical(other.enginePower, _this.enginePower) || other.enginePower == _this.enginePower)&&(identical(other.engineName, _this.engineName) || other.engineName == _this.engineName)&&(identical(other.bodyType, _this.bodyType) || other.bodyType == _this.bodyType)&&(identical(other.registrationNumber, _this.registrationNumber) || other.registrationNumber == _this.registrationNumber)&&(identical(other.transmission, _this.transmission) || other.transmission == _this.transmission)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.media, _this.media));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GarageCarUpdateRequestDto;
  return Object.hash(runtimeType,_this.brand,_this.model,_this.year,_this.vin,_this.mileage,_this.drive,_this.engineType,_this.engineVolume,_this.enginePower,_this.engineName,_this.bodyType,_this.registrationNumber,_this.transmission,_this.color,_this.description,const DeepCollectionEquality().hash(_this.media));
}

@override
String toString() {
  final _this = this as GarageCarUpdateRequestDto;
  return 'GarageCarUpdateRequestDto(brand: ${_this.brand}, model: ${_this.model}, year: ${_this.year}, vin: ${_this.vin}, mileage: ${_this.mileage}, drive: ${_this.drive}, engineType: ${_this.engineType}, engineVolume: ${_this.engineVolume}, enginePower: ${_this.enginePower}, engineName: ${_this.engineName}, bodyType: ${_this.bodyType}, registrationNumber: ${_this.registrationNumber}, transmission: ${_this.transmission}, color: ${_this.color}, description: ${_this.description}, media: ${_this.media})';
}


}

/// @nodoc
abstract mixin class $GarageCarUpdateRequestDtoCopyWith<$Res>  {
  factory $GarageCarUpdateRequestDtoCopyWith(GarageCarUpdateRequestDto value, $Res Function(GarageCarUpdateRequestDto) _then) = _$GarageCarUpdateRequestDtoCopyWithImpl;
@useResult
$Res call({
 String brand, String model, int year, String vin,@JsonKey(name: 'car_mile') int? mileage,@JsonKey(name: 'privod') String? drive,@JsonKey(name: 'engine_type') String? engineType,@JsonKey(name: 'engine_vol') double? engineVolume,@JsonKey(name: 'engine_power') int? enginePower,@JsonKey(name: 'engine_name') String? engineName,@JsonKey(name: 'type_kuzov') int? bodyType,@JsonKey(name: 'reg_number') String? registrationNumber,@JsonKey(name: 'kpp') String? transmission, String? color, String? description,@JsonKey(includeFromJson: false, includeToJson: false) List<String> media
});




}
/// @nodoc
class _$GarageCarUpdateRequestDtoCopyWithImpl<$Res>
    implements $GarageCarUpdateRequestDtoCopyWith<$Res> {
  _$GarageCarUpdateRequestDtoCopyWithImpl(this._self, this._then);

  final GarageCarUpdateRequestDto _self;
  final $Res Function(GarageCarUpdateRequestDto) _then;

/// Create a copy of GarageCarUpdateRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? brand = null,Object? model = null,Object? year = null,Object? vin = null,Object? mileage = freezed,Object? drive = freezed,Object? engineType = freezed,Object? engineVolume = freezed,Object? enginePower = freezed,Object? engineName = freezed,Object? bodyType = freezed,Object? registrationNumber = freezed,Object? transmission = freezed,Object? color = freezed,Object? description = freezed,Object? media = null,}) {
  return _then(GarageCarUpdateRequestDto(
brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,vin: null == vin ? _self.vin : vin // ignore: cast_nullable_to_non_nullable
as String,mileage: freezed == mileage ? _self.mileage : mileage // ignore: cast_nullable_to_non_nullable
as int?,drive: freezed == drive ? _self.drive : drive // ignore: cast_nullable_to_non_nullable
as String?,engineType: freezed == engineType ? _self.engineType : engineType // ignore: cast_nullable_to_non_nullable
as String?,engineVolume: freezed == engineVolume ? _self.engineVolume : engineVolume // ignore: cast_nullable_to_non_nullable
as double?,enginePower: freezed == enginePower ? _self.enginePower : enginePower // ignore: cast_nullable_to_non_nullable
as int?,engineName: freezed == engineName ? _self.engineName : engineName // ignore: cast_nullable_to_non_nullable
as String?,bodyType: freezed == bodyType ? _self.bodyType : bodyType // ignore: cast_nullable_to_non_nullable
as int?,registrationNumber: freezed == registrationNumber ? _self.registrationNumber : registrationNumber // ignore: cast_nullable_to_non_nullable
as String?,transmission: freezed == transmission ? _self.transmission : transmission // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [GarageCarUpdateRequestDto].
extension GarageCarUpdateRequestDtoPatterns on GarageCarUpdateRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GarageCarUpdateRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GarageCarUpdateRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GarageCarUpdateRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _GarageCarUpdateRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GarageCarUpdateRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _GarageCarUpdateRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String brand,  String model,  int year,  String vin, @JsonKey(name: 'car_mile')  int? mileage, @JsonKey(name: 'privod')  String? drive, @JsonKey(name: 'engine_type')  String? engineType, @JsonKey(name: 'engine_vol')  double? engineVolume, @JsonKey(name: 'engine_power')  int? enginePower, @JsonKey(name: 'engine_name')  String? engineName, @JsonKey(name: 'type_kuzov')  int? bodyType, @JsonKey(name: 'reg_number')  String? registrationNumber, @JsonKey(name: 'kpp')  String? transmission,  String? color,  String? description, @JsonKey(includeFromJson: false, includeToJson: false)  List<String> media)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GarageCarUpdateRequestDto() when $default != null:
return $default(_that.brand,_that.model,_that.year,_that.vin,_that.mileage,_that.drive,_that.engineType,_that.engineVolume,_that.enginePower,_that.engineName,_that.bodyType,_that.registrationNumber,_that.transmission,_that.color,_that.description,_that.media);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String brand,  String model,  int year,  String vin, @JsonKey(name: 'car_mile')  int? mileage, @JsonKey(name: 'privod')  String? drive, @JsonKey(name: 'engine_type')  String? engineType, @JsonKey(name: 'engine_vol')  double? engineVolume, @JsonKey(name: 'engine_power')  int? enginePower, @JsonKey(name: 'engine_name')  String? engineName, @JsonKey(name: 'type_kuzov')  int? bodyType, @JsonKey(name: 'reg_number')  String? registrationNumber, @JsonKey(name: 'kpp')  String? transmission,  String? color,  String? description, @JsonKey(includeFromJson: false, includeToJson: false)  List<String> media)  $default,) {final _that = this;
switch (_that) {
case _GarageCarUpdateRequestDto():
return $default(_that.brand,_that.model,_that.year,_that.vin,_that.mileage,_that.drive,_that.engineType,_that.engineVolume,_that.enginePower,_that.engineName,_that.bodyType,_that.registrationNumber,_that.transmission,_that.color,_that.description,_that.media);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String brand,  String model,  int year,  String vin, @JsonKey(name: 'car_mile')  int? mileage, @JsonKey(name: 'privod')  String? drive, @JsonKey(name: 'engine_type')  String? engineType, @JsonKey(name: 'engine_vol')  double? engineVolume, @JsonKey(name: 'engine_power')  int? enginePower, @JsonKey(name: 'engine_name')  String? engineName, @JsonKey(name: 'type_kuzov')  int? bodyType, @JsonKey(name: 'reg_number')  String? registrationNumber, @JsonKey(name: 'kpp')  String? transmission,  String? color,  String? description, @JsonKey(includeFromJson: false, includeToJson: false)  List<String> media)?  $default,) {final _that = this;
switch (_that) {
case _GarageCarUpdateRequestDto() when $default != null:
return $default(_that.brand,_that.model,_that.year,_that.vin,_that.mileage,_that.drive,_that.engineType,_that.engineVolume,_that.enginePower,_that.engineName,_that.bodyType,_that.registrationNumber,_that.transmission,_that.color,_that.description,_that.media);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GarageCarUpdateRequestDto implements GarageCarUpdateRequestDto {
  const _GarageCarUpdateRequestDto({required this.brand, required this.model, required this.year, required this.vin, @JsonKey(name: 'car_mile') this.mileage, @JsonKey(name: 'privod') this.drive, @JsonKey(name: 'engine_type') this.engineType, @JsonKey(name: 'engine_vol') this.engineVolume, @JsonKey(name: 'engine_power') this.enginePower, @JsonKey(name: 'engine_name') this.engineName, @JsonKey(name: 'type_kuzov') this.bodyType, @JsonKey(name: 'reg_number') this.registrationNumber, @JsonKey(name: 'kpp') this.transmission, this.color, this.description, @JsonKey(includeFromJson: false, includeToJson: false)  List<String> media = const []}): _media = media;
  factory _GarageCarUpdateRequestDto.fromJson(Map<String, dynamic> json) => _$GarageCarUpdateRequestDtoFromJson(json);

@override final  String brand;
@override final  String model;
@override final  int year;
@override final  String vin;
@override@JsonKey(name: 'car_mile') final  int? mileage;
@override@JsonKey(name: 'privod') final  String? drive;
@override@JsonKey(name: 'engine_type') final  String? engineType;
@override@JsonKey(name: 'engine_vol') final  double? engineVolume;
@override@JsonKey(name: 'engine_power') final  int? enginePower;
@override@JsonKey(name: 'engine_name') final  String? engineName;
@override@JsonKey(name: 'type_kuzov') final  int? bodyType;
@override@JsonKey(name: 'reg_number') final  String? registrationNumber;
@override@JsonKey(name: 'kpp') final  String? transmission;
@override final  String? color;
@override final  String? description;
 final  List<String> _media;
@override@JsonKey(includeFromJson: false, includeToJson: false) List<String> get media {
  if (_media is EqualUnmodifiableListView) return _media;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_media);
}


/// Create a copy of GarageCarUpdateRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GarageCarUpdateRequestDtoCopyWith<_GarageCarUpdateRequestDto> get copyWith => __$GarageCarUpdateRequestDtoCopyWithImpl<_GarageCarUpdateRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GarageCarUpdateRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GarageCarUpdateRequestDto&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.model, model) || other.model == model)&&(identical(other.year, year) || other.year == year)&&(identical(other.vin, vin) || other.vin == vin)&&(identical(other.mileage, mileage) || other.mileage == mileage)&&(identical(other.drive, drive) || other.drive == drive)&&(identical(other.engineType, engineType) || other.engineType == engineType)&&(identical(other.engineVolume, engineVolume) || other.engineVolume == engineVolume)&&(identical(other.enginePower, enginePower) || other.enginePower == enginePower)&&(identical(other.engineName, engineName) || other.engineName == engineName)&&(identical(other.bodyType, bodyType) || other.bodyType == bodyType)&&(identical(other.registrationNumber, registrationNumber) || other.registrationNumber == registrationNumber)&&(identical(other.transmission, transmission) || other.transmission == transmission)&&(identical(other.color, color) || other.color == color)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.media, _media));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,brand,model,year,vin,mileage,drive,engineType,engineVolume,enginePower,engineName,bodyType,registrationNumber,transmission,color,description,const DeepCollectionEquality().hash(_media));
}

@override
String toString() {
    return 'GarageCarUpdateRequestDto(brand: $brand, model: $model, year: $year, vin: $vin, mileage: $mileage, drive: $drive, engineType: $engineType, engineVolume: $engineVolume, enginePower: $enginePower, engineName: $engineName, bodyType: $bodyType, registrationNumber: $registrationNumber, transmission: $transmission, color: $color, description: $description, media: $media)';
}


}

/// @nodoc
abstract mixin class _$GarageCarUpdateRequestDtoCopyWith<$Res> implements $GarageCarUpdateRequestDtoCopyWith<$Res> {
  factory _$GarageCarUpdateRequestDtoCopyWith(_GarageCarUpdateRequestDto value, $Res Function(_GarageCarUpdateRequestDto) _then) = __$GarageCarUpdateRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String brand, String model, int year, String vin,@JsonKey(name: 'car_mile') int? mileage,@JsonKey(name: 'privod') String? drive,@JsonKey(name: 'engine_type') String? engineType,@JsonKey(name: 'engine_vol') double? engineVolume,@JsonKey(name: 'engine_power') int? enginePower,@JsonKey(name: 'engine_name') String? engineName,@JsonKey(name: 'type_kuzov') int? bodyType,@JsonKey(name: 'reg_number') String? registrationNumber,@JsonKey(name: 'kpp') String? transmission, String? color, String? description,@JsonKey(includeFromJson: false, includeToJson: false) List<String> media
});




}
/// @nodoc
class __$GarageCarUpdateRequestDtoCopyWithImpl<$Res>
    implements _$GarageCarUpdateRequestDtoCopyWith<$Res> {
  __$GarageCarUpdateRequestDtoCopyWithImpl(this._self, this._then);

  final _GarageCarUpdateRequestDto _self;
  final $Res Function(_GarageCarUpdateRequestDto) _then;

/// Create a copy of GarageCarUpdateRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? brand = null,Object? model = null,Object? year = null,Object? vin = null,Object? mileage = freezed,Object? drive = freezed,Object? engineType = freezed,Object? engineVolume = freezed,Object? enginePower = freezed,Object? engineName = freezed,Object? bodyType = freezed,Object? registrationNumber = freezed,Object? transmission = freezed,Object? color = freezed,Object? description = freezed,Object? media = null,}) {
  return _then(_GarageCarUpdateRequestDto(
brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,vin: null == vin ? _self.vin : vin // ignore: cast_nullable_to_non_nullable
as String,mileage: freezed == mileage ? _self.mileage : mileage // ignore: cast_nullable_to_non_nullable
as int?,drive: freezed == drive ? _self.drive : drive // ignore: cast_nullable_to_non_nullable
as String?,engineType: freezed == engineType ? _self.engineType : engineType // ignore: cast_nullable_to_non_nullable
as String?,engineVolume: freezed == engineVolume ? _self.engineVolume : engineVolume // ignore: cast_nullable_to_non_nullable
as double?,enginePower: freezed == enginePower ? _self.enginePower : enginePower // ignore: cast_nullable_to_non_nullable
as int?,engineName: freezed == engineName ? _self.engineName : engineName // ignore: cast_nullable_to_non_nullable
as String?,bodyType: freezed == bodyType ? _self.bodyType : bodyType // ignore: cast_nullable_to_non_nullable
as int?,registrationNumber: freezed == registrationNumber ? _self.registrationNumber : registrationNumber // ignore: cast_nullable_to_non_nullable
as String?,transmission: freezed == transmission ? _self.transmission : transmission // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,media: null == media ? _self._media : media // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
