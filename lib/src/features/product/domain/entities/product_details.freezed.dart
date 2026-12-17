// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_details.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductDetails {

 int get id; String get name; String get slug; String? get promoUrl; String? get description; String? get sostav; String? get additionalInfo; String? get brandName; String? get categoryName; List<String> get images; double? get price; double? get originalPrice; bool get isAvailable; bool get isPriceReduced; bool get testDriveAvailable; List<ProductDetailsMetka> get metkas; List<ProductSpecification> get specifications;
/// Create a copy of ProductDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDetailsCopyWith<ProductDetails> get copyWith => _$ProductDetailsCopyWithImpl<ProductDetails>(this as ProductDetails, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProductDetails;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDetails&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.promoUrl, _this.promoUrl) || other.promoUrl == _this.promoUrl)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.sostav, _this.sostav) || other.sostav == _this.sostav)&&(identical(other.additionalInfo, _this.additionalInfo) || other.additionalInfo == _this.additionalInfo)&&(identical(other.brandName, _this.brandName) || other.brandName == _this.brandName)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName)&&const DeepCollectionEquality().equals(other.images, _this.images)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.originalPrice, _this.originalPrice) || other.originalPrice == _this.originalPrice)&&(identical(other.isAvailable, _this.isAvailable) || other.isAvailable == _this.isAvailable)&&(identical(other.isPriceReduced, _this.isPriceReduced) || other.isPriceReduced == _this.isPriceReduced)&&(identical(other.testDriveAvailable, _this.testDriveAvailable) || other.testDriveAvailable == _this.testDriveAvailable)&&const DeepCollectionEquality().equals(other.metkas, _this.metkas)&&const DeepCollectionEquality().equals(other.specifications, _this.specifications));
}


@override
int get hashCode {
  final _this = this as ProductDetails;
  return Object.hash(runtimeType,_this.id,_this.name,_this.slug,_this.promoUrl,_this.description,_this.sostav,_this.additionalInfo,_this.brandName,_this.categoryName,const DeepCollectionEquality().hash(_this.images),_this.price,_this.originalPrice,_this.isAvailable,_this.isPriceReduced,_this.testDriveAvailable,const DeepCollectionEquality().hash(_this.metkas),const DeepCollectionEquality().hash(_this.specifications));
}

@override
String toString() {
  final _this = this as ProductDetails;
  return 'ProductDetails(id: ${_this.id}, name: ${_this.name}, slug: ${_this.slug}, promoUrl: ${_this.promoUrl}, description: ${_this.description}, sostav: ${_this.sostav}, additionalInfo: ${_this.additionalInfo}, brandName: ${_this.brandName}, categoryName: ${_this.categoryName}, images: ${_this.images}, price: ${_this.price}, originalPrice: ${_this.originalPrice}, isAvailable: ${_this.isAvailable}, isPriceReduced: ${_this.isPriceReduced}, testDriveAvailable: ${_this.testDriveAvailable}, metkas: ${_this.metkas}, specifications: ${_this.specifications})';
}


}

