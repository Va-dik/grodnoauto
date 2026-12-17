// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductDto {

 int get id; String get name; String get slug;@JsonKey(name: 'promo_url') String? get promoUrl; String? get description; double? get price; String? get image;@JsonKey(name: 'main_image') String? get mainImage; List<String> get gallery;@JsonKey(name: 'shop_price', fromJson: _priceFromJson) double? get shopPrice;@JsonKey(name: 'shop_products_web') List<ShopProductPriceDto> get shopProductsWeb;@JsonKey(fromJson: _metkasFromJson) List<ProductMetkaDto> get metkas; BrandSummaryDto? get brand; CategorySummaryDto? get category; List<ProductAttributeDto> get attributes;
/// Create a copy of ProductDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDtoCopyWith<ProductDto> get copyWith => _$ProductDtoCopyWithImpl<ProductDto>(this as ProductDto, _$identity);

  /// Serializes this ProductDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.promoUrl, _this.promoUrl) || other.promoUrl == _this.promoUrl)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.mainImage, _this.mainImage) || other.mainImage == _this.mainImage)&&const DeepCollectionEquality().equals(other.gallery, _this.gallery)&&(identical(other.shopPrice, _this.shopPrice) || other.shopPrice == _this.shopPrice)&&const DeepCollectionEquality().equals(other.shopProductsWeb, _this.shopProductsWeb)&&const DeepCollectionEquality().equals(other.metkas, _this.metkas)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.category, _this.category) || other.category == _this.category)&&const DeepCollectionEquality().equals(other.attributes, _this.attributes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.slug,_this.promoUrl,_this.description,_this.price,_this.image,_this.mainImage,const DeepCollectionEquality().hash(_this.gallery),_this.shopPrice,const DeepCollectionEquality().hash(_this.shopProductsWeb),const DeepCollectionEquality().hash(_this.metkas),_this.brand,_this.category,const DeepCollectionEquality().hash(_this.attributes));
}

@override
String toString() {
  final _this = this as ProductDto;
  return 'ProductDto(id: ${_this.id}, name: ${_this.name}, slug: ${_this.slug}, promoUrl: ${_this.promoUrl}, description: ${_this.description}, price: ${_this.price}, image: ${_this.image}, mainImage: ${_this.mainImage}, gallery: ${_this.gallery}, shopPrice: ${_this.shopPrice}, shopProductsWeb: ${_this.shopProductsWeb}, metkas: ${_this.metkas}, brand: ${_this.brand}, category: ${_this.category}, attributes: ${_this.attributes})';
}


}

/// @nodoc
abstract mixin class $ProductDtoCopyWith<$Res>  {
  factory $ProductDtoCopyWith(ProductDto value, $Res Function(ProductDto) _then) = _$ProductDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, String slug,@JsonKey(name: 'promo_url') String? promoUrl, String? description, double? price, String? image,@JsonKey(name: 'main_image') String? mainImage, List<String> gallery,@JsonKey(name: 'shop_price', fromJson: _priceFromJson) double? shopPrice,@JsonKey(name: 'shop_products_web') List<ShopProductPriceDto> shopProductsWeb,@JsonKey(fromJson: _metkasFromJson) List<ProductMetkaDto> metkas, BrandSummaryDto? brand, CategorySummaryDto? category, List<ProductAttributeDto> attributes
});


