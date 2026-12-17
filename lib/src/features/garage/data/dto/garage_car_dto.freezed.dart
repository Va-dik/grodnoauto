// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'garage_car_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GarageCarDto {

 int get id; String? get brand; String? get model;@JsonKey(fromJson: _asInt) int? get year;@JsonKey(name: 'car_mile', fromJson: _asInt) int? get mileage;@JsonKey(name: 'privod') String? get drive;@JsonKey(name: 'engine_type') String? get engineType;@JsonKey(name: 'engine_vol', fromJson: _asDouble) double? get engineVolume;@JsonKey(name: 'engine_power', fromJson: _asInt) int? get enginePower;@JsonKey(name: 'engine_name') String? get engineName;@JsonKey(name: 'type_kuzov', fromJson: _asInt) int? get bodyType;@JsonKey(name: 'reg_number') String? get registrationNumber; String? get vin; String? get kpp; String? get color; String? get description;@JsonKey(fromJson: _asStringList) List<String> get media;@JsonKey(name: 'date_view') String? get lastInspectionDate;@JsonKey(name: 'date_update_oil') String? get oilChangeDate;@JsonKey(name: 'technical_inspection_date') String? get technicalInspectionDate; Map<String, dynamic>? get data;
/// Create a copy of GarageCarDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GarageCarDtoCopyWith<GarageCarDto> get copyWith => _$GarageCarDtoCopyWithImpl<GarageCarDto>(this as GarageCarDto, _$identity);

  /// Serializes this GarageCarDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GarageCarDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GarageCarDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.mileage, _this.mileage) || other.mileage == _this.mileage)&&(identical(other.drive, _this.drive) || other.drive == _this.drive)&&(identical(other.engineType, _this.engineType) || other.engineType == _this.engineType)&&(identical(other.engineVolume, _this.engineVolume) || other.engineVolume == _this.engineVolume)&&(identical(other.enginePower, _this.enginePower) || other.enginePower == _this.enginePower)&&(identical(other.engineName, _this.engineName) || other.engineName == _this.engineName)&&(identical(other.bodyType, _this.bodyType) || other.bodyType == _this.bodyType)&&(identical(other.registrationNumber, _this.registrationNumber) || other.registrationNumber == _this.registrationNumber)&&(identical(other.vin, _this.vin) || other.vin == _this.vin)&&(identical(other.kpp, _this.kpp) || other.kpp == _this.kpp)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.media, _this.media)&&(identical(other.lastInspectionDate, _this.lastInspectionDate) || other.lastInspectionDate == _this.lastInspectionDate)&&(identical(other.oilChangeDate, _this.oilChangeDate) || other.oilChangeDate == _this.oilChangeDate)&&(identical(other.technicalInspectionDate, _this.technicalInspectionDate) || other.technicalInspectionDate == _this.technicalInspectionDate)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GarageCarDto;
  return Object.hashAll([runtimeType,_this.id,_this.brand,_this.model,_this.year,_this.mileage,_this.drive,_this.engineType,_this.engineVolume,_this.enginePower,_this.engineName,_this.bodyType,_this.registrationNumber,_this.vin,_this.kpp,_this.color,_this.description,const DeepCollectionEquality().hash(_this.media),_this.lastInspectionDate,_this.oilChangeDate,_this.technicalInspectionDate,const DeepCollectionEquality().hash(_this.data)]);
}

