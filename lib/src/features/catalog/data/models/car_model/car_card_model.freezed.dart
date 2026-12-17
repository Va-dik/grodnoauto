// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'car_card_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CarCardModel {

 String get imageUrl; String get title; String get subtitle; String get specs; double get price; double get monthlyPayment; bool get isAvailable; bool get isPriceReduced;
/// Create a copy of CarCardModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CarCardModelCopyWith<CarCardModel> get copyWith => _$CarCardModelCopyWithImpl<CarCardModel>(this as CarCardModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CarCardModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CarCardModel&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.specs, _this.specs) || other.specs == _this.specs)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.monthlyPayment, _this.monthlyPayment) || other.monthlyPayment == _this.monthlyPayment)&&(identical(other.isAvailable, _this.isAvailable) || other.isAvailable == _this.isAvailable)&&(identical(other.isPriceReduced, _this.isPriceReduced) || other.isPriceReduced == _this.isPriceReduced));
}


@override
int get hashCode {
  final _this = this as CarCardModel;
  return Object.hash(runtimeType,_this.imageUrl,_this.title,_this.subtitle,_this.specs,_this.price,_this.monthlyPayment,_this.isAvailable,_this.isPriceReduced);
}

@override
String toString() {
  final _this = this as CarCardModel;
  return 'CarCardModel(imageUrl: ${_this.imageUrl}, title: ${_this.title}, subtitle: ${_this.subtitle}, specs: ${_this.specs}, price: ${_this.price}, monthlyPayment: ${_this.monthlyPayment}, isAvailable: ${_this.isAvailable}, isPriceReduced: ${_this.isPriceReduced})';
}


}

/// @nodoc
abstract mixin class $CarCardModelCopyWith<$Res>  {
  factory $CarCardModelCopyWith(CarCardModel value, $Res Function(CarCardModel) _then) = _$CarCardModelCopyWithImpl;
@useResult
$Res call({
 String imageUrl, String title, String subtitle, String specs, double price, double monthlyPayment, bool isAvailable, bool isPriceReduced
});




}
/// @nodoc
class _$CarCardModelCopyWithImpl<$Res>
    implements $CarCardModelCopyWith<$Res> {
  _$CarCardModelCopyWithImpl(this._self, this._then);

  final CarCardModel _self;
  final $Res Function(CarCardModel) _then;

/// Create a copy of CarCardModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imageUrl = null,Object? title = null,Object? subtitle = null,Object? specs = null,Object? price = null,Object? monthlyPayment = null,Object? isAvailable = null,Object? isPriceReduced = null,}) {
  return _then(CarCardModel(
imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,specs: null == specs ? _self.specs : specs // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,monthlyPayment: null == monthlyPayment ? _self.monthlyPayment : monthlyPayment // ignore: cast_nullable_to_non_nullable
as double,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,isPriceReduced: null == isPriceReduced ? _self.isPriceReduced : isPriceReduced // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CarCardModel].
extension CarCardModelPatterns on CarCardModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CarCardModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CarCardModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CarCardModel value)  $default,){
final _that = this;
switch (_that) {
case _CarCardModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CarCardModel value)?  $default,){
final _that = this;
switch (_that) {
case _CarCardModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String imageUrl,  String title,  String subtitle,  String specs,  double price,  double monthlyPayment,  bool isAvailable,  bool isPriceReduced)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CarCardModel() when $default != null:
return $default(_that.imageUrl,_that.title,_that.subtitle,_that.specs,_that.price,_that.monthlyPayment,_that.isAvailable,_that.isPriceReduced);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String imageUrl,  String title,  String subtitle,  String specs,  double price,  double monthlyPayment,  bool isAvailable,  bool isPriceReduced)  $default,) {final _that = this;
switch (_that) {
case _CarCardModel():
return $default(_that.imageUrl,_that.title,_that.subtitle,_that.specs,_that.price,_that.monthlyPayment,_that.isAvailable,_that.isPriceReduced);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String imageUrl,  String title,  String subtitle,  String specs,  double price,  double monthlyPayment,  bool isAvailable,  bool isPriceReduced)?  $default,) {final _that = this;
switch (_that) {
case _CarCardModel() when $default != null:
return $default(_that.imageUrl,_that.title,_that.subtitle,_that.specs,_that.price,_that.monthlyPayment,_that.isAvailable,_that.isPriceReduced);case _:
  return null;

}
}

}

/// @nodoc


class _CarCardModel implements CarCardModel {
  const _CarCardModel({required this.imageUrl, required this.title, required this.subtitle, required this.specs, required this.price, required this.monthlyPayment, this.isAvailable = true, this.isPriceReduced = false});
  

@override final  String imageUrl;
@override final  String title;
@override final  String subtitle;
@override final  String specs;
@override final  double price;
@override final  double monthlyPayment;
@override@JsonKey() final  bool isAvailable;
@override@JsonKey() final  bool isPriceReduced;

/// Create a copy of CarCardModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CarCardModelCopyWith<_CarCardModel> get copyWith => __$CarCardModelCopyWithImpl<_CarCardModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CarCardModel&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.specs, specs) || other.specs == specs)&&(identical(other.price, price) || other.price == price)&&(identical(other.monthlyPayment, monthlyPayment) || other.monthlyPayment == monthlyPayment)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.isPriceReduced, isPriceReduced) || other.isPriceReduced == isPriceReduced));
}


@override
int get hashCode {
    return Object.hash(runtimeType,imageUrl,title,subtitle,specs,price,monthlyPayment,isAvailable,isPriceReduced);
}

@override
String toString() {
    return 'CarCardModel(imageUrl: $imageUrl, title: $title, subtitle: $subtitle, specs: $specs, price: $price, monthlyPayment: $monthlyPayment, isAvailable: $isAvailable, isPriceReduced: $isPriceReduced)';
}


}

/// @nodoc
abstract mixin class _$CarCardModelCopyWith<$Res> implements $CarCardModelCopyWith<$Res> {
  factory _$CarCardModelCopyWith(_CarCardModel value, $Res Function(_CarCardModel) _then) = __$CarCardModelCopyWithImpl;
@override @useResult
$Res call({
 String imageUrl, String title, String subtitle, String specs, double price, double monthlyPayment, bool isAvailable, bool isPriceReduced
});




}
/// @nodoc
class __$CarCardModelCopyWithImpl<$Res>
    implements _$CarCardModelCopyWith<$Res> {
  __$CarCardModelCopyWithImpl(this._self, this._then);

  final _CarCardModel _self;
  final $Res Function(_CarCardModel) _then;

/// Create a copy of CarCardModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imageUrl = null,Object? title = null,Object? subtitle = null,Object? specs = null,Object? price = null,Object? monthlyPayment = null,Object? isAvailable = null,Object? isPriceReduced = null,}) {
  return _then(_CarCardModel(
imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,specs: null == specs ? _self.specs : specs // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,monthlyPayment: null == monthlyPayment ? _self.monthlyPayment : monthlyPayment // ignore: cast_nullable_to_non_nullable
as double,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,isPriceReduced: null == isPriceReduced ? _self.isPriceReduced : isPriceReduced // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