$BrandSummaryDtoCopyWith<$Res>? get brand;$CategorySummaryDtoCopyWith<$Res>? get category;

}
/// @nodoc
class _$ProductDtoCopyWithImpl<$Res>
    implements $ProductDtoCopyWith<$Res> {
  _$ProductDtoCopyWithImpl(this._self, this._then);

  final ProductDto _self;
  final $Res Function(ProductDto) _then;

/// Create a copy of ProductDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? promoUrl = freezed,Object? description = freezed,Object? price = freezed,Object? image = freezed,Object? mainImage = freezed,Object? gallery = null,Object? shopPrice = freezed,Object? shopProductsWeb = null,Object? metkas = null,Object? brand = freezed,Object? category = freezed,Object? attributes = null,}) {
  return _then(ProductDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,promoUrl: freezed == promoUrl ? _self.promoUrl : promoUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,mainImage: freezed == mainImage ? _self.mainImage : mainImage // ignore: cast_nullable_to_non_nullable
as String?,gallery: null == gallery ? _self.gallery : gallery // ignore: cast_nullable_to_non_nullable
as List<String>,shopPrice: freezed == shopPrice ? _self.shopPrice : shopPrice // ignore: cast_nullable_to_non_nullable
as double?,shopProductsWeb: null == shopProductsWeb ? _self.shopProductsWeb : shopProductsWeb // ignore: cast_nullable_to_non_nullable
as List<ShopProductPriceDto>,metkas: null == metkas ? _self.metkas : metkas // ignore: cast_nullable_to_non_nullable
as List<ProductMetkaDto>,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as BrandSummaryDto?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategorySummaryDto?,attributes: null == attributes ? _self.attributes : attributes // ignore: cast_nullable_to_non_nullable
as List<ProductAttributeDto>,
  ));
}
/// Create a copy of ProductDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandSummaryDtoCopyWith<$Res>? get brand {
    if (_self.brand == null) {
    return null;
  }

  return $BrandSummaryDtoCopyWith<$Res>(_self.brand!, (value) {
    return _then(_self.copyWith(brand: value));
  });
}/// Create a copy of ProductDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategorySummaryDtoCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategorySummaryDtoCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductDto].
extension ProductDtoPatterns on ProductDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductDto value)  $default,){
final _that = this;
switch (_that) {
case _ProductDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProductDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String slug, @JsonKey(name: 'promo_url')  String? promoUrl,  String? description,  double? price,  String? image, @JsonKey(name: 'main_image')  String? mainImage,  List<String> gallery, @JsonKey(name: 'shop_price', fromJson: _priceFromJson)  double? shopPrice, @JsonKey(name: 'shop_products_web')  List<ShopProductPriceDto> shopProductsWeb, @JsonKey(fromJson: _metkasFromJson)  List<ProductMetkaDto> metkas,  BrandSummaryDto? brand,  CategorySummaryDto? category,  List<ProductAttributeDto> attributes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductDto() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.promoUrl,_that.description,_that.price,_that.image,_that.mainImage,_that.gallery,_that.shopPrice,_that.shopProductsWeb,_that.metkas,_that.brand,_that.category,_that.attributes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String slug, @JsonKey(name: 'promo_url')  String? promoUrl,  String? description,  double? price,  String? image, @JsonKey(name: 'main_image')  String? mainImage,  List<String> gallery, @JsonKey(name: 'shop_price', fromJson: _priceFromJson)  double? shopPrice, @JsonKey(name: 'shop_products_web')  List<ShopProductPriceDto> shopProductsWeb, @JsonKey(fromJson: _metkasFromJson)  List<ProductMetkaDto> metkas,  BrandSummaryDto? brand,  CategorySummaryDto? category,  List<ProductAttributeDto> attributes)  $default,) {final _that = this;
switch (_that) {
case _ProductDto():
return $default(_that.id,_that.name,_that.slug,_that.promoUrl,_that.description,_that.price,_that.image,_that.mainImage,_that.gallery,_that.shopPrice,_that.shopProductsWeb,_that.metkas,_that.brand,_that.category,_that.attributes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String slug, @JsonKey(name: 'promo_url')  String? promoUrl,  String? description,  double? price,  String? image, @JsonKey(name: 'main_image')  String? mainImage,  List<String> gallery, @JsonKey(name: 'shop_price', fromJson: _priceFromJson)  double? shopPrice, @JsonKey(name: 'shop_products_web')  List<ShopProductPriceDto> shopProductsWeb, @JsonKey(fromJson: _metkasFromJson)  List<ProductMetkaDto> metkas,  BrandSummaryDto? brand,  CategorySummaryDto? category,  List<ProductAttributeDto> attributes)?  $default,) {final _that = this;
switch (_that) {
case _ProductDto() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.promoUrl,_that.description,_that.price,_that.image,_that.mainImage,_that.gallery,_that.shopPrice,_that.shopProductsWeb,_that.metkas,_that.brand,_that.category,_that.attributes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductDto implements ProductDto {
  const _ProductDto({required this.id, required this.name, required this.slug, @JsonKey(name: 'promo_url') this.promoUrl, this.description, this.price, this.image, @JsonKey(name: 'main_image') this.mainImage,  List<String> gallery = const [], @JsonKey(name: 'shop_price', fromJson: _priceFromJson) this.shopPrice, @JsonKey(name: 'shop_products_web')  List<ShopProductPriceDto> shopProductsWeb = const [], @JsonKey(fromJson: _metkasFromJson)  List<ProductMetkaDto> metkas = const [], this.brand, this.category,  List<ProductAttributeDto> attributes = const []}): _gallery = gallery,_shopProductsWeb = shopProductsWeb,_metkas = metkas,_attributes = attributes;
  factory _ProductDto.fromJson(Map<String, dynamic> json) => _$ProductDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  String slug;
@override@JsonKey(name: 'promo_url') final  String? promoUrl;
@override final  String? description;
@override final  double? price;
@override final  String? image;
@override@JsonKey(name: 'main_image') final  String? mainImage;
 final  List<String> _gallery;
@override@JsonKey() List<String> get gallery {
  if (_gallery is EqualUnmodifiableListView) return _gallery;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_gallery);
}

@override@JsonKey(name: 'shop_price', fromJson: _priceFromJson) final  double? shopPrice;
 final  List<ShopProductPriceDto> _shopProductsWeb;
@override@JsonKey(name: 'shop_products_web') List<ShopProductPriceDto> get shopProductsWeb {
  if (_shopProductsWeb is EqualUnmodifiableListView) return _shopProductsWeb;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shopProductsWeb);
}

 final  List<ProductMetkaDto> _metkas;
@override@JsonKey(fromJson: _metkasFromJson) List<ProductMetkaDto> get metkas {
  if (_metkas is EqualUnmodifiableListView) return _metkas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_metkas);
}

@override final  BrandSummaryDto? brand;
@override final  CategorySummaryDto? category;
 final  List<ProductAttributeDto> _attributes;
@override@JsonKey() List<ProductAttributeDto> get attributes {
  if (_attributes is EqualUnmodifiableListView) return _attributes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attributes);
}


/// Create a copy of ProductDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductDtoCopyWith<_ProductDto> get copyWith => __$ProductDtoCopyWithImpl<_ProductDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.promoUrl, promoUrl) || other.promoUrl == promoUrl)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.image, image) || other.image == image)&&(identical(other.mainImage, mainImage) || other.mainImage == mainImage)&&const DeepCollectionEquality().equals(other.gallery, _gallery)&&(identical(other.shopPrice, shopPrice) || other.shopPrice == shopPrice)&&const DeepCollectionEquality().equals(other.shopProductsWeb, _shopProductsWeb)&&const DeepCollectionEquality().equals(other.metkas, _metkas)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.category, category) || other.category == category)&&const DeepCollectionEquality().equals(other.attributes, _attributes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,slug,promoUrl,description,price,image,mainImage,const DeepCollectionEquality().hash(_gallery),shopPrice,const DeepCollectionEquality().hash(_shopProductsWeb),const DeepCollectionEquality().hash(_metkas),brand,category,const DeepCollectionEquality().hash(_attributes));
}

@override
String toString() {
    return 'ProductDto(id: $id, name: $name, slug: $slug, promoUrl: $promoUrl, description: $description, price: $price, image: $image, mainImage: $mainImage, gallery: $gallery, shopPrice: $shopPrice, shopProductsWeb: $shopProductsWeb, metkas: $metkas, brand: $brand, category: $category, attributes: $attributes)';
}


}

