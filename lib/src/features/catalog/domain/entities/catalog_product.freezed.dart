// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_product.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CatalogProduct {

 int get id; String get name; String get slug; String? get promoUrl; String? get description; double? get price; double? get originalPrice; List<String> get imageUrls; bool get isPriceReduced; bool get isAvailable; String? get brandName; String? get categoryName; String? get categorySlug; List<String> get characteristics; List<CatalogProductMetka> get metkas;
/// Create a copy of CatalogProduct
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogProductCopyWith<CatalogProduct> get copyWith => _$CatalogProductCopyWithImpl<CatalogProduct>(this as CatalogProduct, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CatalogProduct;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogProduct&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.promoUrl, _this.promoUrl) || other.promoUrl == _this.promoUrl)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.originalPrice, _this.originalPrice) || other.originalPrice == _this.originalPrice)&&const DeepCollectionEquality().equals(other.imageUrls, _this.imageUrls)&&(identical(other.isPriceReduced, _this.isPriceReduced) || other.isPriceReduced == _this.isPriceReduced)&&(identical(other.isAvailable, _this.isAvailable) || other.isAvailable == _this.isAvailable)&&(identical(other.brandName, _this.brandName) || other.brandName == _this.brandName)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName)&&(identical(other.categorySlug, _this.categorySlug) || other.categorySlug == _this.categorySlug)&&const DeepCollectionEquality().equals(other.characteristics, _this.characteristics)&&const DeepCollectionEquality().equals(other.metkas, _this.metkas));
}


@override
int get hashCode {
  final _this = this as CatalogProduct;
  return Object.hash(runtimeType,_this.id,_this.name,_this.slug,_this.promoUrl,_this.description,_this.price,_this.originalPrice,const DeepCollectionEquality().hash(_this.imageUrls),_this.isPriceReduced,_this.isAvailable,_this.brandName,_this.categoryName,_this.categorySlug,const DeepCollectionEquality().hash(_this.characteristics),const DeepCollectionEquality().hash(_this.metkas));
}

@override
String toString() {
  final _this = this as CatalogProduct;
  return 'CatalogProduct(id: ${_this.id}, name: ${_this.name}, slug: ${_this.slug}, promoUrl: ${_this.promoUrl}, description: ${_this.description}, price: ${_this.price}, originalPrice: ${_this.originalPrice}, imageUrls: ${_this.imageUrls}, isPriceReduced: ${_this.isPriceReduced}, isAvailable: ${_this.isAvailable}, brandName: ${_this.brandName}, categoryName: ${_this.categoryName}, categorySlug: ${_this.categorySlug}, characteristics: ${_this.characteristics}, metkas: ${_this.metkas})';
}


}