/// @nodoc
abstract mixin class $ProductDetailsCopyWith<$Res>  {
  factory $ProductDetailsCopyWith(ProductDetails value, $Res Function(ProductDetails) _then) = _$ProductDetailsCopyWithImpl;
@useResult
$Res call({
 int id, String name, String slug, String? promoUrl, String? description, String? sostav, String? additionalInfo, String? brandName, String? categoryName, List<String> images, double? price, double? originalPrice, bool isAvailable, bool isPriceReduced, bool testDriveAvailable, List<ProductDetailsMetka> metkas, List<ProductSpecification> specifications
});




}
/// @nodoc
class _$ProductDetailsCopyWithImpl<$Res>
    implements $ProductDetailsCopyWith<$Res> {
  _$ProductDetailsCopyWithImpl(this._self, this._then);

  final ProductDetails _self;
  final $Res Function(ProductDetails) _then;

/// Create a copy of ProductDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? promoUrl = freezed,Object? description = freezed,Object? sostav = freezed,Object? additionalInfo = freezed,Object? brandName = freezed,Object? categoryName = freezed,Object? images = null,Object? price = freezed,Object? originalPrice = freezed,Object? isAvailable = null,Object? isPriceReduced = null,Object? testDriveAvailable = null,Object? metkas = null,Object? specifications = null,}) {
  return _then(ProductDetails(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,promoUrl: freezed == promoUrl ? _self.promoUrl : promoUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,sostav: freezed == sostav ? _self.sostav : sostav // ignore: cast_nullable_to_non_nullable
as String?,additionalInfo: freezed == additionalInfo ? _self.additionalInfo : additionalInfo // ignore: cast_nullable_to_non_nullable
as String?,brandName: freezed == brandName ? _self.brandName : brandName // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<String>,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,originalPrice: freezed == originalPrice ? _self.originalPrice : originalPrice // ignore: cast_nullable_to_non_nullable
as double?,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,isPriceReduced: null == isPriceReduced ? _self.isPriceReduced : isPriceReduced // ignore: cast_nullable_to_non_nullable
as bool,testDriveAvailable: null == testDriveAvailable ? _self.testDriveAvailable : testDriveAvailable // ignore: cast_nullable_to_non_nullable
as bool,metkas: null == metkas ? _self.metkas : metkas // ignore: cast_nullable_to_non_nullable
as List<ProductDetailsMetka>,specifications: null == specifications ? _self.specifications : specifications // ignore: cast_nullable_to_non_nullable
as List<ProductSpecification>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductDetails].
extension ProductDetailsPatterns on ProductDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductDetails value)  $default,){
final _that = this;
switch (_that) {
case _ProductDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductDetails value)?  $default,){
final _that = this;
switch (_that) {
case _ProductDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String slug,  String? promoUrl,  String? description,  String? sostav,  String? additionalInfo,  String? brandName,  String? categoryName,  List<String> images,  double? price,  double? originalPrice,  bool isAvailable,  bool isPriceReduced,  bool testDriveAvailable,  List<ProductDetailsMetka> metkas,  List<ProductSpecification> specifications)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductDetails() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.promoUrl,_that.description,_that.sostav,_that.additionalInfo,_that.brandName,_that.categoryName,_that.images,_that.price,_that.originalPrice,_that.isAvailable,_that.isPriceReduced,_that.testDriveAvailable,_that.metkas,_that.specifications);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String slug,  String? promoUrl,  String? description,  String? sostav,  String? additionalInfo,  String? brandName,  String? categoryName,  List<String> images,  double? price,  double? originalPrice,  bool isAvailable,  bool isPriceReduced,  bool testDriveAvailable,  List<ProductDetailsMetka> metkas,  List<ProductSpecification> specifications)  $default,) {final _that = this;
switch (_that) {
case _ProductDetails():
return $default(_that.id,_that.name,_that.slug,_that.promoUrl,_that.description,_that.sostav,_that.additionalInfo,_that.brandName,_that.categoryName,_that.images,_that.price,_that.originalPrice,_that.isAvailable,_that.isPriceReduced,_that.testDriveAvailable,_that.metkas,_that.specifications);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String slug,  String? promoUrl,  String? description,  String? sostav,  String? additionalInfo,  String? brandName,  String? categoryName,  List<String> images,  double? price,  double? originalPrice,  bool isAvailable,  bool isPriceReduced,  bool testDriveAvailable,  List<ProductDetailsMetka> metkas,  List<ProductSpecification> specifications)?  $default,) {final _that = this;
switch (_that) {
case _ProductDetails() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.promoUrl,_that.description,_that.sostav,_that.additionalInfo,_that.brandName,_that.categoryName,_that.images,_that.price,_that.originalPrice,_that.isAvailable,_that.isPriceReduced,_that.testDriveAvailable,_that.metkas,_that.specifications);case _:
  return null;

}
}

}

/// @nodoc


class _ProductDetails implements ProductDetails {
  const _ProductDetails({required this.id, required this.name, required this.slug, this.promoUrl, this.description, this.sostav, this.additionalInfo, this.brandName, this.categoryName,  List<String> images = const [], this.price, this.originalPrice, this.isAvailable = false, this.isPriceReduced = false, this.testDriveAvailable = false,  List<ProductDetailsMetka> metkas = const [],  List<ProductSpecification> specifications = const []}): _images = images,_metkas = metkas,_specifications = specifications;
  

@override final  int id;
@override final  String name;
@override final  String slug;
@override final  String? promoUrl;
@override final  String? description;
@override final  String? sostav;
@override final  String? additionalInfo;
@override final  String? brandName;
@override final  String? categoryName;
 final  List<String> _images;
@override@JsonKey() List<String> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

@override final  double? price;
@override final  double? originalPrice;
@override@JsonKey() final  bool isAvailable;
@override@JsonKey() final  bool isPriceReduced;
@override@JsonKey() final  bool testDriveAvailable;
 final  List<ProductDetailsMetka> _metkas;
@override@JsonKey() List<ProductDetailsMetka> get metkas {
  if (_metkas is EqualUnmodifiableListView) return _metkas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_metkas);
}

 final  List<ProductSpecification> _specifications;