/// @nodoc
abstract mixin class _$ProductDtoCopyWith<$Res> implements $ProductDtoCopyWith<$Res> {
  factory _$ProductDtoCopyWith(_ProductDto value, $Res Function(_ProductDto) _then) = __$ProductDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String slug,@JsonKey(name: 'promo_url') String? promoUrl, String? description, double? price, String? image,@JsonKey(name: 'main_image') String? mainImage, List<String> gallery,@JsonKey(name: 'shop_price', fromJson: _priceFromJson) double? shopPrice,@JsonKey(name: 'shop_products_web') List<ShopProductPriceDto> shopProductsWeb,@JsonKey(fromJson: _metkasFromJson) List<ProductMetkaDto> metkas, BrandSummaryDto? brand, CategorySummaryDto? category, List<ProductAttributeDto> attributes
});


@override $BrandSummaryDtoCopyWith<$Res>? get brand;@override $CategorySummaryDtoCopyWith<$Res>? get category;

}
/// @nodoc
class __$ProductDtoCopyWithImpl<$Res>
    implements _$ProductDtoCopyWith<$Res> {
  __$ProductDtoCopyWithImpl(this._self, this._then);

  final _ProductDto _self;
  final $Res Function(_ProductDto) _then;

/// Create a copy of ProductDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? promoUrl = freezed,Object? description = freezed,Object? price = freezed,Object? image = freezed,Object? mainImage = freezed,Object? gallery = null,Object? shopPrice = freezed,Object? shopProductsWeb = null,Object? metkas = null,Object? brand = freezed,Object? category = freezed,Object? attributes = null,}) {
  return _then(_ProductDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,promoUrl: freezed == promoUrl ? _self.promoUrl : promoUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,mainImage: freezed == mainImage ? _self.mainImage : mainImage // ignore: cast_nullable_to_non_nullable
as String?,gallery: null == gallery ? _self._gallery : gallery // ignore: cast_nullable_to_non_nullable
as List<String>,shopPrice: freezed == shopPrice ? _self.shopPrice : shopPrice // ignore: cast_nullable_to_non_nullable
as double?,shopProductsWeb: null == shopProductsWeb ? _self._shopProductsWeb : shopProductsWeb // ignore: cast_nullable_to_non_nullable
as List<ShopProductPriceDto>,metkas: null == metkas ? _self._metkas : metkas // ignore: cast_nullable_to_non_nullable
as List<ProductMetkaDto>,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as BrandSummaryDto?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategorySummaryDto?,attributes: null == attributes ? _self._attributes : attributes // ignore: cast_nullable_to_non_nullable
as List<ProductAttributeDto>,
  ));
}

/// Create a copy of ProductDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandSummaryDtoCopyWith<$Res>? get brand {
    if (_self.brand == null) {
    return null;
  }

  return $BrandSummaryDtoCopyWith<$Res>(_self.brand!, (value) {
    return _then(_self.copyWith(brand: value));
  });
}/// Create a copy of ProductDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategorySummaryDtoCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategorySummaryDtoCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// @nodoc
mixin _$ProductMetkaDto {

 int? get id; String? get name; String? get colorBackground; String? get colorText; String? get image; int? get order;@JsonKey(name: 'activeMain', fromJson: _boolFromJson) bool? get activeMain;
/// Create a copy of ProductMetkaDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductMetkaDtoCopyWith<ProductMetkaDto> get copyWith => _$ProductMetkaDtoCopyWithImpl<ProductMetkaDto>(this as ProductMetkaDto, _$identity);

  /// Serializes this ProductMetkaDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductMetkaDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductMetkaDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.colorBackground, _this.colorBackground) || other.colorBackground == _this.colorBackground)&&(identical(other.colorText, _this.colorText) || other.colorText == _this.colorText)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.activeMain, _this.activeMain) || other.activeMain == _this.activeMain));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductMetkaDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.colorBackground,_this.colorText,_this.image,_this.order,_this.activeMain);
}

@override
String toString() {
  final _this = this as ProductMetkaDto;
  return 'ProductMetkaDto(id: ${_this.id}, name: ${_this.name}, colorBackground: ${_this.colorBackground}, colorText: ${_this.colorText}, image: ${_this.image}, order: ${_this.order}, activeMain: ${_this.activeMain})';
}


}

