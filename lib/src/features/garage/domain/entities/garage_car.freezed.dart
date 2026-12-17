// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'garage_car.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GarageCar {

 int get id; String? get brand; String? get model; int? get year; int? get mileage; String? get drive; String? get engineType; double? get engineVolume; int? get enginePower; String? get engineName; int? get bodyType; String? get registrationNumber; String? get vin; String? get transmission; String? get color; String? get description; List<String> get media; String? get lastInspectionDate; String? get oilChangeDate; String? get technicalInspectionDate; Map<String, dynamic>? get extraData;
/// Create a copy of GarageCar
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GarageCarCopyWith<GarageCar> get copyWith => _$GarageCarCopyWithImpl<GarageCar>(this as GarageCar, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GarageCar;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GarageCar&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.mileage, _this.mileage) || other.mileage == _this.mileage)&&(identical(other.drive, _this.drive) || other.drive == _this.drive)&&(identical(other.engineType, _this.engineType) || other.engineType == _this.engineType)&&(identical(other.engineVolume, _this.engineVolume) || other.engineVolume == _this.engineVolume)&&(identical(other.enginePower, _this.enginePower) || other.enginePower == _this.enginePower)&&(identical(other.engineName, _this.engineName) || other.engineName == _this.engineName)&&(identical(other.bodyType, _this.bodyType) || other.bodyType == _this.bodyType)&&(identical(other.registrationNumber, _this.registrationNumber) || other.registrationNumber == _this.registrationNumber)&&(identical(other.vin, _this.vin) || other.vin == _this.vin)&&(identical(other.transmission, _this.transmission) || other.transmission == _this.transmission)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.media, _this.media)&&(identical(other.lastInspectionDate, _this.lastInspectionDate) || other.lastInspectionDate == _this.lastInspectionDate)&&(identical(other.oilChangeDate, _this.oilChangeDate) || other.oilChangeDate == _this.oilChangeDate)&&(identical(other.technicalInspectionDate, _this.technicalInspectionDate) || other.technicalInspectionDate == _this.technicalInspectionDate)&&const DeepCollectionEquality().equals(other.extraData, _this.extraData));
}


@override
int get hashCode {
  final _this = this as GarageCar;
  return Object.hashAll([runtimeType,_this.id,_this.brand,_this.model,_this.year,_this.mileage,_this.drive,_this.engineType,_this.engineVolume,_this.enginePower,_this.engineName,_this.bodyType,_this.registrationNumber,_this.vin,_this.transmission,_this.color,_this.description,const DeepCollectionEquality().hash(_this.media),_this.lastInspectionDate,_this.oilChangeDate,_this.technicalInspectionDate,const DeepCollectionEquality().hash(_this.extraData)]);
}

@override
String toString() {
  final _this = this as GarageCar;
  return 'GarageCar(id: ${_this.id}, brand: ${_this.brand}, model: ${_this.model}, year: ${_this.year}, mileage: ${_this.mileage}, drive: ${_this.drive}, engineType: ${_this.engineType}, engineVolume: ${_this.engineVolume}, enginePower: ${_this.enginePower}, engineName: ${_this.engineName}, bodyType: ${_this.bodyType}, registrationNumber: ${_this.registrationNumber}, vin: ${_this.vin}, transmission: ${_this.transmission}, color: ${_this.color}, description: ${_this.description}, media: ${_this.media}, lastInspectionDate: ${_this.lastInspectionDate}, oilChangeDate: ${_this.oilChangeDate}, technicalInspectionDate: ${_this.technicalInspectionDate}, extraData: ${_this.extraData})';
}


}