@override@JsonKey() List<ProductSpecification> get specifications {
  if (_specifications is EqualUnmodifiableListView) return _specifications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specifications);
}


/// Create a copy of ProductDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductDetailsCopyWith<_ProductDetails> get copyWith => __$ProductDetailsCopyWithImpl<_ProductDetails>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDetails&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.promoUrl, promoUrl) || other.promoUrl == promoUrl)&&(identical(other.description, description) || other.description == description)&&(identical(other.sostav, sostav) || other.sostav == sostav)&&(identical(other.additionalInfo, additionalInfo) || other.additionalInfo == additionalInfo)&&(identical(other.brandName, brandName) || other.brandName == brandName)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&const DeepCollectionEquality().equals(other.images, _images)&&(identical(other.price, price) || other.price == price)&&(identical(other.originalPrice, originalPrice) || other.originalPrice == originalPrice)&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.isPriceReduced, isPriceReduced) || other.isPriceReduced == isPriceReduced)&&(identical(other.testDriveAvailable, testDriveAvailable) || other.testDriveAvailable == testDriveAvailable)&&const DeepCollectionEquality().equals(other.metkas, _metkas)&&const DeepCollectionEquality().equals(other.specifications, _specifications));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,slug,promoUrl,description,sostav,additionalInfo,brandName,categoryName,const DeepCollectionEquality().hash(_images),price,originalPrice,isAvailable,isPriceReduced,testDriveAvailable,const DeepCollectionEquality().hash(_metkas),const DeepCollectionEquality().hash(_specifications));
}

@override
String toString() {
    return 'ProductDetails(id: $id, name: $name, slug: $slug, promoUrl: $promoUrl, description: $description, sostav: $sostav, additionalInfo: $additionalInfo, brandName: $brandName, categoryName: $categoryName, images: $images, price: $price, originalPrice: $originalPrice, isAvailable: $isAvailable, isPriceReduced: $isPriceReduced, testDriveAvailable: $testDriveAvailable, metkas: $metkas, specifications: $specifications)';
}


}

/// @nodoc
abstract mixin class _$ProductDetailsCopyWith<$Res> implements $ProductDetailsCopyWith<$Res> {
  factory _$ProductDetailsCopyWith(_ProductDetails value, $Res Function(_ProductDetails) _then) = __$ProductDetailsCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String slug, String? promoUrl, String? description, String? sostav, String? additionalInfo, String? brandName, String? categoryName, List<String> images, double? price, double? originalPrice, bool isAvailable, bool isPriceReduced, bool testDriveAvailable, List<ProductDetailsMetka> metkas, List<ProductSpecification> specifications
});




}
/// @nodoc
class __$ProductDetailsCopyWithImpl<$Res>
    implements _$ProductDetailsCopyWith<$Res> {
  __$ProductDetailsCopyWithImpl(this._self, this._then);

  final _ProductDetails _self;
  final $Res Function(_ProductDetails) _then;

/// Create a copy of ProductDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? promoUrl = freezed,Object? description = freezed,Object? sostav = freezed,Object? additionalInfo = freezed,Object? brandName = freezed,Object? categoryName = freezed,Object? images = null,Object? price = freezed,Object? originalPrice = freezed,Object? isAvailable = null,Object? isPriceReduced = null,Object? testDriveAvailable = null,Object? metkas = null,Object? specifications = null,}) {
  return _then(_ProductDetails(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,promoUrl: freezed == promoUrl ? _self.promoUrl : promoUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,sostav: freezed == sostav ? _self.sostav : sostav // ignore: cast_nullable_to_non_nullable
as String?,additionalInfo: freezed == additionalInfo ? _self.additionalInfo : additionalInfo // ignore: cast_nullable_to_non_nullable
as String?,brandName: freezed == brandName ? _self.brandName : brandName // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<String>,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,originalPrice: freezed == originalPrice ? _self.originalPrice : originalPrice // ignore: cast_nullable_to_non_nullable
as double?,isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,isPriceReduced: null == isPriceReduced ? _self.isPriceReduced : isPriceReduced // ignore: cast_nullable_to_non_nullable
as bool,testDriveAvailable: null == testDriveAvailable ? _self.testDriveAvailable : testDriveAvailable // ignore: cast_nullable_to_non_nullable
as bool,metkas: null == metkas ? _self._metkas : metkas // ignore: cast_nullable_to_non_nullable
as List<ProductDetailsMetka>,specifications: null == specifications ? _self._specifications : specifications // ignore: cast_nullable_to_non_nullable
as List<ProductSpecification>,
  ));
}


}