/// @nodoc
abstract mixin class $ProductMetkaDtoCopyWith<$Res>  {
  factory $ProductMetkaDtoCopyWith(ProductMetkaDto value, $Res Function(ProductMetkaDto) _then) = _$ProductMetkaDtoCopyWithImpl;
@useResult
$Res call({
 int? id, String? name, String? colorBackground, String? colorText, String? image, int? order,@JsonKey(name: 'activeMain', fromJson: _boolFromJson) bool? activeMain
});




}
/// @nodoc
class _$ProductMetkaDtoCopyWithImpl<$Res>
    implements $ProductMetkaDtoCopyWith<$Res> {
  _$ProductMetkaDtoCopyWithImpl(this._self, this._then);

  final ProductMetkaDto _self;
  final $Res Function(ProductMetkaDto) _then;

/// Create a copy of ProductMetkaDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? colorBackground = freezed,Object? colorText = freezed,Object? image = freezed,Object? order = freezed,Object? activeMain = freezed,}) {
  return _then(ProductMetkaDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,colorBackground: freezed == colorBackground ? _self.colorBackground : colorBackground // ignore: cast_nullable_to_non_nullable
as String?,colorText: freezed == colorText ? _self.colorText : colorText // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int?,activeMain: freezed == activeMain ? _self.activeMain : activeMain // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductMetkaDto].
extension ProductMetkaDtoPatterns on ProductMetkaDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductMetkaDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductMetkaDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductMetkaDto value)  $default,){
final _that = this;
switch (_that) {
case _ProductMetkaDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductMetkaDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProductMetkaDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? name,  String? colorBackground,  String? colorText,  String? image,  int? order, @JsonKey(name: 'activeMain', fromJson: _boolFromJson)  bool? activeMain)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductMetkaDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? name,  String? colorBackground,  String? colorText,  String? image,  int? order, @JsonKey(name: 'activeMain', fromJson: _boolFromJson)  bool? activeMain)  $default,) {final _that = this;
switch (_that) {
case _ProductMetkaDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? name,  String? colorBackground,  String? colorText,  String? image,  int? order, @JsonKey(name: 'activeMain', fromJson: _boolFromJson)  bool? activeMain)?  $default,) {final _that = this;
switch (_that) {
case _ProductMetkaDto() when $default != null:
return $default(_that.id,_that.name,_that.colorBackground,_that.colorText,_that.image,_that.order,_that.activeMain);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductMetkaDto implements ProductMetkaDto {
  const _ProductMetkaDto({this.id, this.name, this.colorBackground, this.colorText, this.image, this.order, @JsonKey(name: 'activeMain', fromJson: _boolFromJson) this.activeMain});
  factory _ProductMetkaDto.fromJson(Map<String, dynamic> json) => _$ProductMetkaDtoFromJson(json);

@override final  int? id;
@override final  String? name;
@override final  String? colorBackground;
@override final  String? colorText;
@override final  String? image;
@override final  int? order;
@override@JsonKey(name: 'activeMain', fromJson: _boolFromJson) final  bool? activeMain;

/// Create a copy of ProductMetkaDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductMetkaDtoCopyWith<_ProductMetkaDto> get copyWith => __$ProductMetkaDtoCopyWithImpl<_ProductMetkaDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductMetkaDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductMetkaDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.colorBackground, colorBackground) || other.colorBackground == colorBackground)&&(identical(other.colorText, colorText) || other.colorText == colorText)&&(identical(other.image, image) || other.image == image)&&(identical(other.order, order) || other.order == order)&&(identical(other.activeMain, activeMain) || other.activeMain == activeMain));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,colorBackground,colorText,image,order,activeMain);
}

@override
String toString() {
    return 'ProductMetkaDto(id: $id, name: $name, colorBackground: $colorBackground, colorText: $colorText, image: $image, order: $order, activeMain: $activeMain)';
}


}

/// @nodoc
abstract mixin class _$ProductMetkaDtoCopyWith<$Res> implements $ProductMetkaDtoCopyWith<$Res> {
  factory _$ProductMetkaDtoCopyWith(_ProductMetkaDto value, $Res Function(_ProductMetkaDto) _then) = __$ProductMetkaDtoCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? name, String? colorBackground, String? colorText, String? image, int? order,@JsonKey(name: 'activeMain', fromJson: _boolFromJson) bool? activeMain
});




}
/// @nodoc
class __$ProductMetkaDtoCopyWithImpl<$Res>
    implements _$ProductMetkaDtoCopyWith<$Res> {
  __$ProductMetkaDtoCopyWithImpl(this._self, this._then);

  final _ProductMetkaDto _self;
  final $Res Function(_ProductMetkaDto) _then;

/// Create a copy of ProductMetkaDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? colorBackground = freezed,Object? colorText = freezed,Object? image = freezed,Object? order = freezed,Object? activeMain = freezed,}) {
  return _then(_ProductMetkaDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,colorBackground: freezed == colorBackground ? _self.colorBackground : colorBackground // ignore: cast_nullable_to_non_nullable
as String?,colorText: freezed == colorText ? _self.colorText : colorText // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int?,activeMain: freezed == activeMain ? _self.activeMain : activeMain // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$ShopProductPriceDto {

@_NullablePriceConverter() double? get price;@JsonKey(name: 'discounted_price', fromJson: _priceFromJson) double? get discountedPrice;@JsonKey(name: 'in_stock', fromJson: _boolFromJson) bool get inStock; int? get quantity;
/// Create a copy of ShopProductPriceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopProductPriceDtoCopyWith<ShopProductPriceDto> get copyWith => _$ShopProductPriceDtoCopyWithImpl<ShopProductPriceDto>(this as ShopProductPriceDto, _$identity);

  /// Serializes this ShopProductPriceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShopProductPriceDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopProductPriceDto&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.discountedPrice, _this.discountedPrice) || other.discountedPrice == _this.discountedPrice)&&(identical(other.inStock, _this.inStock) || other.inStock == _this.inStock)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShopProductPriceDto;
  return Object.hash(runtimeType,_this.price,_this.discountedPrice,_this.inStock,_this.quantity);
}

@override
String toString() {
  final _this = this as ShopProductPriceDto;
  return 'ShopProductPriceDto(price: ${_this.price}, discountedPrice: ${_this.discountedPrice}, inStock: ${_this.inStock}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $ShopProductPriceDtoCopyWith<$Res>  {
  factory $ShopProductPriceDtoCopyWith(ShopProductPriceDto value, $Res Function(ShopProductPriceDto) _then) = _$ShopProductPriceDtoCopyWithImpl;
@useResult
$Res call({
@_NullablePriceConverter() double? price,@JsonKey(name: 'discounted_price', fromJson: _priceFromJson) double? discountedPrice,@JsonKey(name: 'in_stock', fromJson: _boolFromJson) bool inStock, int? quantity
});




}
/// @nodoc
class _$ShopProductPriceDtoCopyWithImpl<$Res>
    implements $ShopProductPriceDtoCopyWith<$Res> {
  _$ShopProductPriceDtoCopyWithImpl(this._self, this._then);

  final ShopProductPriceDto _self;
  final $Res Function(ShopProductPriceDto) _then;

/// Create a copy of ShopProductPriceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? price = freezed,Object? discountedPrice = freezed,Object? inStock = null,Object? quantity = freezed,}) {
  return _then(ShopProductPriceDto(
price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,discountedPrice: freezed == discountedPrice ? _self.discountedPrice : discountedPrice // ignore: cast_nullable_to_non_nullable
as double?,inStock: null == inStock ? _self.inStock : inStock // ignore: cast_nullable_to_non_nullable
as bool,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShopProductPriceDto].
extension ShopProductPriceDtoPatterns on ShopProductPriceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShopProductPriceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShopProductPriceDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShopProductPriceDto value)  $default,){
final _that = this;
switch (_that) {
case _ShopProductPriceDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShopProductPriceDto value)?  $default,){
final _that = this;
switch (_that) {
case _ShopProductPriceDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@_NullablePriceConverter()  double? price, @JsonKey(name: 'discounted_price', fromJson: _priceFromJson)  double? discountedPrice, @JsonKey(name: 'in_stock', fromJson: _boolFromJson)  bool inStock,  int? quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShopProductPriceDto() when $default != null:
return $default(_that.price,_that.discountedPrice,_that.inStock,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@_NullablePriceConverter()  double? price, @JsonKey(name: 'discounted_price', fromJson: _priceFromJson)  double? discountedPrice, @JsonKey(name: 'in_stock', fromJson: _boolFromJson)  bool inStock,  int? quantity)  $default,) {final _that = this;
switch (_that) {
case _ShopProductPriceDto():
return $default(_that.price,_that.discountedPrice,_that.inStock,_that.quantity);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@_NullablePriceConverter()  double? price, @JsonKey(name: 'discounted_price', fromJson: _priceFromJson)  double? discountedPrice, @JsonKey(name: 'in_stock', fromJson: _boolFromJson)  bool inStock,  int? quantity)?  $default,) {final _that = this;
switch (_that) {
case _ShopProductPriceDto() when $default != null:
return $default(_that.price,_that.discountedPrice,_that.inStock,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShopProductPriceDto implements ShopProductPriceDto {
  const _ShopProductPriceDto({@_NullablePriceConverter() this.price, @JsonKey(name: 'discounted_price', fromJson: _priceFromJson) this.discountedPrice, @JsonKey(name: 'in_stock', fromJson: _boolFromJson) this.inStock = false, this.quantity});
  factory _ShopProductPriceDto.fromJson(Map<String, dynamic> json) => _$ShopProductPriceDtoFromJson(json);

@override@_NullablePriceConverter() final  double? price;
@override@JsonKey(name: 'discounted_price', fromJson: _priceFromJson) final  double? discountedPrice;
@override@JsonKey(name: 'in_stock', fromJson: _boolFromJson) final  bool inStock;
@override final  int? quantity;

/// Create a copy of ShopProductPriceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShopProductPriceDtoCopyWith<_ShopProductPriceDto> get copyWith => __$ShopProductPriceDtoCopyWithImpl<_ShopProductPriceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShopProductPriceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShopProductPriceDto&&(identical(other.price, price) || other.price == price)&&(identical(other.discountedPrice, discountedPrice) || other.discountedPrice == discountedPrice)&&(identical(other.inStock, inStock) || other.inStock == inStock)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,price,discountedPrice,inStock,quantity);
}

@override
String toString() {
    return 'ShopProductPriceDto(price: $price, discountedPrice: $discountedPrice, inStock: $inStock, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$ShopProductPriceDtoCopyWith<$Res> implements $ShopProductPriceDtoCopyWith<$Res> {
  factory _$ShopProductPriceDtoCopyWith(_ShopProductPriceDto value, $Res Function(_ShopProductPriceDto) _then) = __$ShopProductPriceDtoCopyWithImpl;
@override @useResult
$Res call({
@_NullablePriceConverter() double? price,@JsonKey(name: 'discounted_price', fromJson: _priceFromJson) double? discountedPrice,@JsonKey(name: 'in_stock', fromJson: _boolFromJson) bool inStock, int? quantity
});




}
/// @nodoc
class __$ShopProductPriceDtoCopyWithImpl<$Res>
    implements _$ShopProductPriceDtoCopyWith<$Res> {
  __$ShopProductPriceDtoCopyWithImpl(this._self, this._then);

  final _ShopProductPriceDto _self;
  final $Res Function(_ShopProductPriceDto) _then;

/// Create a copy of ShopProductPriceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? price = freezed,Object? discountedPrice = freezed,Object? inStock = null,Object? quantity = freezed,}) {
  return _then(_ShopProductPriceDto(
price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,discountedPrice: freezed == discountedPrice ? _self.discountedPrice : discountedPrice // ignore: cast_nullable_to_non_nullable
as double?,inStock: null == inStock ? _self.inStock : inStock // ignore: cast_nullable_to_non_nullable
as bool,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ProductAttributeDto {

 String? get name; String? get slug; List<AttributeVariantDto> get variants;
/// Create a copy of ProductAttributeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductAttributeDtoCopyWith<ProductAttributeDto> get copyWith => _$ProductAttributeDtoCopyWithImpl<ProductAttributeDto>(this as ProductAttributeDto, _$identity);

  /// Serializes this ProductAttributeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductAttributeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductAttributeDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&const DeepCollectionEquality().equals(other.variants, _this.variants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductAttributeDto;
  return Object.hash(runtimeType,_this.name,_this.slug,const DeepCollectionEquality().hash(_this.variants));
}

@override
String toString() {
  final _this = this as ProductAttributeDto;
  return 'ProductAttributeDto(name: ${_this.name}, slug: ${_this.slug}, variants: ${_this.variants})';
}


}

/// @nodoc
abstract mixin class $ProductAttributeDtoCopyWith<$Res>  {
  factory $ProductAttributeDtoCopyWith(ProductAttributeDto value, $Res Function(ProductAttributeDto) _then) = _$ProductAttributeDtoCopyWithImpl;
@useResult
$Res call({
 String? name, String? slug, List<AttributeVariantDto> variants
});




}
/// @nodoc
class _$ProductAttributeDtoCopyWithImpl<$Res>
    implements $ProductAttributeDtoCopyWith<$Res> {
  _$ProductAttributeDtoCopyWithImpl(this._self, this._then);

  final ProductAttributeDto _self;
  final $Res Function(ProductAttributeDto) _then;

/// Create a copy of ProductAttributeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? slug = freezed,Object? variants = null,}) {
  return _then(ProductAttributeDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,variants: null == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<AttributeVariantDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductAttributeDto].
extension ProductAttributeDtoPatterns on ProductAttributeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductAttributeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductAttributeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductAttributeDto value)  $default,){
final _that = this;
switch (_that) {
case _ProductAttributeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductAttributeDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProductAttributeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? slug,  List<AttributeVariantDto> variants)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductAttributeDto() when $default != null:
return $default(_that.name,_that.slug,_that.variants);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? slug,  List<AttributeVariantDto> variants)  $default,) {final _that = this;
switch (_that) {
case _ProductAttributeDto():
return $default(_that.name,_that.slug,_that.variants);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? slug,  List<AttributeVariantDto> variants)?  $default,) {final _that = this;
switch (_that) {
case _ProductAttributeDto() when $default != null:
return $default(_that.name,_that.slug,_that.variants);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductAttributeDto implements ProductAttributeDto {
  const _ProductAttributeDto({this.name, this.slug,  List<AttributeVariantDto> variants = const []}): _variants = variants;
  factory _ProductAttributeDto.fromJson(Map<String, dynamic> json) => _$ProductAttributeDtoFromJson(json);

@override final  String? name;
@override final  String? slug;
 final  List<AttributeVariantDto> _variants;
@override@JsonKey() List<AttributeVariantDto> get variants {
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_variants);
}


/// Create a copy of ProductAttributeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductAttributeDtoCopyWith<_ProductAttributeDto> get copyWith => __$ProductAttributeDtoCopyWithImpl<_ProductAttributeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductAttributeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductAttributeDto&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&const DeepCollectionEquality().equals(other.variants, _variants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,slug,const DeepCollectionEquality().hash(_variants));
}

@override
String toString() {
    return 'ProductAttributeDto(name: $name, slug: $slug, variants: $variants)';
}


}

/// @nodoc
abstract mixin class _$ProductAttributeDtoCopyWith<$Res> implements $ProductAttributeDtoCopyWith<$Res> {
  factory _$ProductAttributeDtoCopyWith(_ProductAttributeDto value, $Res Function(_ProductAttributeDto) _then) = __$ProductAttributeDtoCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? slug, List<AttributeVariantDto> variants
});




}
/// @nodoc
class __$ProductAttributeDtoCopyWithImpl<$Res>
    implements _$ProductAttributeDtoCopyWith<$Res> {
  __$ProductAttributeDtoCopyWithImpl(this._self, this._then);

  final _ProductAttributeDto _self;
  final $Res Function(_ProductAttributeDto) _then;

/// Create a copy of ProductAttributeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? slug = freezed,Object? variants = null,}) {
  return _then(_ProductAttributeDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,variants: null == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<AttributeVariantDto>,
  ));
}


}


/// @nodoc
mixin _$AttributeVariantDto {

 String? get name; AttributeVariantPivotDto? get pivot;
/// Create a copy of AttributeVariantDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttributeVariantDtoCopyWith<AttributeVariantDto> get copyWith => _$AttributeVariantDtoCopyWithImpl<AttributeVariantDto>(this as AttributeVariantDto, _$identity);

  /// Serializes this AttributeVariantDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AttributeVariantDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttributeVariantDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.pivot, _this.pivot) || other.pivot == _this.pivot));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AttributeVariantDto;
  return Object.hash(runtimeType,_this.name,_this.pivot);
}

@override
String toString() {
  final _this = this as AttributeVariantDto;
  return 'AttributeVariantDto(name: ${_this.name}, pivot: ${_this.pivot})';
}


}