/// @nodoc
abstract mixin class $GarageCarCopyWith<$Res>  {
  factory $GarageCarCopyWith(GarageCar value, $Res Function(GarageCar) _then) = _$GarageCarCopyWithImpl;
@useResult
$Res call({
 int id, String? brand, String? model, int? year, int? mileage, String? drive, String? engineType, double? engineVolume, int? enginePower, String? engineName, int? bodyType, String? registrationNumber, String? vin, String? transmission, String? color, String? description, List<String> media, String? lastInspectionDate, String? oilChangeDate, String? technicalInspectionDate, Map<String, dynamic>? extraData
});




}
/// @nodoc
class _$GarageCarCopyWithImpl<$Res>
    implements $GarageCarCopyWith<$Res> {
  _$GarageCarCopyWithImpl(this._self, this._then);

  final GarageCar _self;
  final $Res Function(GarageCar) _then;

/// Create a copy of GarageCar
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? brand = freezed,Object? model = freezed,Object? year = freezed,Object? mileage = freezed,Object? drive = freezed,Object? engineType = freezed,Object? engineVolume = freezed,Object? enginePower = freezed,Object? engineName = freezed,Object? bodyType = freezed,Object? registrationNumber = freezed,Object? vin = freezed,Object? transmission = freezed,Object? color = freezed,Object? description = freezed,Object? media = null,Object? lastInspectionDate = freezed,Object? oilChangeDate = freezed,Object? technicalInspectionDate = freezed,Object? extraData = freezed,}) {
  return _then(GarageCar(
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
as String?,transmission: freezed == transmission ? _self.transmission : transmission // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as List<String>,lastInspectionDate: freezed == lastInspectionDate ? _self.lastInspectionDate : lastInspectionDate // ignore: cast_nullable_to_non_nullable
as String?,oilChangeDate: freezed == oilChangeDate ? _self.oilChangeDate : oilChangeDate // ignore: cast_nullable_to_non_nullable
as String?,technicalInspectionDate: freezed == technicalInspectionDate ? _self.technicalInspectionDate : technicalInspectionDate // ignore: cast_nullable_to_non_nullable
as String?,extraData: freezed == extraData ? _self.extraData : extraData // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [GarageCar].
extension GarageCarPatterns on GarageCar {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GarageCar value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GarageCar() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GarageCar value)  $default,){
final _that = this;
switch (_that) {
case _GarageCar():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GarageCar value)?  $default,){
final _that = this;
switch (_that) {
case _GarageCar() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? brand,  String? model,  int? year,  int? mileage,  String? drive,  String? engineType,  double? engineVolume,  int? enginePower,  String? engineName,  int? bodyType,  String? registrationNumber,  String? vin,  String? transmission,  String? color,  String? description,  List<String> media,  String? lastInspectionDate,  String? oilChangeDate,  String? technicalInspectionDate,  Map<String, dynamic>? extraData)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GarageCar() when $default != null:
return $default(_that.id,_that.brand,_that.model,_that.year,_that.mileage,_that.drive,_that.engineType,_that.engineVolume,_that.enginePower,_that.engineName,_that.bodyType,_that.registrationNumber,_that.vin,_that.transmission,_that.color,_that.description,_that.media,_that.lastInspectionDate,_that.oilChangeDate,_that.technicalInspectionDate,_that.extraData);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? brand,  String? model,  int? year,  int? mileage,  String? drive,  String? engineType,  double? engineVolume,  int? enginePower,  String? engineName,  int? bodyType,  String? registrationNumber,  String? vin,  String? transmission,  String? color,  String? description,  List<String> media,  String? lastInspectionDate,  String? oilChangeDate,  String? technicalInspectionDate,  Map<String, dynamic>? extraData)  $default,) {final _that = this;
switch (_that) {
case _GarageCar():
return $default(_that.id,_that.brand,_that.model,_that.year,_that.mileage,_that.drive,_that.engineType,_that.engineVolume,_that.enginePower,_that.engineName,_that.bodyType,_that.registrationNumber,_that.vin,_that.transmission,_that.color,_that.description,_that.media,_that.lastInspectionDate,_that.oilChangeDate,_that.technicalInspectionDate,_that.extraData);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? brand,  String? model,  int? year,  int? mileage,  String? drive,  String? engineType,  double? engineVolume,  int? enginePower,  String? engineName,  int? bodyType,  String? registrationNumber,  String? vin,  String? transmission,  String? color,  String? description,  List<String> media,  String? lastInspectionDate,  String? oilChangeDate,  String? technicalInspectionDate,  Map<String, dynamic>? extraData)?  $default,) {final _that = this;
switch (_that) {
case _GarageCar() when $default != null:
return $default(_that.id,_that.brand,_that.model,_that.year,_that.mileage,_that.drive,_that.engineType,_that.engineVolume,_that.enginePower,_that.engineName,_that.bodyType,_that.registrationNumber,_that.vin,_that.transmission,_that.color,_that.description,_that.media,_that.lastInspectionDate,_that.oilChangeDate,_that.technicalInspectionDate,_that.extraData);case _:
  return null;

}
}

}

/// @nodoc


class _GarageCar extends GarageCar {
  const _GarageCar({required this.id, this.brand, this.model, this.year, this.mileage, this.drive, this.engineType, this.engineVolume, this.enginePower, this.engineName, this.bodyType, this.registrationNumber, this.vin, this.transmission, this.color, this.description,  List<String> media = const [], this.lastInspectionDate, this.oilChangeDate, this.technicalInspectionDate,  Map<String, dynamic>? extraData}): _media = media,_extraData = extraData,super._();
  

@override final  int id;
@override final  String? brand;
@override final  String? model;
@override final  int? year;
@override final  int? mileage;
@override final  String? drive;
@override final  String? engineType;
@override final  double? engineVolume;
@override final  int? enginePower;
@override final  String? engineName;
@override final  int? bodyType;
@override final  String? registrationNumber;
@override final  String? vin;
@override final  String? transmission;
@override final  String? color;
@override final  String? description;
 final  List<String> _media;
@override@JsonKey() List<String> get media {
  if (_media is EqualUnmodifiableListView) return _media;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_media);
}

@override final  String? lastInspectionDate;
@override final  String? oilChangeDate;
@override final  String? technicalInspectionDate;
 final  Map<String, dynamic>? _extraData;