/// @nodoc
abstract mixin class $CatalogProductCopyWith<$Res>  {
  factory $CatalogProductCopyWith(CatalogProduct value, $Res Function(CatalogProduct) _then) = _$CatalogProductCopyWithImpl;
@useResult
$Res call({
 int id, String name, String slug, String? promoUrl, String? description, double? price, double? originalPrice, List<String> imageUrls, bool isPriceReduced, bool isAvailable, String? brandName, String? categoryName, String? categorySlug, List<String> characteristics, List<CatalogProductMetka> metkas
});




}
/// @nodoc
class _$CatalogProductCopyWithImpl<$Res>
    implements $CatalogProductCopyWith<$Res> {
  _$CatalogProductCopyWithImpl(this._self, this._then);

  final CatalogProduct _self;
  final $Res Function(CatalogProduct) _then;

/// Create a copy of CatalogProduct
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? promoUrl = freezed,Object? description = freezed,Object? price = freezed,Object? originalPrice = freezed,Object? imageUrls = null,Object? isPriceReduced = null,Object? isAvailable = null,Object? brandName = freezed,Object? categoryName = freezed,Object? categorySlug = freezed,Object? characteristics = null,Object? metkas = null,}) {
  return _then(CatalogProduct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,promoUrl: freezed == promoUrl ? _self.promoUrl : promoUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,originalPrice: freezed == originalPrice ? _self.originalPrice : originalPrice // ignore: cast_nullable_to_non_nullable
as double?,imageUrls: null == imageUrls ? _self.imageUrls : imageUrls // ignore: cast_nullable_to_non_nullable
as List<String>,isPriceReduced: null == isPriceReduced ? _self.isPriceReduced : isPriceReduced // ignore: cast_nullable_to_non_nullable
as bool,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,brandName: freezed == brandName ? _self.brandName : brandName // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,categorySlug: freezed == categorySlug ? _self.categorySlug : categorySlug // ignore: cast_nullable_to_non_nullable
as String?,characteristics: null == characteristics ? _self.characteristics : characteristics // ignore: cast_nullable_to_non_nullable
as List<String>,metkas: null == metkas ? _self.metkas : metkas // ignore: cast_nullable_to_non_nullable
as List<CatalogProductMetka>,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogProduct].
extension CatalogProductPatterns on CatalogProduct {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogProduct value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogProduct() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogProduct value)  $default,){
final _that = this;
switch (_that) {
case _CatalogProduct():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogProduct value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogProduct() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String slug,  String? promoUrl,  String? description,  double? price,  double? originalPrice,  List<String> imageUrls,  bool isPriceReduced,  bool isAvailable,  String? brandName,  String? categoryName,  String? categorySlug,  List<String> characteristics,  List<CatalogProductMetka> metkas)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogProduct() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.promoUrl,_that.description,_that.price,_that.originalPrice,_that.imageUrls,_that.isPriceReduced,_that.isAvailable,_that.brandName,_that.categoryName,_that.categorySlug,_that.characteristics,_that.metkas);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String slug,  String? promoUrl,  String? description,  double? price,  double? originalPrice,  List<String> imageUrls,  bool isPriceReduced,  bool isAvailable,  String? brandName,  String? categoryName,  String? categorySlug,  List<String> characteristics,  List<CatalogProductMetka> metkas)  $default,) {final _that = this;
switch (_that) {
case _CatalogProduct():
return $default(_that.id,_that.name,_that.slug,_that.promoUrl,_that.description,_that.price,_that.originalPrice,_that.imageUrls,_that.isPriceReduced,_that.isAvailable,_that.brandName,_that.categoryName,_that.categorySlug,_that.characteristics,_that.metkas);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String slug,  String? promoUrl,  String? description,  double? price,  double? originalPrice,  List<String> imageUrls,  bool isPriceReduced,  bool isAvailable,  String? brandName,  String? categoryName,  String? categorySlug,  List<String> characteristics,  List<CatalogProductMetka> metkas)?  $default,) {final _that = this;
switch (_that) {
case _CatalogProduct() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.promoUrl,_that.description,_that.price,_that.originalPrice,_that.imageUrls,_that.isPriceReduced,_that.isAvailable,_that.brandName,_that.categoryName,_that.categorySlug,_that.characteristics,_that.metkas);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogProduct implements CatalogProduct {
  const _CatalogProduct({required this.id, required this.name, required this.slug, this.promoUrl, this.description, this.price, this.originalPrice,  List<String> imageUrls = const [], this.isPriceReduced = false, this.isAvailable = false, this.brandName, this.categoryName, this.categorySlug,  List<String> characteristics = const [],  List<CatalogProductMetka> metkas = const []}): _imageUrls = imageUrls,_characteristics = characteristics,_metkas = metkas;
  

@override final  int id;
@override final  String name;
@override final  String slug;
@override final  String? promoUrl;
@override final  String? description;
@override final  double? price;
@override final  double? originalPrice;
 final  List<String> _imageUrls;
@override@JsonKey() List<String> get imageUrls {
  if (_imageUrls is EqualUnmodifiableListView) return _imageUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_imageUrls);
}

@override@JsonKey() final  bool isPriceReduced;
@override@JsonKey() final  bool isAvailable;
@override final  String? brandName;
@override final  String? categoryName;
@override final  String? categorySlug;
 final  List<String> _characteristics;
@override@JsonKey() List<String> get characteristics {
  if (_characteristics is EqualUnmodifiableListView) return _characteristics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_characteristics);
}

 final  List<CatalogProductMetka> _metkas;
@override@JsonKey() List<CatalogProductMetka> get metkas {
  if (_metkas is EqualUnmodifiableListView) return _metkas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_metkas);
}


/// Create a copy of CatalogProduct
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogProductCopyWith<_CatalogProduct> get copyWith => __$CatalogProductCopyWithImpl<_CatalogProduct>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogProduct&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.promoUrl, promoUrl) || other.promoUrl == promoUrl)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.originalPrice, originalPrice) || other.originalPrice == originalPrice)&&const DeepCollectionEquality().equals(other.imageUrls, _imageUrls)&&(identical(other.isPriceReduced, isPriceReduced) || other.isPriceReduced == isPriceReduced)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.brandName, brandName) || other.brandName == brandName)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categorySlug, categorySlug) || other.categorySlug == categorySlug)&&const DeepCollectionEquality().equals(other.characteristics, _characteristics)&&const DeepCollectionEquality().equals(other.metkas, _metkas));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,slug,promoUrl,description,price,originalPrice,const DeepCollectionEquality().hash(_imageUrls),isPriceReduced,isAvailable,brandName,categoryName,categorySlug,const DeepCollectionEquality().hash(_characteristics),const DeepCollectionEquality().hash(_metkas));
}