/// @nodoc
abstract mixin class $AttributeVariantDtoCopyWith<$Res>  {
  factory $AttributeVariantDtoCopyWith(AttributeVariantDto value, $Res Function(AttributeVariantDto) _then) = _$AttributeVariantDtoCopyWithImpl;
@useResult
$Res call({
 String? name, AttributeVariantPivotDto? pivot
});


$AttributeVariantPivotDtoCopyWith<$Res>? get pivot;

}
/// @nodoc
class _$AttributeVariantDtoCopyWithImpl<$Res>
    implements $AttributeVariantDtoCopyWith<$Res> {
  _$AttributeVariantDtoCopyWithImpl(this._self, this._then);

  final AttributeVariantDto _self;
  final $Res Function(AttributeVariantDto) _then;

/// Create a copy of AttributeVariantDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? pivot = freezed,}) {
  return _then(AttributeVariantDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,pivot: freezed == pivot ? _self.pivot : pivot // ignore: cast_nullable_to_non_nullable
as AttributeVariantPivotDto?,
  ));
}
/// Create a copy of AttributeVariantDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttributeVariantPivotDtoCopyWith<$Res>? get pivot {
    if (_self.pivot == null) {
    return null;
  }

  return $AttributeVariantPivotDtoCopyWith<$Res>(_self.pivot!, (value) {
    return _then(_self.copyWith(pivot: value));
  });
}
}