/// @nodoc
mixin _$ProductDetailsMetka {

 int? get id; String get name; String? get colorBackground; String? get colorText; String? get image; int? get order; bool? get activeMain;
/// Create a copy of ProductDetailsMetka
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDetailsMetkaCopyWith<ProductDetailsMetka> get copyWith => _$ProductDetailsMetkaCopyWithImpl<ProductDetailsMetka>(this as ProductDetailsMetka, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProductDetailsMetka;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDetailsMetka&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.colorBackground, _this.colorBackground) || other.colorBackground == _this.colorBackground)&&(identical(other.colorText, _this.colorText) || other.colorText == _this.colorText)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.activeMain, _this.activeMain) || other.activeMain == _this.activeMain));
}


@override
int get hashCode {
  final _this = this as ProductDetailsMetka;
  return Object.hash(runtimeType,_this.id,_this.name,_this.colorBackground,_this.colorText,_this.image,_this.order,_this.activeMain);
}

@override
String toString() {
  final _this = this as ProductDetailsMetka;
  return 'ProductDetailsMetka(id: ${_this.id}, name: ${_this.name}, colorBackground: ${_this.colorBackground}, colorText: ${_this.colorText}, image: ${_this.image}, order: ${_this.order}, activeMain: ${_this.activeMain})';
}


}

/// @nodoc
abstract mixin class $ProductDetailsMetkaCopyWith<$Res>  {
  factory $ProductDetailsMetkaCopyWith(ProductDetailsMetka value, $Res Function(ProductDetailsMetka) _then) = _$ProductDetailsMetkaCopyWithImpl;
@useResult
$Res call({
 int? id, String name, String? colorBackground, String? colorText, String? image, int? order, bool? activeMain
});




}
/// @nodoc
class _$ProductDetailsMetkaCopyWithImpl<$Res>
    implements $ProductDetailsMetkaCopyWith<$Res> {
  _$ProductDetailsMetkaCopyWithImpl(this._self, this._then);

  final ProductDetailsMetka _self;
  final $Res Function(ProductDetailsMetka) _then;

/// Create a copy of ProductDetailsMetka
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? colorBackground = freezed,Object? colorText = freezed,Object? image = freezed,Object? order = freezed,Object? activeMain = freezed,}) {
  return _then(ProductDetailsMetka(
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


/// Adds pattern-matching-related methods to [ProductDetailsMetka].
extension ProductDetailsMetkaPatterns on ProductDetailsMetka {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductDetailsMetka value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductDetailsMetka() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductDetailsMetka value)  $default,){
final _that = this;
switch (_that) {
case _ProductDetailsMetka():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductDetailsMetka value)?  $default,){
final _that = this;
switch (_that) {
case _ProductDetailsMetka() when $default != null:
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
case _ProductDetailsMetka() when $default != null:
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
case _ProductDetailsMetka():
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
case _ProductDetailsMetka() when $default != null:
return $default(_that.id,_that.name,_that.colorBackground,_that.colorText,_that.image,_that.order,_that.activeMain);case _:
  return null;

}
}

}

/// @nodoc


class _ProductDetailsMetka implements ProductDetailsMetka {
  const _ProductDetailsMetka({this.id, required this.name, this.colorBackground, this.colorText, this.image, this.order, this.activeMain});
  

@override final  int? id;
@override final  String name;
@override final  String? colorBackground;
@override final  String? colorText;
@override final  String? image;
@override final  int? order;
@override final  bool? activeMain;

/// Create a copy of ProductDetailsMetka
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductDetailsMetkaCopyWith<_ProductDetailsMetka> get copyWith => __$ProductDetailsMetkaCopyWithImpl<_ProductDetailsMetka>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDetailsMetka&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.colorBackground, colorBackground) || other.colorBackground == colorBackground)&&(identical(other.colorText, colorText) || other.colorText == colorText)&&(identical(other.image, image) || other.image == image)&&(identical(other.order, order) || other.order == order)&&(identical(other.activeMain, activeMain) || other.activeMain == activeMain));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,colorBackground,colorText,image,order,activeMain);
}

@override
String toString() {
    return 'ProductDetailsMetka(id: $id, name: $name, colorBackground: $colorBackground, colorText: $colorText, image: $image, order: $order, activeMain: $activeMain)';
}


}