@override
String toString() {
    return 'CatalogProduct(id: $id, name: $name, slug: $slug, promoUrl: $promoUrl, description: $description, price: $price, originalPrice: $originalPrice, imageUrls: $imageUrls, isPriceReduced: $isPriceReduced, isAvailable: $isAvailable, brandName: $brandName, categoryName: $categoryName, categorySlug: $categorySlug, characteristics: $characteristics, metkas: $metkas)';
}


}

/// @nodoc
abstract mixin class _$CatalogProductCopyWith<$Res> implements $CatalogProductCopyWith<$Res> {
  factory _$CatalogProductCopyWith(_CatalogProduct value, $Res Function(_CatalogProduct) _then) = __$CatalogProductCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String slug, String? promoUrl, String? description, double? price, double? originalPrice, List<String> imageUrls, bool isPriceReduced, bool isAvailable, String? brandName, String? categoryName, String? categorySlug, List<String> characteristics, List<CatalogProductMetka> metkas
});




}
/// @nodoc
class __$CatalogProductCopyWithImpl<$Res>
    implements _$CatalogProductCopyWith<$Res> {
  __$CatalogProductCopyWithImpl(this._self, this._then);

  final _CatalogProduct _self;
  final $Res Function(_CatalogProduct) _then;

/// Create a copy of CatalogProduct
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? promoUrl = freezed,Object? description = freezed,Object? price = freezed,Object? originalPrice = freezed,Object? imageUrls = null,Object? isPriceReduced = null,Object? isAvailable = null,Object? brandName = freezed,Object? categoryName = freezed,Object? categorySlug = freezed,Object? characteristics = null,Object? metkas = null,}) {
  return _then(_CatalogProduct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,promoUrl: freezed == promoUrl ? _self.promoUrl : promoUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,originalPrice: freezed == originalPrice ? _self.originalPrice : originalPrice // ignore: cast_nullable_to_non_nullable
as double?,imageUrls: null == imageUrls ? _self._imageUrls : imageUrls // ignore: cast_nullable_to_non_nullable
as List<String>,isPriceReduced: null == isPriceReduced ? _self.isPriceReduced : isPriceReduced // ignore: cast_nullable_to_non_nullable
as bool,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,brandName: freezed == brandName ? _self.brandName : brandName // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,categorySlug: freezed == categorySlug ? _self.categorySlug : categorySlug // ignore: cast_nullable_to_non_nullable
as String?,characteristics: null == characteristics ? _self._characteristics : characteristics // ignore: cast_nullable_to_non_nullable
as List<String>,metkas: null == metkas ? _self._metkas : metkas // ignore: cast_nullable_to_non_nullable
as List<CatalogProductMetka>,
  ));
}


}

/// @nodoc
mixin _$CatalogProductMetka {

 int? get id; String get name; String? get colorBackground; String? get colorText; String? get image; int? get order; bool? get activeMain;
/// Create a copy of CatalogProductMetka
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogProductMetkaCopyWith<CatalogProductMetka> get copyWith => _$CatalogProductMetkaCopyWithImpl<CatalogProductMetka>(this as CatalogProductMetka, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CatalogProductMetka;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogProductMetka&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.colorBackground, _this.colorBackground) || other.colorBackground == _this.colorBackground)&&(identical(other.colorText, _this.colorText) || other.colorText == _this.colorText)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.activeMain, _this.activeMain) || other.activeMain == _this.activeMain));
}


@override
int get hashCode {
  final _this = this as CatalogProductMetka;
  return Object.hash(runtimeType,_this.id,_this.name,_this.colorBackground,_this.colorText,_this.image,_this.order,_this.activeMain);
}

@override
String toString() {
  final _this = this as CatalogProductMetka;
  return 'CatalogProductMetka(id: ${_this.id}, name: ${_this.name}, colorBackground: ${_this.colorBackground}, colorText: ${_this.colorText}, image: ${_this.image}, order: ${_this.order}, activeMain: ${_this.activeMain})';
}


}