@override
String toString() {
  final _this = this as GarageCarDto;
  return 'GarageCarDto(id: ${_this.id}, brand: ${_this.brand}, model: ${_this.model}, year: ${_this.year}, mileage: ${_this.mileage}, drive: ${_this.drive}, engineType: ${_this.engineType}, engineVolume: ${_this.engineVolume}, enginePower: ${_this.enginePower}, engineName: ${_this.engineName}, bodyType: ${_this.bodyType}, registrationNumber: ${_this.registrationNumber}, vin: ${_this.vin}, kpp: ${_this.kpp}, color: ${_this.color}, description: ${_this.description}, media: ${_this.media}, lastInspectionDate: ${_this.lastInspectionDate}, oilChangeDate: ${_this.oilChangeDate}, technicalInspectionDate: ${_this.technicalInspectionDate}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $GarageCarDtoCopyWith<$Res>  {
  factory $GarageCarDtoCopyWith(GarageCarDto value, $Res Function(GarageCarDto) _then) = _$GarageCarDtoCopyWithImpl;
@useResult
$Res call({
 int id, String? brand, String? model,@JsonKey(fromJson: _asInt) int? year,@JsonKey(name: 'car_mile', fromJson: _asInt) int? mileage,@JsonKey(name: 'privod') String? drive,@JsonKey(name: 'engine_type') String? engineType,@JsonKey(name: 'engine_vol', fromJson: _asDouble) double? engineVolume,@JsonKey(name: 'engine_power', fromJson: _asInt) int? enginePower,@JsonKey(name: 'engine_name') String? engineName,@JsonKey(name: 'type_kuzov', fromJson: _asInt) int? bodyType,@JsonKey(name: 'reg_number') String? registrationNumber, String? vin, String? kpp, String? color, String? description,@JsonKey(fromJson: _asStringList) List<String> media,@JsonKey(name: 'date_view') String? lastInspectionDate,@JsonKey(name: 'date_update_oil') String? oilChangeDate,@JsonKey(name: 'technical_inspection_date') String? technicalInspectionDate, Map<String, dynamic>? data
});




}
/// @nodoc
class _$GarageCarDtoCopyWithImpl<$Res>
    implements $GarageCarDtoCopyWith<$Res> {
  _$GarageCarDtoCopyWithImpl(this._self, this._then);

  final GarageCarDto _self;
  final $Res Function(GarageCarDto) _then;

/// Create a copy of GarageCarDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? brand = freezed,Object? model = freezed,Object? year = freezed,Object? mileage = freezed,Object? drive = freezed,Object? engineType = freezed,Object? engineVolume = freezed,Object? enginePower = freezed,Object? engineName = freezed,Object? bodyType = freezed,Object? registrationNumber = freezed,Object? vin = freezed,Object? kpp = freezed,Object? color = freezed,Object? description = freezed,Object? media = null,Object? lastInspectionDate = freezed,Object? oilChangeDate = freezed,Object? technicalInspectionDate = freezed,Object? data = freezed,}) {
  return _then(GarageCarDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,mileage: freezed == mileage ? _self.mileage : mileage // ignore: cast_nullable_to_non_nullable
as int?,drive: freezed == drive ? _self.drive : drive // ignore: cast_nullable_to_non_nullable
as String?,engineType: freezed == engineType ? _self.engineType : engineType // ignore: cast_nullable_to_non_nullable
as String?,engineVolume: freezed == engineVolume ? _self.engineVolume : engineVolume // ignore: cast_nullable_to_non_nullable
as double?,enginePower: freezed == enginePower ? _self.enginePower : enginePower // ignore: cast_nullable_to_non_nullable
as int?,engineName: freezed == engineName ? _self.engineName : engineName // ignore: cast_nullable_to_non_nullable
as String?,bodyType: freezed == bodyType ? _self.bodyType : bodyType // ignore: cast_nullable_to_non_nullable
as int?,registrationNumber: freezed == registrationNumber ? _self.registrationNumber : registrationNumber // ignore: cast_nullable_to_non_nullable
as String?,vin: freezed == vin ? _self.vin : vin // ignore: cast_nullable_to_non_nullable
as String?,kpp: freezed == kpp ? _self.kpp : kpp // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as List<String>,lastInspectionDate: freezed == lastInspectionDate ? _self.lastInspectionDate : lastInspectionDate // ignore: cast_nullable_to_non_nullable
as String?,oilChangeDate: freezed == oilChangeDate ? _self.oilChangeDate : oilChangeDate // ignore: cast_nullable_to_non_nullable
as String?,technicalInspectionDate: freezed == technicalInspectionDate ? _self.technicalInspectionDate : technicalInspectionDate // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [GarageCarDto].
extension GarageCarDtoPatterns on GarageCarDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GarageCarDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GarageCarDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GarageCarDto value)  $default,){
final _that = this;
switch (_that) {
case _GarageCarDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GarageCarDto value)?  $default,){
final _that = this;
switch (_that) {
case _GarageCarDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? brand,  String? model, @JsonKey(fromJson: _asInt)  int? year, @JsonKey(name: 'car_mile', fromJson: _asInt)  int? mileage, @JsonKey(name: 'privod')  String? drive, @JsonKey(name: 'engine_type')  String? engineType, @JsonKey(name: 'engine_vol', fromJson: _asDouble)  double? engineVolume, @JsonKey(name: 'engine_power', fromJson: _asInt)  int? enginePower, @JsonKey(name: 'engine_name')  String? engineName, @JsonKey(name: 'type_kuzov', fromJson: _asInt)  int? bodyType, @JsonKey(name: 'reg_number')  String? registrationNumber,  String? vin,  String? kpp,  String? color,  String? description, @JsonKey(fromJson: _asStringList)  List<String> media, @JsonKey(name: 'date_view')  String? lastInspectionDate, @JsonKey(name: 'date_update_oil')  String? oilChangeDate, @JsonKey(name: 'technical_inspection_date')  String? technicalInspectionDate,  Map<String, dynamic>? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GarageCarDto() when $default != null:
return $default(_that.id,_that.brand,_that.model,_that.year,_that.mileage,_that.drive,_that.engineType,_that.engineVolume,_that.enginePower,_that.engineName,_that.bodyType,_that.registrationNumber,_that.vin,_that.kpp,_that.color,_that.description,_that.media,_that.lastInspectionDate,_that.oilChangeDate,_that.technicalInspectionDate,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? brand,  String? model, @JsonKey(fromJson: _asInt)  int? year, @JsonKey(name: 'car_mile', fromJson: _asInt)  int? mileage, @JsonKey(name: 'privod')  String? drive, @JsonKey(name: 'engine_type')  String? engineType, @JsonKey(name: 'engine_vol', fromJson: _asDouble)  double? engineVolume, @JsonKey(name: 'engine_power', fromJson: _asInt)  int? enginePower, @JsonKey(name: 'engine_name')  String? engineName, @JsonKey(name: 'type_kuzov', fromJson: _asInt)  int? bodyType, @JsonKey(name: 'reg_number')  String? registrationNumber,  String? vin,  String? kpp,  String? color,  String? description, @JsonKey(fromJson: _asStringList)  List<String> media, @JsonKey(name: 'date_view')  String? lastInspectionDate, @JsonKey(name: 'date_update_oil')  String? oilChangeDate, @JsonKey(name: 'technical_inspection_date')  String? technicalInspectionDate,  Map<String, dynamic>? data)  $default,) {final _that = this;
switch (_that) {
case _GarageCarDto():
return $default(_that.id,_that.brand,_that.model,_that.year,_that.mileage,_that.drive,_that.engineType,_that.engineVolume,_that.enginePower,_that.engineName,_that.bodyType,_that.registrationNumber,_that.vin,_that.kpp,_that.color,_that.description,_that.media,_that.lastInspectionDate,_that.oilChangeDate,_that.technicalInspectionDate,_that.data);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? brand,  String? model, @JsonKey(fromJson: _asInt)  int? year, @JsonKey(name: 'car_mile', fromJson: _asInt)  int? mileage, @JsonKey(name: 'privod')  String? drive, @JsonKey(name: 'engine_type')  String? engineType, @JsonKey(name: 'engine_vol', fromJson: _asDouble)  double? engineVolume, @JsonKey(name: 'engine_power', fromJson: _asInt)  int? enginePower, @JsonKey(name: 'engine_name')  String? engineName, @JsonKey(name: 'type_kuzov', fromJson: _asInt)  int? bodyType, @JsonKey(name: 'reg_number')  String? registrationNumber,  String? vin,  String? kpp,  String? color,  String? description, @JsonKey(fromJson: _asStringList)  List<String> media, @JsonKey(name: 'date_view')  String? lastInspectionDate, @JsonKey(name: 'date_update_oil')  String? oilChangeDate, @JsonKey(name: 'technical_inspection_date')  String? technicalInspectionDate,  Map<String, dynamic>? data)?  $default,) {final _that = this;
switch (_that) {
case _GarageCarDto() when $default != null:
return $default(_that.id,_that.brand,_that.model,_that.year,_that.mileage,_that.drive,_that.engineType,_that.engineVolume,_that.enginePower,_that.engineName,_that.bodyType,_that.registrationNumber,_that.vin,_that.kpp,_that.color,_that.description,_that.media,_that.lastInspectionDate,_that.oilChangeDate,_that.technicalInspectionDate,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GarageCarDto implements GarageCarDto {
  const _GarageCarDto({required this.id, this.brand, this.model, @JsonKey(fromJson: _asInt) this.year, @JsonKey(name: 'car_mile', fromJson: _asInt) this.mileage, @JsonKey(name: 'privod') this.drive, @JsonKey(name: 'engine_type') this.engineType, @JsonKey(name: 'engine_vol', fromJson: _asDouble) this.engineVolume, @JsonKey(name: 'engine_power', fromJson: _asInt) this.enginePower, @JsonKey(name: 'engine_name') this.engineName, @JsonKey(name: 'type_kuzov', fromJson: _asInt) this.bodyType, @JsonKey(name: 'reg_number') this.registrationNumber, this.vin, this.kpp, this.color, this.description, @JsonKey(fromJson: _asStringList)  List<String> media = const [], @JsonKey(name: 'date_view') this.lastInspectionDate, @JsonKey(name: 'date_update_oil') this.oilChangeDate, @JsonKey(name: 'technical_inspection_date') this.technicalInspectionDate,  Map<String, dynamic>? data}): _media = media,_data = data;
  factory _GarageCarDto.fromJson(Map<String, dynamic> json) => _$GarageCarDtoFromJson(json);

@override final  int id;
@override final  String? brand;
@override final  String? model;
@override@JsonKey(fromJson: _asInt) final  int? year;
@override@JsonKey(name: 'car_mile', fromJson: _asInt) final  int? mileage;
@override@JsonKey(name: 'privod') final  String? drive;
@override@JsonKey(name: 'engine_type') final  String? engineType;
@override@JsonKey(name: 'engine_vol', fromJson: _asDouble) final  double? engineVolume;
@override@JsonKey(name: 'engine_power', fromJson: _asInt) final  int? enginePower;
@override@JsonKey(name: 'engine_name') final  String? engineName;
@override@JsonKey(name: 'type_kuzov', fromJson: _asInt) final  int? bodyType;
@override@JsonKey(name: 'reg_number') final  String? registrationNumber;
@override final  String? vin;
@override final  String? kpp;
@override final  String? color;
@override final  String? description;
 final  List<String> _media;
@override@JsonKey(fromJson: _asStringList) List<String> get media {
  if (_media is EqualUnmodifiableListView) return _media;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_media);
}

@override@JsonKey(name: 'date_view') final  String? lastInspectionDate;
@override@JsonKey(name: 'date_update_oil') final  String? oilChangeDate;
@override@JsonKey(name: 'technical_inspection_date') final  String? technicalInspectionDate;
 final  Map<String, dynamic>? _data;
@override Map<String, dynamic>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of GarageCarDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GarageCarDtoCopyWith<_GarageCarDto> get copyWith => __$GarageCarDtoCopyWithImpl<_GarageCarDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GarageCarDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GarageCarDto&&(identical(other.id, id) || other.id == id)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.model, model) || other.model == model)&&(identical(other.year, year) || other.year == year)&&(identical(other.mileage, mileage) || other.mileage == mileage)&&(identical(other.drive, drive) || other.drive == drive)&&(identical(other.engineType, engineType) || other.engineType == engineType)&&(identical(other.engineVolume, engineVolume) || other.engineVolume == engineVolume)&&(identical(other.enginePower, enginePower) || other.enginePower == enginePower)&&(identical(other.engineName, engineName) || other.engineName == engineName)&&(identical(other.bodyType, bodyType) || other.bodyType == bodyType)&&(identical(other.registrationNumber, registrationNumber) || other.registrationNumber == registrationNumber)&&(identical(other.vin, vin) || other.vin == vin)&&(identical(other.kpp, kpp) || other.kpp == kpp)&&(identical(other.color, color) || other.color == color)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.media, _media)&&(identical(other.lastInspectionDate, lastInspectionDate) || other.lastInspectionDate == lastInspectionDate)&&(identical(other.oilChangeDate, oilChangeDate) || other.oilChangeDate == oilChangeDate)&&(identical(other.technicalInspectionDate, technicalInspectionDate) || other.technicalInspectionDate == technicalInspectionDate)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,brand,model,year,mileage,drive,engineType,engineVolume,enginePower,engineName,bodyType,registrationNumber,vin,kpp,color,description,const DeepCollectionEquality().hash(_media),lastInspectionDate,oilChangeDate,technicalInspectionDate,const DeepCollectionEquality().hash(_data)]);
}