/// @nodoc
abstract mixin class _$ProductDetailsMetkaCopyWith<$Res> implements $ProductDetailsMetkaCopyWith<$Res> {
  factory _$ProductDetailsMetkaCopyWith(_ProductDetailsMetka value, $Res Function(_ProductDetailsMetka) _then) = __$ProductDetailsMetkaCopyWithImpl;
@override @useResult
$Res call({
 int? id, String name, String? colorBackground, String? colorText, String? image, int? order, bool? activeMain
});




}
/// @nodoc
class __$ProductDetailsMetkaCopyWithImpl<$Res>
    implements _$ProductDetailsMetkaCopyWith<$Res> {
  __$ProductDetailsMetkaCopyWithImpl(this._self, this._then);

  final _ProductDetailsMetka _self;
  final $Res Function(_ProductDetailsMetka) _then;

/// Create a copy of ProductDetailsMetka
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? colorBackground = freezed,Object? colorText = freezed,Object? image = freezed,Object? order = freezed,Object? activeMain = freezed,}) {
  return _then(_ProductDetailsMetka(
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

/// @nodoc
mixin _$ProductSpecification {

 String get name; String get value; ProductSpecificationGroup get group;
/// Create a copy of ProductSpecification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductSpecificationCopyWith<ProductSpecification> get copyWith => _$ProductSpecificationCopyWithImpl<ProductSpecification>(this as ProductSpecification, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProductSpecification;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductSpecification&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.group, _this.group) || other.group == _this.group));
}


@override
int get hashCode {
  final _this = this as ProductSpecification;
  return Object.hash(runtimeType,_this.name,_this.value,_this.group);
}

@override
String toString() {
  final _this = this as ProductSpecification;
  return 'ProductSpecification(name: ${_this.name}, value: ${_this.value}, group: ${_this.group})';
}


}

/// @nodoc
abstract mixin class $ProductSpecificationCopyWith<$Res>  {
  factory $ProductSpecificationCopyWith(ProductSpecification value, $Res Function(ProductSpecification) _then) = _$ProductSpecificationCopyWithImpl;
@useResult
$Res call({
 String name, String value, ProductSpecificationGroup group
});




}
/// @nodoc
class _$ProductSpecificationCopyWithImpl<$Res>
    implements $ProductSpecificationCopyWith<$Res> {
  _$ProductSpecificationCopyWithImpl(this._self, this._then);

  final ProductSpecification _self;
  final $Res Function(ProductSpecification) _then;

/// Create a copy of ProductSpecification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? value = null,Object? group = null,}) {
  return _then(ProductSpecification(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as ProductSpecificationGroup,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductSpecification].
extension ProductSpecificationPatterns on ProductSpecification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductSpecification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductSpecification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductSpecification value)  $default,){
final _that = this;
switch (_that) {
case _ProductSpecification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductSpecification value)?  $default,){
final _that = this;
switch (_that) {
case _ProductSpecification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String value,  ProductSpecificationGroup group)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductSpecification() when $default != null:
return $default(_that.name,_that.value,_that.group);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String value,  ProductSpecificationGroup group)  $default,) {final _that = this;
switch (_that) {
case _ProductSpecification():
return $default(_that.name,_that.value,_that.group);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String value,  ProductSpecificationGroup group)?  $default,) {final _that = this;
switch (_that) {
case _ProductSpecification() when $default != null:
return $default(_that.name,_that.value,_that.group);case _:
  return null;

}
}

}

/// @nodoc


class _ProductSpecification implements ProductSpecification {
  const _ProductSpecification({required this.name, required this.value, this.group = ProductSpecificationGroup.technical});
  

@override final  String name;
@override final  String value;
@override@JsonKey() final  ProductSpecificationGroup group;

/// Create a copy of ProductSpecification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductSpecificationCopyWith<_ProductSpecification> get copyWith => __$ProductSpecificationCopyWithImpl<_ProductSpecification>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductSpecification&&(identical(other.name, name) || other.name == name)&&(identical(other.value, value) || other.value == value)&&(identical(other.group, group) || other.group == group));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,value,group);
}

@override
String toString() {
    return 'ProductSpecification(name: $name, value: $value, group: $group)';
}


}

/// @nodoc
abstract mixin class _$ProductSpecificationCopyWith<$Res> implements $ProductSpecificationCopyWith<$Res> {
  factory _$ProductSpecificationCopyWith(_ProductSpecification value, $Res Function(_ProductSpecification) _then) = __$ProductSpecificationCopyWithImpl;
@override @useResult
$Res call({
 String name, String value, ProductSpecificationGroup group
});




}
/// @nodoc
class __$ProductSpecificationCopyWithImpl<$Res>
    implements _$ProductSpecificationCopyWith<$Res> {
  __$ProductSpecificationCopyWithImpl(this._self, this._then);

  final _ProductSpecification _self;
  final $Res Function(_ProductSpecification) _then;

/// Create a copy of ProductSpecification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? value = null,Object? group = null,}) {
  return _then(_ProductSpecification(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as ProductSpecificationGroup,
  ));
}


}

// dart format on