/// @nodoc
abstract mixin class $CatalogProductMetkaCopyWith<$Res>  {
  factory $CatalogProductMetkaCopyWith(CatalogProductMetka value, $Res Function(CatalogProductMetka) _then) = _$CatalogProductMetkaCopyWithImpl;
@useResult
$Res call({
 int? id, String name, String? colorBackground, String? colorText, String? image, int? order, bool? activeMain
});




}
/// @nodoc
class _$CatalogProductMetkaCopyWithImpl<$Res>
    implements $CatalogProductMetkaCopyWith<$Res> {
  _$CatalogProductMetkaCopyWithImpl(this._self, this._then);

  final CatalogProductMetka _self;
  final $Res Function(CatalogProductMetka) _then;

/// Create a copy of CatalogProductMetka
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? colorBackground = freezed,Object? colorText = freezed,Object? image = freezed,Object? order = freezed,Object? activeMain = freezed,}) {
  return _then(CatalogProductMetka(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,colorBackground: freezed == colorBackground ? _self.colorBackground : colorBackground // ignore: cast_nullable_to_non_nullable
as String?,colorText: freezed == colorText ? _self.colorText : colorText // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int?,activeMain: freezed == activeMain ? _self.activeMain : activeMain // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogProductMetka].
extension CatalogProductMetkaPatterns on CatalogProductMetka {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogProductMetka value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogProductMetka() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogProductMetka value)  $default,){
final _that = this;
switch (_that) {
case _CatalogProductMetka():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogProductMetka value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogProductMetka() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String name,  String? colorBackground,  String? colorText,  String? image,  int? order,  bool? activeMain)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogProductMetka() when $default != null:
return $default(_that.id,_that.name,_that.colorBackground,_that.colorText,_that.image,_that.order,_that.activeMain);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String name,  String? colorBackground,  String? colorText,  String? image,  int? order,  bool? activeMain)  $default,) {final _that = this;
switch (_that) {
case _CatalogProductMetka():
return $default(_that.id,_that.name,_that.colorBackground,_that.colorText,_that.image,_that.order,_that.activeMain);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String name,  String? colorBackground,  String? colorText,  String? image,  int? order,  bool? activeMain)?  $default,) {final _that = this;
switch (_that) {
case _CatalogProductMetka() when $default != null:
return $default(_that.id,_that.name,_that.colorBackground,_that.colorText,_that.image,_that.order,_that.activeMain);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogProductMetka implements CatalogProductMetka {
  const _CatalogProductMetka({this.id, required this.name, this.colorBackground, this.colorText, this.image, this.order, this.activeMain});
  

@override final  int? id;
@override final  String name;
@override final  String? colorBackground;
@override final  String? colorText;
@override final  String? image;
@override final  int? order;
@override final  bool? activeMain;

/// Create a copy of CatalogProductMetka
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogProductMetkaCopyWith<_CatalogProductMetka> get copyWith => __$CatalogProductMetkaCopyWithImpl<_CatalogProductMetka>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogProductMetka&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.colorBackground, colorBackground) || other.colorBackground == colorBackground)&&(identical(other.colorText, colorText) || other.colorText == colorText)&&(identical(other.image, image) || other.image == image)&&(identical(other.order, order) || other.order == order)&&(identical(other.activeMain, activeMain) || other.activeMain == activeMain));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,colorBackground,colorText,image,order,activeMain);
}

@override
String toString() {
    return 'CatalogProductMetka(id: $id, name: $name, colorBackground: $colorBackground, colorText: $colorText, image: $image, order: $order, activeMain: $activeMain)';
}


}

/// @nodoc
abstract mixin class _$CatalogProductMetkaCopyWith<$Res> implements $CatalogProductMetkaCopyWith<$Res> {
  factory _$CatalogProductMetkaCopyWith(_CatalogProductMetka value, $Res Function(_CatalogProductMetka) _then) = __$CatalogProductMetkaCopyWithImpl;
@override @useResult
$Res call({
 int? id, String name, String? colorBackground, String? colorText, String? image, int? order, bool? activeMain
});




}
/// @nodoc
class __$CatalogProductMetkaCopyWithImpl<$Res>
    implements _$CatalogProductMetkaCopyWith<$Res> {
  __$CatalogProductMetkaCopyWithImpl(this._self, this._then);

  final _CatalogProductMetka _self;
  final $Res Function(_CatalogProductMetka) _then;

/// Create a copy of CatalogProductMetka
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? colorBackground = freezed,Object? colorText = freezed,Object? image = freezed,Object? order = freezed,Object? activeMain = freezed,}) {
  return _then(_CatalogProductMetka(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,colorBackground: freezed == colorBackground ? _self.colorBackground : colorBackground // ignore: cast_nullable_to_non_nullable
as String?,colorText: freezed == colorText ? _self.colorText : colorText // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int?,activeMain: freezed == activeMain ? _self.activeMain : activeMain // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