@override
String toString() {
    return 'GarageCarDto(id: $id, brand: $brand, model: $model, year: $year, mileage: $mileage, drive: $drive, engineType: $engineType, engineVolume: $engineVolume, enginePower: $enginePower, engineName: $engineName, bodyType: $bodyType, registrationNumber: $registrationNumber, vin: $vin, kpp: $kpp, color: $color, description: $description, media: $media, lastInspectionDate: $lastInspectionDate, oilChangeDate: $oilChangeDate, technicalInspectionDate: $technicalInspectionDate, data: $data)';
}


}

/// @nodoc
abstract mixin class _$GarageCarDtoCopyWith<$Res> implements $GarageCarDtoCopyWith<$Res> {
  factory _$GarageCarDtoCopyWith(_GarageCarDto value, $Res Function(_GarageCarDto) _then) = __$GarageCarDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String? brand, String? model,@JsonKey(fromJson: _asInt) int? year,@JsonKey(name: 'car_mile', fromJson: _asInt) int? mileage,@JsonKey(name: 'privod') String? drive,@JsonKey(name: 'engine_type') String? engineType,@JsonKey(name: 'engine_vol', fromJson: _asDouble) double? engineVolume,@JsonKey(name: 'engine_power', fromJson: _asInt) int? enginePower,@JsonKey(name: 'engine_name') String? engineName,@JsonKey(name: 'type_kuzov', fromJson: _asInt) int? bodyType,@JsonKey(name: 'reg_number') String? registrationNumber, String? vin, String? kpp, String? color, String? description,@JsonKey(fromJson: _asStringList) List<String> media,@JsonKey(name: 'date_view') String? lastInspectionDate,@JsonKey(name: 'date_update_oil') String? oilChangeDate,@JsonKey(name: 'technical_inspection_date') String? technicalInspectionDate, Map<String, dynamic>? data
});




}
/// @nodoc
class __$GarageCarDtoCopyWithImpl<$Res>
    implements _$GarageCarDtoCopyWith<$Res> {
  __$GarageCarDtoCopyWithImpl(this._self, this._then);

  final _GarageCarDto _self;
  final $Res Function(_GarageCarDto) _then;

/// Create a copy of GarageCarDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? brand = freezed,Object? model = freezed,Object? year = freezed,Object? mileage = freezed,Object? drive = freezed,Object? engineType = freezed,Object? engineVolume = freezed,Object? enginePower = freezed,Object? engineName = freezed,Object? bodyType = freezed,Object? registrationNumber = freezed,Object? vin = freezed,Object? kpp = freezed,Object? color = freezed,Object? description = freezed,Object? media = null,Object? lastInspectionDate = freezed,Object? oilChangeDate = freezed,Object? technicalInspectionDate = freezed,Object? data = freezed,}) {
  return _then(_GarageCarDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,year: freezed == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int?,mileage: freezed == mileage ? _self.mileage : mileage // ignore: cast_nullable_to_non_nullable
as int?,drive: freezed == drive ? _self.drive : drive // ignore: cast_nullable_to_non_nullable
as String?,engineType: freezed == engineType ? _self.engineType : engineType // ignore: cast_nullable_to_non_nullable
as String?,engineVolume: freezed == engineVolume ? _self.engineVolume : engineVolume // ignore: cast_nullable_to_non_nullable
as double?,enginePower: freezed == enginePower ? _self.enginePower : enginePower // ignore: cast_nullable_to_non_nullable
as int?,engineName: freezed == engineName ? _self.engineName : engineName // ignore: cast_nullable_to_non_nullable
as String?,bodyType: freezed == bodyType ? _self.bodyType : bodyType // ignore: cast_nullable_to_non_nullable
as int?,registrationNumber: freezed == registrationNumber ? _self.registrationNumber : registrationNumber // ignore: cast_nullable_to_non_nullable
as String?,vin: freezed == vin ? _self.vin : vin // ignore: cast_nullable_to_non_nullable
as String?,kpp: freezed == kpp ? _self.kpp : kpp // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,media: null == media ? _self._media : media // ignore: cast_nullable_to_non_nullable
as List<String>,lastInspectionDate: freezed == lastInspectionDate ? _self.lastInspectionDate : lastInspectionDate // ignore: cast_nullable_to_non_nullable
as String?,oilChangeDate: freezed == oilChangeDate ? _self.oilChangeDate : oilChangeDate // ignore: cast_nullable_to_non_nullable
as String?,technicalInspectionDate: freezed == technicalInspectionDate ? _self.technicalInspectionDate : technicalInspectionDate // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}


/// @nodoc
mixin _$GarageListResponseDto {

 bool get success; GarageListDataDto? get data; String? get message;
/// Create a copy of GarageListResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GarageListResponseDtoCopyWith<GarageListResponseDto> get copyWith => _$GarageListResponseDtoCopyWithImpl<GarageListResponseDto>(this as GarageListResponseDto, _$identity);

  /// Serializes this GarageListResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GarageListResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GarageListResponseDto&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.data, _this.data) || other.data == _this.data)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GarageListResponseDto;
  return Object.hash(runtimeType,_this.success,_this.data,_this.message);
}

@override
String toString() {
  final _this = this as GarageListResponseDto;
  return 'GarageListResponseDto(success: ${_this.success}, data: ${_this.data}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $GarageListResponseDtoCopyWith<$Res>  {
  factory $GarageListResponseDtoCopyWith(GarageListResponseDto value, $Res Function(GarageListResponseDto) _then) = _$GarageListResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool success, GarageListDataDto? data, String? message
});


$GarageListDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$GarageListResponseDtoCopyWithImpl<$Res>
    implements $GarageListResponseDtoCopyWith<$Res> {
  _$GarageListResponseDtoCopyWithImpl(this._self, this._then);

  final GarageListResponseDto _self;
  final $Res Function(GarageListResponseDto) _then;

/// Create a copy of GarageListResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? data = freezed,Object? message = freezed,}) {
  return _then(GarageListResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as GarageListDataDto?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of GarageListResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GarageListDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $GarageListDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [GarageListResponseDto].
extension GarageListResponseDtoPatterns on GarageListResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GarageListResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GarageListResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GarageListResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _GarageListResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GarageListResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _GarageListResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  GarageListDataDto? data,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GarageListResponseDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  GarageListDataDto? data,  String? message)  $default,) {final _that = this;
switch (_that) {
case _GarageListResponseDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  GarageListDataDto? data,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _GarageListResponseDto() when $default != null:
return $default(_that.success,_that.data,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GarageListResponseDto implements GarageListResponseDto {
  const _GarageListResponseDto({required this.success, this.data, this.message});
  factory _GarageListResponseDto.fromJson(Map<String, dynamic> json) => _$GarageListResponseDtoFromJson(json);

@override final  bool success;
@override final  GarageListDataDto? data;
@override final  String? message;

/// Create a copy of GarageListResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GarageListResponseDtoCopyWith<_GarageListResponseDto> get copyWith => __$GarageListResponseDtoCopyWithImpl<_GarageListResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GarageListResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GarageListResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.data, data) || other.data == data)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,data,message);
}

@override
String toString() {
    return 'GarageListResponseDto(success: $success, data: $data, message: $message)';
}


}

/// @nodoc
abstract mixin class _$GarageListResponseDtoCopyWith<$Res> implements $GarageListResponseDtoCopyWith<$Res> {
  factory _$GarageListResponseDtoCopyWith(_GarageListResponseDto value, $Res Function(_GarageListResponseDto) _then) = __$GarageListResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool success, GarageListDataDto? data, String? message
});


@override $GarageListDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$GarageListResponseDtoCopyWithImpl<$Res>
    implements _$GarageListResponseDtoCopyWith<$Res> {
  __$GarageListResponseDtoCopyWithImpl(this._self, this._then);

  final _GarageListResponseDto _self;
  final $Res Function(_GarageListResponseDto) _then;

/// Create a copy of GarageListResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? data = freezed,Object? message = freezed,}) {
  return _then(_GarageListResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as GarageListDataDto?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of GarageListResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GarageListDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $GarageListDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$GarageListDataDto {

 List<GarageCarDto> get autos;
/// Create a copy of GarageListDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GarageListDataDtoCopyWith<GarageListDataDto> get copyWith => _$GarageListDataDtoCopyWithImpl<GarageListDataDto>(this as GarageListDataDto, _$identity);

  /// Serializes this GarageListDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GarageListDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GarageListDataDto&&const DeepCollectionEquality().equals(other.autos, _this.autos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GarageListDataDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.autos));
}

@override
String toString() {
  final _this = this as GarageListDataDto;
  return 'GarageListDataDto(autos: ${_this.autos})';
}


}

/// @nodoc
abstract mixin class $GarageListDataDtoCopyWith<$Res>  {
  factory $GarageListDataDtoCopyWith(GarageListDataDto value, $Res Function(GarageListDataDto) _then) = _$GarageListDataDtoCopyWithImpl;
@useResult
$Res call({
 List<GarageCarDto> autos
});




}
/// @nodoc
class _$GarageListDataDtoCopyWithImpl<$Res>
    implements $GarageListDataDtoCopyWith<$Res> {
  _$GarageListDataDtoCopyWithImpl(this._self, this._then);

  final GarageListDataDto _self;
  final $Res Function(GarageListDataDto) _then;

/// Create a copy of GarageListDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? autos = null,}) {
  return _then(GarageListDataDto(
autos: null == autos ? _self.autos : autos // ignore: cast_nullable_to_non_nullable
as List<GarageCarDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [GarageListDataDto].
extension GarageListDataDtoPatterns on GarageListDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GarageListDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GarageListDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GarageListDataDto value)  $default,){
final _that = this;
switch (_that) {
case _GarageListDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GarageListDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _GarageListDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<GarageCarDto> autos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GarageListDataDto() when $default != null:
return $default(_that.autos);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<GarageCarDto> autos)  $default,) {final _that = this;
switch (_that) {
case _GarageListDataDto():
return $default(_that.autos);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<GarageCarDto> autos)?  $default,) {final _that = this;
switch (_that) {
case _GarageListDataDto() when $default != null:
return $default(_that.autos);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GarageListDataDto implements GarageListDataDto {
  const _GarageListDataDto({ List<GarageCarDto> autos = const []}): _autos = autos;
  factory _GarageListDataDto.fromJson(Map<String, dynamic> json) => _$GarageListDataDtoFromJson(json);

 final  List<GarageCarDto> _autos;
@override@JsonKey() List<GarageCarDto> get autos {
  if (_autos is EqualUnmodifiableListView) return _autos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_autos);
}


/// Create a copy of GarageListDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GarageListDataDtoCopyWith<_GarageListDataDto> get copyWith => __$GarageListDataDtoCopyWithImpl<_GarageListDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GarageListDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GarageListDataDto&&const DeepCollectionEquality().equals(other.autos, _autos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_autos));
}

@override
String toString() {
    return 'GarageListDataDto(autos: $autos)';
}


}

/// @nodoc
abstract mixin class _$GarageListDataDtoCopyWith<$Res> implements $GarageListDataDtoCopyWith<$Res> {
  factory _$GarageListDataDtoCopyWith(_GarageListDataDto value, $Res Function(_GarageListDataDto) _then) = __$GarageListDataDtoCopyWithImpl;
@override @useResult
$Res call({
 List<GarageCarDto> autos
});




}
/// @nodoc
class __$GarageListDataDtoCopyWithImpl<$Res>
    implements _$GarageListDataDtoCopyWith<$Res> {
  __$GarageListDataDtoCopyWithImpl(this._self, this._then);

  final _GarageListDataDto _self;
  final $Res Function(_GarageListDataDto) _then;

/// Create a copy of GarageListDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? autos = null,}) {
  return _then(_GarageListDataDto(
autos: null == autos ? _self._autos : autos // ignore: cast_nullable_to_non_nullable
as List<GarageCarDto>,
  ));
}


}


/// @nodoc
mixin _$GarageCarResponseDto {

 bool get success; GarageCarDataDto? get data; String? get message;
/// Create a copy of GarageCarResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GarageCarResponseDtoCopyWith<GarageCarResponseDto> get copyWith => _$GarageCarResponseDtoCopyWithImpl<GarageCarResponseDto>(this as GarageCarResponseDto, _$identity);

  /// Serializes this GarageCarResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GarageCarResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GarageCarResponseDto&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.data, _this.data) || other.data == _this.data)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GarageCarResponseDto;
  return Object.hash(runtimeType,_this.success,_this.data,_this.message);
}

@override
String toString() {
  final _this = this as GarageCarResponseDto;
  return 'GarageCarResponseDto(success: ${_this.success}, data: ${_this.data}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $GarageCarResponseDtoCopyWith<$Res>  {
  factory $GarageCarResponseDtoCopyWith(GarageCarResponseDto value, $Res Function(GarageCarResponseDto) _then) = _$GarageCarResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool success, GarageCarDataDto? data, String? message
});


$GarageCarDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$GarageCarResponseDtoCopyWithImpl<$Res>
    implements $GarageCarResponseDtoCopyWith<$Res> {
  _$GarageCarResponseDtoCopyWithImpl(this._self, this._then);

  final GarageCarResponseDto _self;
  final $Res Function(GarageCarResponseDto) _then;

/// Create a copy of GarageCarResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? data = freezed,Object? message = freezed,}) {
  return _then(GarageCarResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as GarageCarDataDto?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of GarageCarResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GarageCarDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $GarageCarDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [GarageCarResponseDto].
extension GarageCarResponseDtoPatterns on GarageCarResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GarageCarResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GarageCarResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GarageCarResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _GarageCarResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GarageCarResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _GarageCarResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  GarageCarDataDto? data,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GarageCarResponseDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  GarageCarDataDto? data,  String? message)  $default,) {final _that = this;
switch (_that) {
case _GarageCarResponseDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  GarageCarDataDto? data,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _GarageCarResponseDto() when $default != null:
return $default(_that.success,_that.data,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GarageCarResponseDto implements GarageCarResponseDto {
  const _GarageCarResponseDto({required this.success, this.data, this.message});
  factory _GarageCarResponseDto.fromJson(Map<String, dynamic> json) => _$GarageCarResponseDtoFromJson(json);

@override final  bool success;
@override final  GarageCarDataDto? data;
@override final  String? message;

/// Create a copy of GarageCarResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GarageCarResponseDtoCopyWith<_GarageCarResponseDto> get copyWith => __$GarageCarResponseDtoCopyWithImpl<_GarageCarResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GarageCarResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GarageCarResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.data, data) || other.data == data)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,data,message);
}

@override
String toString() {
    return 'GarageCarResponseDto(success: $success, data: $data, message: $message)';
}


}

/// @nodoc
abstract mixin class _$GarageCarResponseDtoCopyWith<$Res> implements $GarageCarResponseDtoCopyWith<$Res> {
  factory _$GarageCarResponseDtoCopyWith(_GarageCarResponseDto value, $Res Function(_GarageCarResponseDto) _then) = __$GarageCarResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool success, GarageCarDataDto? data, String? message
});


@override $GarageCarDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$GarageCarResponseDtoCopyWithImpl<$Res>
    implements _$GarageCarResponseDtoCopyWith<$Res> {
  __$GarageCarResponseDtoCopyWithImpl(this._self, this._then);

  final _GarageCarResponseDto _self;
  final $Res Function(_GarageCarResponseDto) _then;

/// Create a copy of GarageCarResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? data = freezed,Object? message = freezed,}) {
  return _then(_GarageCarResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as GarageCarDataDto?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of GarageCarResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GarageCarDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $GarageCarDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$GarageCarDataDto {

 GarageCarDto? get auto;
/// Create a copy of GarageCarDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GarageCarDataDtoCopyWith<GarageCarDataDto> get copyWith => _$GarageCarDataDtoCopyWithImpl<GarageCarDataDto>(this as GarageCarDataDto, _$identity);

  /// Serializes this GarageCarDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GarageCarDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GarageCarDataDto&&(identical(other.auto, _this.auto) || other.auto == _this.auto));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GarageCarDataDto;
  return Object.hash(runtimeType,_this.auto);
}

@override
String toString() {
  final _this = this as GarageCarDataDto;
  return 'GarageCarDataDto(auto: ${_this.auto})';
}


}

/// @nodoc
abstract mixin class $GarageCarDataDtoCopyWith<$Res>  {
  factory $GarageCarDataDtoCopyWith(GarageCarDataDto value, $Res Function(GarageCarDataDto) _then) = _$GarageCarDataDtoCopyWithImpl;
@useResult
$Res call({
 GarageCarDto? auto
});


$GarageCarDtoCopyWith<$Res>? get auto;

}
/// @nodoc
class _$GarageCarDataDtoCopyWithImpl<$Res>
    implements $GarageCarDataDtoCopyWith<$Res> {
  _$GarageCarDataDtoCopyWithImpl(this._self, this._then);

  final GarageCarDataDto _self;
  final $Res Function(GarageCarDataDto) _then;

/// Create a copy of GarageCarDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? auto = freezed,}) {
  return _then(GarageCarDataDto(
auto: freezed == auto ? _self.auto : auto // ignore: cast_nullable_to_non_nullable
as GarageCarDto?,
  ));
}
/// Create a copy of GarageCarDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GarageCarDtoCopyWith<$Res>? get auto {
    if (_self.auto == null) {
    return null;
  }

  return $GarageCarDtoCopyWith<$Res>(_self.auto!, (value) {
    return _then(_self.copyWith(auto: value));
  });
}
}


/// Adds pattern-matching-related methods to [GarageCarDataDto].
extension GarageCarDataDtoPatterns on GarageCarDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GarageCarDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GarageCarDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GarageCarDataDto value)  $default,){
final _that = this;
switch (_that) {
case _GarageCarDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GarageCarDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _GarageCarDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GarageCarDto? auto)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GarageCarDataDto() when $default != null:
return $default(_that.auto);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GarageCarDto? auto)  $default,) {final _that = this;
switch (_that) {
case _GarageCarDataDto():
return $default(_that.auto);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GarageCarDto? auto)?  $default,) {final _that = this;
switch (_that) {
case _GarageCarDataDto() when $default != null:
return $default(_that.auto);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GarageCarDataDto implements GarageCarDataDto {
  const _GarageCarDataDto({this.auto});
  factory _GarageCarDataDto.fromJson(Map<String, dynamic> json) => _$GarageCarDataDtoFromJson(json);

@override final  GarageCarDto? auto;

/// Create a copy of GarageCarDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GarageCarDataDtoCopyWith<_GarageCarDataDto> get copyWith => __$GarageCarDataDtoCopyWithImpl<_GarageCarDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GarageCarDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GarageCarDataDto&&(identical(other.auto, auto) || other.auto == auto));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,auto);
}

@override
String toString() {
    return 'GarageCarDataDto(auto: $auto)';
}


}

/// @nodoc
abstract mixin class _$GarageCarDataDtoCopyWith<$Res> implements $GarageCarDataDtoCopyWith<$Res> {
  factory _$GarageCarDataDtoCopyWith(_GarageCarDataDto value, $Res Function(_GarageCarDataDto) _then) = __$GarageCarDataDtoCopyWithImpl;
@override @useResult
$Res call({
 GarageCarDto? auto
});


@override $GarageCarDtoCopyWith<$Res>? get auto;

}
/// @nodoc
class __$GarageCarDataDtoCopyWithImpl<$Res>
    implements _$GarageCarDataDtoCopyWith<$Res> {
  __$GarageCarDataDtoCopyWithImpl(this._self, this._then);

  final _GarageCarDataDto _self;
  final $Res Function(_GarageCarDataDto) _then;

/// Create a copy of GarageCarDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? auto = freezed,}) {
  return _then(_GarageCarDataDto(
auto: freezed == auto ? _self.auto : auto // ignore: cast_nullable_to_non_nullable
as GarageCarDto?,
  ));
}

/// Create a copy of GarageCarDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GarageCarDtoCopyWith<$Res>? get auto {
    if (_self.auto == null) {
    return null;
  }

  return $GarageCarDtoCopyWith<$Res>(_self.auto!, (value) {
    return _then(_self.copyWith(auto: value));
  });
}
}