@override Map<String, dynamic>? get extraData {
  final value = _extraData;
  if (value == null) return null;
  if (_extraData is EqualUnmodifiableMapView) return _extraData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of GarageCar
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GarageCarCopyWith<_GarageCar> get copyWith => __$GarageCarCopyWithImpl<_GarageCar>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GarageCar&&(identical(other.id, id) || other.id == id)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.model, model) || other.model == model)&&(identical(other.year, year) || other.year == year)&&(identical(other.mileage, mileage) || other.mileage == mileage)&&(identical(other.drive, drive) || other.drive == drive)&&(identical(other.engineType, engineType) || other.engineType == engineType)&&(identical(other.engineVolume, engineVolume) || other.engineVolume == engineVolume)&&(identical(other.enginePower, enginePower) || other.enginePower == enginePower)&&(identical(other.engineName, engineName) || other.engineName == engineName)&&(identical(other.bodyType, bodyType) || other.bodyType == bodyType)&&(identical(other.registrationNumber, registrationNumber) || other.registrationNumber == registrationNumber)&&(identical(other.vin, vin) || other.vin == vin)&&(identical(other.transmission, transmission) || other.transmission == transmission)&&(identical(other.color, color) || other.color == color)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.media, _media)&&(identical(other.lastInspectionDate, lastInspectionDate) || other.lastInspectionDate == lastInspectionDate)&&(identical(other.oilChangeDate, oilChangeDate) || other.oilChangeDate == oilChangeDate)&&(identical(other.technicalInspectionDate, technicalInspectionDate) || other.technicalInspectionDate == technicalInspectionDate)&&const DeepCollectionEquality().equals(other.extraData, _extraData));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,id,brand,model,year,mileage,drive,engineType,engineVolume,enginePower,engineName,bodyType,registrationNumber,vin,transmission,color,description,const DeepCollectionEquality().hash(_media),lastInspectionDate,oilChangeDate,technicalInspectionDate,const DeepCollectionEquality().hash(_extraData)]);
}

@override
String toString() {
    return 'GarageCar(id: $id, brand: $brand, model: $model, year: $year, mileage: $mileage, drive: $drive, engineType: $engineType, engineVolume: $engineVolume, enginePower: $enginePower, engineName: $engineName, bodyType: $bodyType, registrationNumber: $registrationNumber, vin: $vin, transmission: $transmission, color: $color, description: $description, media: $media, lastInspectionDate: $lastInspectionDate, oilChangeDate: $oilChangeDate, technicalInspectionDate: $technicalInspectionDate, extraData: $extraData)';
}


}

/// @nodoc
abstract mixin class _$GarageCarCopyWith<$Res> implements $GarageCarCopyWith<$Res> {
  factory _$GarageCarCopyWith(_GarageCar value, $Res Function(_GarageCar) _then) = __$GarageCarCopyWithImpl;
@override @useResult
$Res call({
 int id, String? brand, String? model, int? year, int? mileage, String? drive, String? engineType, double? engineVolume, int? enginePower, String? engineName, int? bodyType, String? registrationNumber, String? vin, String? transmission, String? color, String? description, List<String> media, String? lastInspectionDate, String? oilChangeDate, String? technicalInspectionDate, Map<String, dynamic>? extraData
});




}
/// @nodoc
class __$GarageCarCopyWithImpl<$Res>
    implements _$GarageCarCopyWith<$Res> {
  __$GarageCarCopyWithImpl(this._self, this._then);

  final _GarageCar _self;
  final $Res Function(_GarageCar) _then;

/// Create a copy of GarageCar
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? brand = freezed,Object? model = freezed,Object? year = freezed,Object? mileage = freezed,Object? drive = freezed,Object? engineType = freezed,Object? engineVolume = freezed,Object? enginePower = freezed,Object? engineName = freezed,Object? bodyType = freezed,Object? registrationNumber = freezed,Object? vin = freezed,Object? transmission = freezed,Object? color = freezed,Object? description = freezed,Object? media = null,Object? lastInspectionDate = freezed,Object? oilChangeDate = freezed,Object? technicalInspectionDate = freezed,Object? extraData = freezed,}) {
  return _then(_GarageCar(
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
as String?,transmission: freezed == transmission ? _self.transmission : transmission // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,media: null == media ? _self._media : media // ignore: cast_nullable_to_non_nullable
as List<String>,lastInspectionDate: freezed == lastInspectionDate ? _self.lastInspectionDate : lastInspectionDate // ignore: cast_nullable_to_non_nullable
as String?,oilChangeDate: freezed == oilChangeDate ? _self.oilChangeDate : oilChangeDate // ignore: cast_nullable_to_non_nullable
as String?,technicalInspectionDate: freezed == technicalInspectionDate ? _self.technicalInspectionDate : technicalInspectionDate // ignore: cast_nullable_to_non_nullable
as String?,extraData: freezed == extraData ? _self._extraData : extraData // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

// dart format on