/// Adds pattern-matching-related methods to [AttributeVariantDto].
extension AttributeVariantDtoPatterns on AttributeVariantDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttributeVariantDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttributeVariantDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttributeVariantDto value)  $default,){
final _that = this;
switch (_that) {
case _AttributeVariantDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttributeVariantDto value)?  $default,){
final _that = this;
switch (_that) {
case _AttributeVariantDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  AttributeVariantPivotDto? pivot)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttributeVariantDto() when $default != null:
return $default(_that.name,_that.pivot);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  AttributeVariantPivotDto? pivot)  $default,) {final _that = this;
switch (_that) {
case _AttributeVariantDto():
return $default(_that.name,_that.pivot);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  AttributeVariantPivotDto? pivot)?  $default,) {final _that = this;
switch (_that) {
case _AttributeVariantDto() when $default != null:
return $default(_that.name,_that.pivot);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttributeVariantDto implements AttributeVariantDto {
  const _AttributeVariantDto({this.name, this.pivot});
  factory _AttributeVariantDto.fromJson(Map<String, dynamic> json) => _$AttributeVariantDtoFromJson(json);

@override final  String? name;
@override final  AttributeVariantPivotDto? pivot;

/// Create a copy of AttributeVariantDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttributeVariantDtoCopyWith<_AttributeVariantDto> get copyWith => __$AttributeVariantDtoCopyWithImpl<_AttributeVariantDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttributeVariantDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttributeVariantDto&&(identical(other.name, name) || other.name == name)&&(identical(other.pivot, pivot) || other.pivot == pivot));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,pivot);
}

@override
String toString() {
    return 'AttributeVariantDto(name: $name, pivot: $pivot)';
}


}

/// @nodoc
abstract mixin class _$AttributeVariantDtoCopyWith<$Res> implements $AttributeVariantDtoCopyWith<$Res> {
  factory _$AttributeVariantDtoCopyWith(_AttributeVariantDto value, $Res Function(_AttributeVariantDto) _then) = __$AttributeVariantDtoCopyWithImpl;
@override @useResult
$Res call({
 String? name, AttributeVariantPivotDto? pivot
});


@override $AttributeVariantPivotDtoCopyWith<$Res>? get pivot;

}
/// @nodoc
class __$AttributeVariantDtoCopyWithImpl<$Res>
    implements _$AttributeVariantDtoCopyWith<$Res> {
  __$AttributeVariantDtoCopyWithImpl(this._self, this._then);

  final _AttributeVariantDto _self;
  final $Res Function(_AttributeVariantDto) _then;

/// Create a copy of AttributeVariantDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? pivot = freezed,}) {
  return _then(_AttributeVariantDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,pivot: freezed == pivot ? _self.pivot : pivot // ignore: cast_nullable_to_non_nullable
as AttributeVariantPivotDto?,
  ));
}