/// @nodoc
mixin _$GarageActionResponseDto {

 bool get success; String? get message; String? get error;
/// Create a copy of GarageActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GarageActionResponseDtoCopyWith<GarageActionResponseDto> get copyWith => _$GarageActionResponseDtoCopyWithImpl<GarageActionResponseDto>(this as GarageActionResponseDto, _$identity);

  /// Serializes this GarageActionResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GarageActionResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GarageActionResponseDto&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.error, _this.error) || other.error == _this.error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GarageActionResponseDto;
  return Object.hash(runtimeType,_this.success,_this.message,_this.error);
}

@override
String toString() {
  final _this = this as GarageActionResponseDto;
  return 'GarageActionResponseDto(success: ${_this.success}, message: ${_this.message}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $GarageActionResponseDtoCopyWith<$Res>  {
  factory $GarageActionResponseDtoCopyWith(GarageActionResponseDto value, $Res Function(GarageActionResponseDto) _then) = _$GarageActionResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool success, String? message, String? error
});




}
/// @nodoc
class _$GarageActionResponseDtoCopyWithImpl<$Res>
    implements $GarageActionResponseDtoCopyWith<$Res> {
  _$GarageActionResponseDtoCopyWithImpl(this._self, this._then);

  final GarageActionResponseDto _self;
  final $Res Function(GarageActionResponseDto) _then;

/// Create a copy of GarageActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = null,Object? message = freezed,Object? error = freezed,}) {
  return _then(GarageActionResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GarageActionResponseDto].
extension GarageActionResponseDtoPatterns on GarageActionResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GarageActionResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GarageActionResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GarageActionResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _GarageActionResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GarageActionResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _GarageActionResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool success,  String? message,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GarageActionResponseDto() when $default != null:
return $default(_that.success,_that.message,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool success,  String? message,  String? error)  $default,) {final _that = this;
switch (_that) {
case _GarageActionResponseDto():
return $default(_that.success,_that.message,_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool success,  String? message,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _GarageActionResponseDto() when $default != null:
return $default(_that.success,_that.message,_that.error);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GarageActionResponseDto implements GarageActionResponseDto {
  const _GarageActionResponseDto({required this.success, this.message, this.error});
  factory _GarageActionResponseDto.fromJson(Map<String, dynamic> json) => _$GarageActionResponseDtoFromJson(json);

@override final  bool success;
@override final  String? message;
@override final  String? error;

/// Create a copy of GarageActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GarageActionResponseDtoCopyWith<_GarageActionResponseDto> get copyWith => __$GarageActionResponseDtoCopyWithImpl<_GarageActionResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GarageActionResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GarageActionResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.message, message) || other.message == message)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,message,error);
}

@override
String toString() {
    return 'GarageActionResponseDto(success: $success, message: $message, error: $error)';
}


}

/// @nodoc
abstract mixin class _$GarageActionResponseDtoCopyWith<$Res> implements $GarageActionResponseDtoCopyWith<$Res> {
  factory _$GarageActionResponseDtoCopyWith(_GarageActionResponseDto value, $Res Function(_GarageActionResponseDto) _then) = __$GarageActionResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool success, String? message, String? error
});




}
/// @nodoc
class __$GarageActionResponseDtoCopyWithImpl<$Res>
    implements _$GarageActionResponseDtoCopyWith<$Res> {
  __$GarageActionResponseDtoCopyWithImpl(this._self, this._then);

  final _GarageActionResponseDto _self;
  final $Res Function(_GarageActionResponseDto) _then;

/// Create a copy of GarageActionResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = null,Object? message = freezed,Object? error = freezed,}) {
  return _then(_GarageActionResponseDto(
success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