/// Create a copy of AttributeVariantDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttributeVariantPivotDtoCopyWith<$Res>? get pivot {
    if (_self.pivot == null) {
    return null;
  }

  return $AttributeVariantPivotDtoCopyWith<$Res>(_self.pivot!, (value) {
    return _then(_self.copyWith(pivot: value));
  });
}
}


/// @nodoc
mixin _$AttributeVariantPivotDto {

@JsonKey(name: 'product_id') int? get productId;
/// Create a copy of AttributeVariantPivotDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttributeVariantPivotDtoCopyWith<AttributeVariantPivotDto> get copyWith => _$AttributeVariantPivotDtoCopyWithImpl<AttributeVariantPivotDto>(this as AttributeVariantPivotDto, _$identity);

  /// Serializes this AttributeVariantPivotDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AttributeVariantPivotDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttributeVariantPivotDto&&(identical(other.productId, _this.productId) || other.productId == _this.productId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AttributeVariantPivotDto;
  return Object.hash(runtimeType,_this.productId);
}

@override
String toString() {
  final _this = this as AttributeVariantPivotDto;
  return 'AttributeVariantPivotDto(productId: ${_this.productId})';
}


}

/// @nodoc
abstract mixin class $AttributeVariantPivotDtoCopyWith<$Res>  {
  factory $AttributeVariantPivotDtoCopyWith(AttributeVariantPivotDto value, $Res Function(AttributeVariantPivotDto) _then) = _$AttributeVariantPivotDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'product_id') int? productId
});




}
/// @nodoc
class _$AttributeVariantPivotDtoCopyWithImpl<$Res>
    implements $AttributeVariantPivotDtoCopyWith<$Res> {
  _$AttributeVariantPivotDtoCopyWithImpl(this._self, this._then);

  final AttributeVariantPivotDto _self;
  final $Res Function(AttributeVariantPivotDto) _then;

/// Create a copy of AttributeVariantPivotDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = freezed,}) {
  return _then(AttributeVariantPivotDto(
productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AttributeVariantPivotDto].
extension AttributeVariantPivotDtoPatterns on AttributeVariantPivotDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttributeVariantPivotDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttributeVariantPivotDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttributeVariantPivotDto value)  $default,){
final _that = this;
switch (_that) {
case _AttributeVariantPivotDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttributeVariantPivotDto value)?  $default,){
final _that = this;
switch (_that) {
case _AttributeVariantPivotDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'product_id')  int? productId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttributeVariantPivotDto() when $default != null:
return $default(_that.productId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'product_id')  int? productId)  $default,) {final _that = this;
switch (_that) {
case _AttributeVariantPivotDto():
return $default(_that.productId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'product_id')  int? productId)?  $default,) {final _that = this;
switch (_that) {
case _AttributeVariantPivotDto() when $default != null:
return $default(_that.productId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttributeVariantPivotDto implements AttributeVariantPivotDto {
  const _AttributeVariantPivotDto({@JsonKey(name: 'product_id') this.productId});
  factory _AttributeVariantPivotDto.fromJson(Map<String, dynamic> json) => _$AttributeVariantPivotDtoFromJson(json);

@override@JsonKey(name: 'product_id') final  int? productId;

/// Create a copy of AttributeVariantPivotDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttributeVariantPivotDtoCopyWith<_AttributeVariantPivotDto> get copyWith => __$AttributeVariantPivotDtoCopyWithImpl<_AttributeVariantPivotDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttributeVariantPivotDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttributeVariantPivotDto&&(identical(other.productId, productId) || other.productId == productId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productId);
}

@override
String toString() {
    return 'AttributeVariantPivotDto(productId: $productId)';
}


}

/// @nodoc
abstract mixin class _$AttributeVariantPivotDtoCopyWith<$Res> implements $AttributeVariantPivotDtoCopyWith<$Res> {
  factory _$AttributeVariantPivotDtoCopyWith(_AttributeVariantPivotDto value, $Res Function(_AttributeVariantPivotDto) _then) = __$AttributeVariantPivotDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'product_id') int? productId
});




}
/// @nodoc
class __$AttributeVariantPivotDtoCopyWithImpl<$Res>
    implements _$AttributeVariantPivotDtoCopyWith<$Res> {
  __$AttributeVariantPivotDtoCopyWithImpl(this._self, this._then);

  final _AttributeVariantPivotDto _self;
  final $Res Function(_AttributeVariantPivotDto) _then;

/// Create a copy of AttributeVariantPivotDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = freezed,}) {
  return _then(_AttributeVariantPivotDto(
productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$BrandSummaryDto {

 int? get id; String? get name;
/// Create a copy of BrandSummaryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrandSummaryDtoCopyWith<BrandSummaryDto> get copyWith => _$BrandSummaryDtoCopyWithImpl<BrandSummaryDto>(this as BrandSummaryDto, _$identity);

  /// Serializes this BrandSummaryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BrandSummaryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrandSummaryDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BrandSummaryDto;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as BrandSummaryDto;
  return 'BrandSummaryDto(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $BrandSummaryDtoCopyWith<$Res>  {
  factory $BrandSummaryDtoCopyWith(BrandSummaryDto value, $Res Function(BrandSummaryDto) _then) = _$BrandSummaryDtoCopyWithImpl;
@useResult
$Res call({
 int? id, String? name
});




}
/// @nodoc
class _$BrandSummaryDtoCopyWithImpl<$Res>
    implements $BrandSummaryDtoCopyWith<$Res> {
  _$BrandSummaryDtoCopyWithImpl(this._self, this._then);

  final BrandSummaryDto _self;
  final $Res Function(BrandSummaryDto) _then;

/// Create a copy of BrandSummaryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(BrandSummaryDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BrandSummaryDto].
extension BrandSummaryDtoPatterns on BrandSummaryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrandSummaryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrandSummaryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrandSummaryDto value)  $default,){
final _that = this;
switch (_that) {
case _BrandSummaryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrandSummaryDto value)?  $default,){
final _that = this;
switch (_that) {
case _BrandSummaryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrandSummaryDto() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? name)  $default,) {final _that = this;
switch (_that) {
case _BrandSummaryDto():
return $default(_that.id,_that.name);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? name)?  $default,) {final _that = this;
switch (_that) {
case _BrandSummaryDto() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BrandSummaryDto implements BrandSummaryDto {
  const _BrandSummaryDto({this.id, this.name});
  factory _BrandSummaryDto.fromJson(Map<String, dynamic> json) => _$BrandSummaryDtoFromJson(json);

@override final  int? id;
@override final  String? name;

/// Create a copy of BrandSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrandSummaryDtoCopyWith<_BrandSummaryDto> get copyWith => __$BrandSummaryDtoCopyWithImpl<_BrandSummaryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BrandSummaryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrandSummaryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'BrandSummaryDto(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$BrandSummaryDtoCopyWith<$Res> implements $BrandSummaryDtoCopyWith<$Res> {
  factory _$BrandSummaryDtoCopyWith(_BrandSummaryDto value, $Res Function(_BrandSummaryDto) _then) = __$BrandSummaryDtoCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? name
});




}
/// @nodoc
class __$BrandSummaryDtoCopyWithImpl<$Res>
    implements _$BrandSummaryDtoCopyWith<$Res> {
  __$BrandSummaryDtoCopyWithImpl(this._self, this._then);

  final _BrandSummaryDto _self;
  final $Res Function(_BrandSummaryDto) _then;

/// Create a copy of BrandSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_BrandSummaryDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CategorySummaryDto {

 String? get name; String? get slug;
/// Create a copy of CategorySummaryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategorySummaryDtoCopyWith<CategorySummaryDto> get copyWith => _$CategorySummaryDtoCopyWithImpl<CategorySummaryDto>(this as CategorySummaryDto, _$identity);

  /// Serializes this CategorySummaryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CategorySummaryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategorySummaryDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CategorySummaryDto;
  return Object.hash(runtimeType,_this.name,_this.slug);
}

@override
String toString() {
  final _this = this as CategorySummaryDto;
  return 'CategorySummaryDto(name: ${_this.name}, slug: ${_this.slug})';
}


}

/// @nodoc
abstract mixin class $CategorySummaryDtoCopyWith<$Res>  {
  factory $CategorySummaryDtoCopyWith(CategorySummaryDto value, $Res Function(CategorySummaryDto) _then) = _$CategorySummaryDtoCopyWithImpl;
@useResult
$Res call({
 String? name, String? slug
});




}
/// @nodoc
class _$CategorySummaryDtoCopyWithImpl<$Res>
    implements $CategorySummaryDtoCopyWith<$Res> {
  _$CategorySummaryDtoCopyWithImpl(this._self, this._then);

  final CategorySummaryDto _self;
  final $Res Function(CategorySummaryDto) _then;

/// Create a copy of CategorySummaryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? slug = freezed,}) {
  return _then(CategorySummaryDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CategorySummaryDto].
extension CategorySummaryDtoPatterns on CategorySummaryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategorySummaryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategorySummaryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategorySummaryDto value)  $default,){
final _that = this;
switch (_that) {
case _CategorySummaryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategorySummaryDto value)?  $default,){
final _that = this;
switch (_that) {
case _CategorySummaryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? slug)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategorySummaryDto() when $default != null:
return $default(_that.name,_that.slug);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? slug)  $default,) {final _that = this;
switch (_that) {
case _CategorySummaryDto():
return $default(_that.name,_that.slug);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? slug)?  $default,) {final _that = this;
switch (_that) {
case _CategorySummaryDto() when $default != null:
return $default(_that.name,_that.slug);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CategorySummaryDto implements CategorySummaryDto {
  const _CategorySummaryDto({this.name, this.slug});
  factory _CategorySummaryDto.fromJson(Map<String, dynamic> json) => _$CategorySummaryDtoFromJson(json);

@override final  String? name;
@override final  String? slug;

/// Create a copy of CategorySummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategorySummaryDtoCopyWith<_CategorySummaryDto> get copyWith => __$CategorySummaryDtoCopyWithImpl<_CategorySummaryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategorySummaryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategorySummaryDto&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,slug);
}

@override
String toString() {
    return 'CategorySummaryDto(name: $name, slug: $slug)';
}


}

/// @nodoc
abstract mixin class _$CategorySummaryDtoCopyWith<$Res> implements $CategorySummaryDtoCopyWith<$Res> {
  factory _$CategorySummaryDtoCopyWith(_CategorySummaryDto value, $Res Function(_CategorySummaryDto) _then) = __$CategorySummaryDtoCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? slug
});




}
/// @nodoc
class __$CategorySummaryDtoCopyWithImpl<$Res>
    implements _$CategorySummaryDtoCopyWith<$Res> {
  __$CategorySummaryDtoCopyWithImpl(this._self, this._then);

  final _CategorySummaryDto _self;
  final $Res Function(_CategorySummaryDto) _then;

/// Create a copy of CategorySummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? slug = freezed,}) {
  return _then(_CategorySummaryDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
