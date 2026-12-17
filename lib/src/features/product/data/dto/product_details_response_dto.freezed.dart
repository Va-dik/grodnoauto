// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_details_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductDetailsResponseDto {

 bool? get success; ProductDetailsDataDto? get data;
/// Create a copy of ProductDetailsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDetailsResponseDtoCopyWith<ProductDetailsResponseDto> get copyWith => _$ProductDetailsResponseDtoCopyWithImpl<ProductDetailsResponseDto>(this as ProductDetailsResponseDto, _$identity);

  /// Serializes this ProductDetailsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductDetailsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDetailsResponseDto&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductDetailsResponseDto;
  return Object.hash(runtimeType,_this.success,_this.data);
}

@override
String toString() {
  final _this = this as ProductDetailsResponseDto;
  return 'ProductDetailsResponseDto(success: ${_this.success}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $ProductDetailsResponseDtoCopyWith<$Res>  {
  factory $ProductDetailsResponseDtoCopyWith(ProductDetailsResponseDto value, $Res Function(ProductDetailsResponseDto) _then) = _$ProductDetailsResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool? success, ProductDetailsDataDto? data
});


$ProductDetailsDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$ProductDetailsResponseDtoCopyWithImpl<$Res>
    implements $ProductDetailsResponseDtoCopyWith<$Res> {
  _$ProductDetailsResponseDtoCopyWithImpl(this._self, this._then);

  final ProductDetailsResponseDto _self;
  final $Res Function(ProductDetailsResponseDto) _then;

/// Create a copy of ProductDetailsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? data = freezed,}) {
  return _then(ProductDetailsResponseDto(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ProductDetailsDataDto?,
  ));
}
/// Create a copy of ProductDetailsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductDetailsDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $ProductDetailsDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductDetailsResponseDto].
extension ProductDetailsResponseDtoPatterns on ProductDetailsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductDetailsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductDetailsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductDetailsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ProductDetailsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductDetailsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProductDetailsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  ProductDetailsDataDto? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductDetailsResponseDto() when $default != null:
return $default(_that.success,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  ProductDetailsDataDto? data)  $default,) {final _that = this;
switch (_that) {
case _ProductDetailsResponseDto():
return $default(_that.success,_that.data);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  ProductDetailsDataDto? data)?  $default,) {final _that = this;
switch (_that) {
case _ProductDetailsResponseDto() when $default != null:
return $default(_that.success,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductDetailsResponseDto implements ProductDetailsResponseDto {
  const _ProductDetailsResponseDto({this.success, this.data});
  factory _ProductDetailsResponseDto.fromJson(Map<String, dynamic> json) => _$ProductDetailsResponseDtoFromJson(json);

@override final  bool? success;
@override final  ProductDetailsDataDto? data;

/// Create a copy of ProductDetailsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductDetailsResponseDtoCopyWith<_ProductDetailsResponseDto> get copyWith => __$ProductDetailsResponseDtoCopyWithImpl<_ProductDetailsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductDetailsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDetailsResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,data);
}

@override
String toString() {
    return 'ProductDetailsResponseDto(success: $success, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ProductDetailsResponseDtoCopyWith<$Res> implements $ProductDetailsResponseDtoCopyWith<$Res> {
  factory _$ProductDetailsResponseDtoCopyWith(_ProductDetailsResponseDto value, $Res Function(_ProductDetailsResponseDto) _then) = __$ProductDetailsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool? success, ProductDetailsDataDto? data
});


@override $ProductDetailsDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$ProductDetailsResponseDtoCopyWithImpl<$Res>
    implements _$ProductDetailsResponseDtoCopyWith<$Res> {
  __$ProductDetailsResponseDtoCopyWithImpl(this._self, this._then);

  final _ProductDetailsResponseDto _self;
  final $Res Function(_ProductDetailsResponseDto) _then;

/// Create a copy of ProductDetailsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? data = freezed,}) {
  return _then(_ProductDetailsResponseDto(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ProductDetailsDataDto?,
  ));
}

/// Create a copy of ProductDetailsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductDetailsDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $ProductDetailsDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$ProductDetailsDataDto {

 ProductDetailsDto? get product;
/// Create a copy of ProductDetailsDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDetailsDataDtoCopyWith<ProductDetailsDataDto> get copyWith => _$ProductDetailsDataDtoCopyWithImpl<ProductDetailsDataDto>(this as ProductDetailsDataDto, _$identity);

  /// Serializes this ProductDetailsDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductDetailsDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDetailsDataDto&&(identical(other.product, _this.product) || other.product == _this.product));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductDetailsDataDto;
  return Object.hash(runtimeType,_this.product);
}

@override
String toString() {
  final _this = this as ProductDetailsDataDto;
  return 'ProductDetailsDataDto(product: ${_this.product})';
}


}

/// @nodoc
abstract mixin class $ProductDetailsDataDtoCopyWith<$Res>  {
  factory $ProductDetailsDataDtoCopyWith(ProductDetailsDataDto value, $Res Function(ProductDetailsDataDto) _then) = _$ProductDetailsDataDtoCopyWithImpl;
@useResult
$Res call({
 ProductDetailsDto? product
});


$ProductDetailsDtoCopyWith<$Res>? get product;

}
/// @nodoc
class _$ProductDetailsDataDtoCopyWithImpl<$Res>
    implements $ProductDetailsDataDtoCopyWith<$Res> {
  _$ProductDetailsDataDtoCopyWithImpl(this._self, this._then);

  final ProductDetailsDataDto _self;
  final $Res Function(ProductDetailsDataDto) _then;

/// Create a copy of ProductDetailsDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? product = freezed,}) {
  return _then(ProductDetailsDataDto(
product: freezed == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductDetailsDto?,
  ));
}
/// Create a copy of ProductDetailsDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductDetailsDtoCopyWith<$Res>? get product {
    if (_self.product == null) {
    return null;
  }

  return $ProductDetailsDtoCopyWith<$Res>(_self.product!, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductDetailsDataDto].
extension ProductDetailsDataDtoPatterns on ProductDetailsDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductDetailsDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductDetailsDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductDetailsDataDto value)  $default,){
final _that = this;
switch (_that) {
case _ProductDetailsDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductDetailsDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProductDetailsDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductDetailsDto? product)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductDetailsDataDto() when $default != null:
return $default(_that.product);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductDetailsDto? product)  $default,) {final _that = this;
switch (_that) {
case _ProductDetailsDataDto():
return $default(_that.product);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductDetailsDto? product)?  $default,) {final _that = this;
switch (_that) {
case _ProductDetailsDataDto() when $default != null:
return $default(_that.product);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductDetailsDataDto implements ProductDetailsDataDto {
  const _ProductDetailsDataDto({this.product});
  factory _ProductDetailsDataDto.fromJson(Map<String, dynamic> json) => _$ProductDetailsDataDtoFromJson(json);

@override final  ProductDetailsDto? product;

/// Create a copy of ProductDetailsDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductDetailsDataDtoCopyWith<_ProductDetailsDataDto> get copyWith => __$ProductDetailsDataDtoCopyWithImpl<_ProductDetailsDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductDetailsDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDetailsDataDto&&(identical(other.product, product) || other.product == product));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,product);
}

@override
String toString() {
    return 'ProductDetailsDataDto(product: $product)';
}


}

/// @nodoc
abstract mixin class _$ProductDetailsDataDtoCopyWith<$Res> implements $ProductDetailsDataDtoCopyWith<$Res> {
  factory _$ProductDetailsDataDtoCopyWith(_ProductDetailsDataDto value, $Res Function(_ProductDetailsDataDto) _then) = __$ProductDetailsDataDtoCopyWithImpl;
@override @useResult
$Res call({
 ProductDetailsDto? product
});


@override $ProductDetailsDtoCopyWith<$Res>? get product;

}
/// @nodoc
class __$ProductDetailsDataDtoCopyWithImpl<$Res>
    implements _$ProductDetailsDataDtoCopyWith<$Res> {
  __$ProductDetailsDataDtoCopyWithImpl(this._self, this._then);

  final _ProductDetailsDataDto _self;
  final $Res Function(_ProductDetailsDataDto) _then;

/// Create a copy of ProductDetailsDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? product = freezed,}) {
  return _then(_ProductDetailsDataDto(
product: freezed == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductDetailsDto?,
  ));
}

/// Create a copy of ProductDetailsDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductDetailsDtoCopyWith<$Res>? get product {
    if (_self.product == null) {
    return null;
  }

  return $ProductDetailsDtoCopyWith<$Res>(_self.product!, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}


/// @nodoc
mixin _$ProductDetailsDto {

 int get id; String get name; String get slug;@JsonKey(name: 'promo_url') String? get promoUrl; String? get description; String? get sostav;@JsonKey(name: 'dop_info') String? get additionalInfo; String? get image;@JsonKey(name: 'main_image') String? get mainImage; List<String> get gallery;@JsonKey(name: 'shop_price', fromJson: _numberFromJson) double? get shopPrice;@JsonKey(name: 'shop_products_web') List<ProductShopPriceDto> get shopProductsWeb;@JsonKey(fromJson: _metkasFromJson) List<ProductDetailsMetkaDto> get metkas; ProductBrandDto? get brand; ProductCategoryDto? get category; List<ProductAttributeDto> get attributes;
/// Create a copy of ProductDetailsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDetailsDtoCopyWith<ProductDetailsDto> get copyWith => _$ProductDetailsDtoCopyWithImpl<ProductDetailsDto>(this as ProductDetailsDto, _$identity);

  /// Serializes this ProductDetailsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductDetailsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDetailsDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.promoUrl, _this.promoUrl) || other.promoUrl == _this.promoUrl)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.sostav, _this.sostav) || other.sostav == _this.sostav)&&(identical(other.additionalInfo, _this.additionalInfo) || other.additionalInfo == _this.additionalInfo)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.mainImage, _this.mainImage) || other.mainImage == _this.mainImage)&&const DeepCollectionEquality().equals(other.gallery, _this.gallery)&&(identical(other.shopPrice, _this.shopPrice) || other.shopPrice == _this.shopPrice)&&const DeepCollectionEquality().equals(other.shopProductsWeb, _this.shopProductsWeb)&&const DeepCollectionEquality().equals(other.metkas, _this.metkas)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.category, _this.category) || other.category == _this.category)&&const DeepCollectionEquality().equals(other.attributes, _this.attributes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductDetailsDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.slug,_this.promoUrl,_this.description,_this.sostav,_this.additionalInfo,_this.image,_this.mainImage,const DeepCollectionEquality().hash(_this.gallery),_this.shopPrice,const DeepCollectionEquality().hash(_this.shopProductsWeb),const DeepCollectionEquality().hash(_this.metkas),_this.brand,_this.category,const DeepCollectionEquality().hash(_this.attributes));
}

@override
String toString() {
  final _this = this as ProductDetailsDto;
  return 'ProductDetailsDto(id: ${_this.id}, name: ${_this.name}, slug: ${_this.slug}, promoUrl: ${_this.promoUrl}, description: ${_this.description}, sostav: ${_this.sostav}, additionalInfo: ${_this.additionalInfo}, image: ${_this.image}, mainImage: ${_this.mainImage}, gallery: ${_this.gallery}, shopPrice: ${_this.shopPrice}, shopProductsWeb: ${_this.shopProductsWeb}, metkas: ${_this.metkas}, brand: ${_this.brand}, category: ${_this.category}, attributes: ${_this.attributes})';
}


}

/// @nodoc
abstract mixin class $ProductDetailsDtoCopyWith<$Res>  {
  factory $ProductDetailsDtoCopyWith(ProductDetailsDto value, $Res Function(ProductDetailsDto) _then) = _$ProductDetailsDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, String slug,@JsonKey(name: 'promo_url') String? promoUrl, String? description, String? sostav,@JsonKey(name: 'dop_info') String? additionalInfo, String? image,@JsonKey(name: 'main_image') String? mainImage, List<String> gallery,@JsonKey(name: 'shop_price', fromJson: _numberFromJson) double? shopPrice,@JsonKey(name: 'shop_products_web') List<ProductShopPriceDto> shopProductsWeb,@JsonKey(fromJson: _metkasFromJson) List<ProductDetailsMetkaDto> metkas, ProductBrandDto? brand, ProductCategoryDto? category, List<ProductAttributeDto> attributes
});


$ProductBrandDtoCopyWith<$Res>? get brand;$ProductCategoryDtoCopyWith<$Res>? get category;

}
/// @nodoc
class _$ProductDetailsDtoCopyWithImpl<$Res>
    implements $ProductDetailsDtoCopyWith<$Res> {
  _$ProductDetailsDtoCopyWithImpl(this._self, this._then);

  final ProductDetailsDto _self;
  final $Res Function(ProductDetailsDto) _then;

/// Create a copy of ProductDetailsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? promoUrl = freezed,Object? description = freezed,Object? sostav = freezed,Object? additionalInfo = freezed,Object? image = freezed,Object? mainImage = freezed,Object? gallery = null,Object? shopPrice = freezed,Object? shopProductsWeb = null,Object? metkas = null,Object? brand = freezed,Object? category = freezed,Object? attributes = null,}) {
  return _then(ProductDetailsDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,promoUrl: freezed == promoUrl ? _self.promoUrl : promoUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,sostav: freezed == sostav ? _self.sostav : sostav // ignore: cast_nullable_to_non_nullable
as String?,additionalInfo: freezed == additionalInfo ? _self.additionalInfo : additionalInfo // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,mainImage: freezed == mainImage ? _self.mainImage : mainImage // ignore: cast_nullable_to_non_nullable
as String?,gallery: null == gallery ? _self.gallery : gallery // ignore: cast_nullable_to_non_nullable
as List<String>,shopPrice: freezed == shopPrice ? _self.shopPrice : shopPrice // ignore: cast_nullable_to_non_nullable
as double?,shopProductsWeb: null == shopProductsWeb ? _self.shopProductsWeb : shopProductsWeb // ignore: cast_nullable_to_non_nullable
as List<ProductShopPriceDto>,metkas: null == metkas ? _self.metkas : metkas // ignore: cast_nullable_to_non_nullable
as List<ProductDetailsMetkaDto>,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as ProductBrandDto?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ProductCategoryDto?,attributes: null == attributes ? _self.attributes : attributes // ignore: cast_nullable_to_non_nullable
as List<ProductAttributeDto>,
  ));
}
/// Create a copy of ProductDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductBrandDtoCopyWith<$Res>? get brand {
    if (_self.brand == null) {
    return null;
  }

  return $ProductBrandDtoCopyWith<$Res>(_self.brand!, (value) {
    return _then(_self.copyWith(brand: value));
  });
}/// Create a copy of ProductDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCategoryDtoCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $ProductCategoryDtoCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductDetailsDto].
extension ProductDetailsDtoPatterns on ProductDetailsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductDetailsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductDetailsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductDetailsDto value)  $default,){
final _that = this;
switch (_that) {
case _ProductDetailsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductDetailsDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProductDetailsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String slug, @JsonKey(name: 'promo_url')  String? promoUrl,  String? description,  String? sostav, @JsonKey(name: 'dop_info')  String? additionalInfo,  String? image, @JsonKey(name: 'main_image')  String? mainImage,  List<String> gallery, @JsonKey(name: 'shop_price', fromJson: _numberFromJson)  double? shopPrice, @JsonKey(name: 'shop_products_web')  List<ProductShopPriceDto> shopProductsWeb, @JsonKey(fromJson: _metkasFromJson)  List<ProductDetailsMetkaDto> metkas,  ProductBrandDto? brand,  ProductCategoryDto? category,  List<ProductAttributeDto> attributes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductDetailsDto() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.promoUrl,_that.description,_that.sostav,_that.additionalInfo,_that.image,_that.mainImage,_that.gallery,_that.shopPrice,_that.shopProductsWeb,_that.metkas,_that.brand,_that.category,_that.attributes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String slug, @JsonKey(name: 'promo_url')  String? promoUrl,  String? description,  String? sostav, @JsonKey(name: 'dop_info')  String? additionalInfo,  String? image, @JsonKey(name: 'main_image')  String? mainImage,  List<String> gallery, @JsonKey(name: 'shop_price', fromJson: _numberFromJson)  double? shopPrice, @JsonKey(name: 'shop_products_web')  List<ProductShopPriceDto> shopProductsWeb, @JsonKey(fromJson: _metkasFromJson)  List<ProductDetailsMetkaDto> metkas,  ProductBrandDto? brand,  ProductCategoryDto? category,  List<ProductAttributeDto> attributes)  $default,) {final _that = this;
switch (_that) {
case _ProductDetailsDto():
return $default(_that.id,_that.name,_that.slug,_that.promoUrl,_that.description,_that.sostav,_that.additionalInfo,_that.image,_that.mainImage,_that.gallery,_that.shopPrice,_that.shopProductsWeb,_that.metkas,_that.brand,_that.category,_that.attributes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String slug, @JsonKey(name: 'promo_url')  String? promoUrl,  String? description,  String? sostav, @JsonKey(name: 'dop_info')  String? additionalInfo,  String? image, @JsonKey(name: 'main_image')  String? mainImage,  List<String> gallery, @JsonKey(name: 'shop_price', fromJson: _numberFromJson)  double? shopPrice, @JsonKey(name: 'shop_products_web')  List<ProductShopPriceDto> shopProductsWeb, @JsonKey(fromJson: _metkasFromJson)  List<ProductDetailsMetkaDto> metkas,  ProductBrandDto? brand,  ProductCategoryDto? category,  List<ProductAttributeDto> attributes)?  $default,) {final _that = this;
switch (_that) {
case _ProductDetailsDto() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.promoUrl,_that.description,_that.sostav,_that.additionalInfo,_that.image,_that.mainImage,_that.gallery,_that.shopPrice,_that.shopProductsWeb,_that.metkas,_that.brand,_that.category,_that.attributes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductDetailsDto implements ProductDetailsDto {
  const _ProductDetailsDto({required this.id, required this.name, required this.slug, @JsonKey(name: 'promo_url') this.promoUrl, this.description, this.sostav, @JsonKey(name: 'dop_info') this.additionalInfo, this.image, @JsonKey(name: 'main_image') this.mainImage,  List<String> gallery = const [], @JsonKey(name: 'shop_price', fromJson: _numberFromJson) this.shopPrice, @JsonKey(name: 'shop_products_web')  List<ProductShopPriceDto> shopProductsWeb = const [], @JsonKey(fromJson: _metkasFromJson)  List<ProductDetailsMetkaDto> metkas = const [], this.brand, this.category,  List<ProductAttributeDto> attributes = const []}): _gallery = gallery,_shopProductsWeb = shopProductsWeb,_metkas = metkas,_attributes = attributes;
  factory _ProductDetailsDto.fromJson(Map<String, dynamic> json) => _$ProductDetailsDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  String slug;
@override@JsonKey(name: 'promo_url') final  String? promoUrl;
@override final  String? description;
@override final  String? sostav;
@override@JsonKey(name: 'dop_info') final  String? additionalInfo;
@override final  String? image;
@override@JsonKey(name: 'main_image') final  String? mainImage;
 final  List<String> _gallery;
@override@JsonKey() List<String> get gallery {
  if (_gallery is EqualUnmodifiableListView) return _gallery;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_gallery);
}

@override@JsonKey(name: 'shop_price', fromJson: _numberFromJson) final  double? shopPrice;
 final  List<ProductShopPriceDto> _shopProductsWeb;
@override@JsonKey(name: 'shop_products_web') List<ProductShopPriceDto> get shopProductsWeb {
  if (_shopProductsWeb is EqualUnmodifiableListView) return _shopProductsWeb;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shopProductsWeb);
}

 final  List<ProductDetailsMetkaDto> _metkas;
@override@JsonKey(fromJson: _metkasFromJson) List<ProductDetailsMetkaDto> get metkas {
  if (_metkas is EqualUnmodifiableListView) return _metkas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_metkas);
}

@override final  ProductBrandDto? brand;
@override final  ProductCategoryDto? category;
 final  List<ProductAttributeDto> _attributes;
@override@JsonKey() List<ProductAttributeDto> get attributes {
  if (_attributes is EqualUnmodifiableListView) return _attributes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attributes);
}


/// Create a copy of ProductDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductDetailsDtoCopyWith<_ProductDetailsDto> get copyWith => __$ProductDetailsDtoCopyWithImpl<_ProductDetailsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductDetailsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDetailsDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.promoUrl, promoUrl) || other.promoUrl == promoUrl)&&(identical(other.description, description) || other.description == description)&&(identical(other.sostav, sostav) || other.sostav == sostav)&&(identical(other.additionalInfo, additionalInfo) || other.additionalInfo == additionalInfo)&&(identical(other.image, image) || other.image == image)&&(identical(other.mainImage, mainImage) || other.mainImage == mainImage)&&const DeepCollectionEquality().equals(other.gallery, _gallery)&&(identical(other.shopPrice, shopPrice) || other.shopPrice == shopPrice)&&const DeepCollectionEquality().equals(other.shopProductsWeb, _shopProductsWeb)&&const DeepCollectionEquality().equals(other.metkas, _metkas)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.category, category) || other.category == category)&&const DeepCollectionEquality().equals(other.attributes, _attributes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,slug,promoUrl,description,sostav,additionalInfo,image,mainImage,const DeepCollectionEquality().hash(_gallery),shopPrice,const DeepCollectionEquality().hash(_shopProductsWeb),const DeepCollectionEquality().hash(_metkas),brand,category,const DeepCollectionEquality().hash(_attributes));
}

@override
String toString() {
    return 'ProductDetailsDto(id: $id, name: $name, slug: $slug, promoUrl: $promoUrl, description: $description, sostav: $sostav, additionalInfo: $additionalInfo, image: $image, mainImage: $mainImage, gallery: $gallery, shopPrice: $shopPrice, shopProductsWeb: $shopProductsWeb, metkas: $metkas, brand: $brand, category: $category, attributes: $attributes)';
}


}

/// @nodoc
abstract mixin class _$ProductDetailsDtoCopyWith<$Res> implements $ProductDetailsDtoCopyWith<$Res> {
  factory _$ProductDetailsDtoCopyWith(_ProductDetailsDto value, $Res Function(_ProductDetailsDto) _then) = __$ProductDetailsDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String slug,@JsonKey(name: 'promo_url') String? promoUrl, String? description, String? sostav,@JsonKey(name: 'dop_info') String? additionalInfo, String? image,@JsonKey(name: 'main_image') String? mainImage, List<String> gallery,@JsonKey(name: 'shop_price', fromJson: _numberFromJson) double? shopPrice,@JsonKey(name: 'shop_products_web') List<ProductShopPriceDto> shopProductsWeb,@JsonKey(fromJson: _metkasFromJson) List<ProductDetailsMetkaDto> metkas, ProductBrandDto? brand, ProductCategoryDto? category, List<ProductAttributeDto> attributes
});


@override $ProductBrandDtoCopyWith<$Res>? get brand;@override $ProductCategoryDtoCopyWith<$Res>? get category;

}
/// @nodoc
class __$ProductDetailsDtoCopyWithImpl<$Res>
    implements _$ProductDetailsDtoCopyWith<$Res> {
  __$ProductDetailsDtoCopyWithImpl(this._self, this._then);

  final _ProductDetailsDto _self;
  final $Res Function(_ProductDetailsDto) _then;

/// Create a copy of ProductDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? promoUrl = freezed,Object? description = freezed,Object? sostav = freezed,Object? additionalInfo = freezed,Object? image = freezed,Object? mainImage = freezed,Object? gallery = null,Object? shopPrice = freezed,Object? shopProductsWeb = null,Object? metkas = null,Object? brand = freezed,Object? category = freezed,Object? attributes = null,}) {
  return _then(_ProductDetailsDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,promoUrl: freezed == promoUrl ? _self.promoUrl : promoUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,sostav: freezed == sostav ? _self.sostav : sostav // ignore: cast_nullable_to_non_nullable
as String?,additionalInfo: freezed == additionalInfo ? _self.additionalInfo : additionalInfo // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,mainImage: freezed == mainImage ? _self.mainImage : mainImage // ignore: cast_nullable_to_non_nullable
as String?,gallery: null == gallery ? _self._gallery : gallery // ignore: cast_nullable_to_non_nullable
as List<String>,shopPrice: freezed == shopPrice ? _self.shopPrice : shopPrice // ignore: cast_nullable_to_non_nullable
as double?,shopProductsWeb: null == shopProductsWeb ? _self._shopProductsWeb : shopProductsWeb // ignore: cast_nullable_to_non_nullable
as List<ProductShopPriceDto>,metkas: null == metkas ? _self._metkas : metkas // ignore: cast_nullable_to_non_nullable
as List<ProductDetailsMetkaDto>,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as ProductBrandDto?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ProductCategoryDto?,attributes: null == attributes ? _self._attributes : attributes // ignore: cast_nullable_to_non_nullable
as List<ProductAttributeDto>,
  ));
}

/// Create a copy of ProductDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductBrandDtoCopyWith<$Res>? get brand {
    if (_self.brand == null) {
    return null;
  }

  return $ProductBrandDtoCopyWith<$Res>(_self.brand!, (value) {
    return _then(_self.copyWith(brand: value));
  });
}/// Create a copy of ProductDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCategoryDtoCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $ProductCategoryDtoCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// @nodoc
mixin _$ProductDetailsMetkaDto {

 int? get id; String? get name; String? get colorBackground; String? get colorText; String? get image; int? get order;@JsonKey(name: 'activeMain', fromJson: _nullableBoolFromJson) bool? get activeMain;
/// Create a copy of ProductDetailsMetkaDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDetailsMetkaDtoCopyWith<ProductDetailsMetkaDto> get copyWith => _$ProductDetailsMetkaDtoCopyWithImpl<ProductDetailsMetkaDto>(this as ProductDetailsMetkaDto, _$identity);

  /// Serializes this ProductDetailsMetkaDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductDetailsMetkaDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDetailsMetkaDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.colorBackground, _this.colorBackground) || other.colorBackground == _this.colorBackground)&&(identical(other.colorText, _this.colorText) || other.colorText == _this.colorText)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.activeMain, _this.activeMain) || other.activeMain == _this.activeMain));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductDetailsMetkaDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.colorBackground,_this.colorText,_this.image,_this.order,_this.activeMain);
}

@override
String toString() {
  final _this = this as ProductDetailsMetkaDto;
  return 'ProductDetailsMetkaDto(id: ${_this.id}, name: ${_this.name}, colorBackground: ${_this.colorBackground}, colorText: ${_this.colorText}, image: ${_this.image}, order: ${_this.order}, activeMain: ${_this.activeMain})';
}


}

/// @nodoc
abstract mixin class $ProductDetailsMetkaDtoCopyWith<$Res>  {
  factory $ProductDetailsMetkaDtoCopyWith(ProductDetailsMetkaDto value, $Res Function(ProductDetailsMetkaDto) _then) = _$ProductDetailsMetkaDtoCopyWithImpl;
@useResult
$Res call({
 int? id, String? name, String? colorBackground, String? colorText, String? image, int? order,@JsonKey(name: 'activeMain', fromJson: _nullableBoolFromJson) bool? activeMain
});




}
/// @nodoc
class _$ProductDetailsMetkaDtoCopyWithImpl<$Res>
    implements $ProductDetailsMetkaDtoCopyWith<$Res> {
  _$ProductDetailsMetkaDtoCopyWithImpl(this._self, this._then);

  final ProductDetailsMetkaDto _self;
  final $Res Function(ProductDetailsMetkaDto) _then;

/// Create a copy of ProductDetailsMetkaDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? colorBackground = freezed,Object? colorText = freezed,Object? image = freezed,Object? order = freezed,Object? activeMain = freezed,}) {
  return _then(ProductDetailsMetkaDto(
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


/// Adds pattern-matching-related methods to [ProductDetailsMetkaDto].
extension ProductDetailsMetkaDtoPatterns on ProductDetailsMetkaDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductDetailsMetkaDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductDetailsMetkaDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductDetailsMetkaDto value)  $default,){
final _that = this;
switch (_that) {
case _ProductDetailsMetkaDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductDetailsMetkaDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProductDetailsMetkaDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? name,  String? colorBackground,  String? colorText,  String? image,  int? order, @JsonKey(name: 'activeMain', fromJson: _nullableBoolFromJson)  bool? activeMain)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductDetailsMetkaDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? name,  String? colorBackground,  String? colorText,  String? image,  int? order, @JsonKey(name: 'activeMain', fromJson: _nullableBoolFromJson)  bool? activeMain)  $default,) {final _that = this;
switch (_that) {
case _ProductDetailsMetkaDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? name,  String? colorBackground,  String? colorText,  String? image,  int? order, @JsonKey(name: 'activeMain', fromJson: _nullableBoolFromJson)  bool? activeMain)?  $default,) {final _that = this;
switch (_that) {
case _ProductDetailsMetkaDto() when $default != null:
return $default(_that.id,_that.name,_that.colorBackground,_that.colorText,_that.image,_that.order,_that.activeMain);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductDetailsMetkaDto implements ProductDetailsMetkaDto {
  const _ProductDetailsMetkaDto({this.id, this.name, this.colorBackground, this.colorText, this.image, this.order, @JsonKey(name: 'activeMain', fromJson: _nullableBoolFromJson) this.activeMain});
  factory _ProductDetailsMetkaDto.fromJson(Map<String, dynamic> json) => _$ProductDetailsMetkaDtoFromJson(json);

@override final  int? id;
@override final  String? name;
@override final  String? colorBackground;
@override final  String? colorText;
@override final  String? image;
@override final  int? order;
@override@JsonKey(name: 'activeMain', fromJson: _nullableBoolFromJson) final  bool? activeMain;

/// Create a copy of ProductDetailsMetkaDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductDetailsMetkaDtoCopyWith<_ProductDetailsMetkaDto> get copyWith => __$ProductDetailsMetkaDtoCopyWithImpl<_ProductDetailsMetkaDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductDetailsMetkaDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDetailsMetkaDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.colorBackground, colorBackground) || other.colorBackground == colorBackground)&&(identical(other.colorText, colorText) || other.colorText == colorText)&&(identical(other.image, image) || other.image == image)&&(identical(other.order, order) || other.order == order)&&(identical(other.activeMain, activeMain) || other.activeMain == activeMain));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,colorBackground,colorText,image,order,activeMain);
}

@override
String toString() {
    return 'ProductDetailsMetkaDto(id: $id, name: $name, colorBackground: $colorBackground, colorText: $colorText, image: $image, order: $order, activeMain: $activeMain)';
}


}

/// @nodoc
abstract mixin class _$ProductDetailsMetkaDtoCopyWith<$Res> implements $ProductDetailsMetkaDtoCopyWith<$Res> {
  factory _$ProductDetailsMetkaDtoCopyWith(_ProductDetailsMetkaDto value, $Res Function(_ProductDetailsMetkaDto) _then) = __$ProductDetailsMetkaDtoCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? name, String? colorBackground, String? colorText, String? image, int? order,@JsonKey(name: 'activeMain', fromJson: _nullableBoolFromJson) bool? activeMain
});




}
/// @nodoc
class __$ProductDetailsMetkaDtoCopyWithImpl<$Res>
    implements _$ProductDetailsMetkaDtoCopyWith<$Res> {
  __$ProductDetailsMetkaDtoCopyWithImpl(this._self, this._then);

  final _ProductDetailsMetkaDto _self;
  final $Res Function(_ProductDetailsMetkaDto) _then;

/// Create a copy of ProductDetailsMetkaDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? colorBackground = freezed,Object? colorText = freezed,Object? image = freezed,Object? order = freezed,Object? activeMain = freezed,}) {
  return _then(_ProductDetailsMetkaDto(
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
mixin _$ProductShopPriceDto {

@JsonKey(fromJson: _numberFromJson) double? get price;@JsonKey(name: 'discounted_price', fromJson: _numberFromJson) double? get discountedPrice;@JsonKey(name: 'in_stock', fromJson: _boolFromJson) bool get inStock; int? get quantity;
/// Create a copy of ProductShopPriceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductShopPriceDtoCopyWith<ProductShopPriceDto> get copyWith => _$ProductShopPriceDtoCopyWithImpl<ProductShopPriceDto>(this as ProductShopPriceDto, _$identity);

  /// Serializes this ProductShopPriceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductShopPriceDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductShopPriceDto&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.discountedPrice, _this.discountedPrice) || other.discountedPrice == _this.discountedPrice)&&(identical(other.inStock, _this.inStock) || other.inStock == _this.inStock)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductShopPriceDto;
  return Object.hash(runtimeType,_this.price,_this.discountedPrice,_this.inStock,_this.quantity);
}

@override
String toString() {
  final _this = this as ProductShopPriceDto;
  return 'ProductShopPriceDto(price: ${_this.price}, discountedPrice: ${_this.discountedPrice}, inStock: ${_this.inStock}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $ProductShopPriceDtoCopyWith<$Res>  {
  factory $ProductShopPriceDtoCopyWith(ProductShopPriceDto value, $Res Function(ProductShopPriceDto) _then) = _$ProductShopPriceDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _numberFromJson) double? price,@JsonKey(name: 'discounted_price', fromJson: _numberFromJson) double? discountedPrice,@JsonKey(name: 'in_stock', fromJson: _boolFromJson) bool inStock, int? quantity
});




}
/// @nodoc
class _$ProductShopPriceDtoCopyWithImpl<$Res>
    implements $ProductShopPriceDtoCopyWith<$Res> {
  _$ProductShopPriceDtoCopyWithImpl(this._self, this._then);

  final ProductShopPriceDto _self;
  final $Res Function(ProductShopPriceDto) _then;

/// Create a copy of ProductShopPriceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? price = freezed,Object? discountedPrice = freezed,Object? inStock = null,Object? quantity = freezed,}) {
  return _then(ProductShopPriceDto(
price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,discountedPrice: freezed == discountedPrice ? _self.discountedPrice : discountedPrice // ignore: cast_nullable_to_non_nullable
as double?,inStock: null == inStock ? _self.inStock : inStock // ignore: cast_nullable_to_non_nullable
as bool,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductShopPriceDto].
extension ProductShopPriceDtoPatterns on ProductShopPriceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductShopPriceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductShopPriceDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductShopPriceDto value)  $default,){
final _that = this;
switch (_that) {
case _ProductShopPriceDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductShopPriceDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProductShopPriceDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numberFromJson)  double? price, @JsonKey(name: 'discounted_price', fromJson: _numberFromJson)  double? discountedPrice, @JsonKey(name: 'in_stock', fromJson: _boolFromJson)  bool inStock,  int? quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductShopPriceDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _numberFromJson)  double? price, @JsonKey(name: 'discounted_price', fromJson: _numberFromJson)  double? discountedPrice, @JsonKey(name: 'in_stock', fromJson: _boolFromJson)  bool inStock,  int? quantity)  $default,) {final _that = this;
switch (_that) {
case _ProductShopPriceDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _numberFromJson)  double? price, @JsonKey(name: 'discounted_price', fromJson: _numberFromJson)  double? discountedPrice, @JsonKey(name: 'in_stock', fromJson: _boolFromJson)  bool inStock,  int? quantity)?  $default,) {final _that = this;
switch (_that) {
case _ProductShopPriceDto() when $default != null:
return $default(_that.price,_that.discountedPrice,_that.inStock,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductShopPriceDto implements ProductShopPriceDto {
  const _ProductShopPriceDto({@JsonKey(fromJson: _numberFromJson) this.price, @JsonKey(name: 'discounted_price', fromJson: _numberFromJson) this.discountedPrice, @JsonKey(name: 'in_stock', fromJson: _boolFromJson) this.inStock = false, this.quantity});
  factory _ProductShopPriceDto.fromJson(Map<String, dynamic> json) => _$ProductShopPriceDtoFromJson(json);

@override@JsonKey(fromJson: _numberFromJson) final  double? price;
@override@JsonKey(name: 'discounted_price', fromJson: _numberFromJson) final  double? discountedPrice;
@override@JsonKey(name: 'in_stock', fromJson: _boolFromJson) final  bool inStock;
@override final  int? quantity;

/// Create a copy of ProductShopPriceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductShopPriceDtoCopyWith<_ProductShopPriceDto> get copyWith => __$ProductShopPriceDtoCopyWithImpl<_ProductShopPriceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductShopPriceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductShopPriceDto&&(identical(other.price, price) || other.price == price)&&(identical(other.discountedPrice, discountedPrice) || other.discountedPrice == discountedPrice)&&(identical(other.inStock, inStock) || other.inStock == inStock)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,price,discountedPrice,inStock,quantity);
}

@override
String toString() {
    return 'ProductShopPriceDto(price: $price, discountedPrice: $discountedPrice, inStock: $inStock, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$ProductShopPriceDtoCopyWith<$Res> implements $ProductShopPriceDtoCopyWith<$Res> {
  factory _$ProductShopPriceDtoCopyWith(_ProductShopPriceDto value, $Res Function(_ProductShopPriceDto) _then) = __$ProductShopPriceDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _numberFromJson) double? price,@JsonKey(name: 'discounted_price', fromJson: _numberFromJson) double? discountedPrice,@JsonKey(name: 'in_stock', fromJson: _boolFromJson) bool inStock, int? quantity
});




}
/// @nodoc
class __$ProductShopPriceDtoCopyWithImpl<$Res>
    implements _$ProductShopPriceDtoCopyWith<$Res> {
  __$ProductShopPriceDtoCopyWithImpl(this._self, this._then);

  final _ProductShopPriceDto _self;
  final $Res Function(_ProductShopPriceDto) _then;

/// Create a copy of ProductShopPriceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? price = freezed,Object? discountedPrice = freezed,Object? inStock = null,Object? quantity = freezed,}) {
  return _then(_ProductShopPriceDto(
price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double?,discountedPrice: freezed == discountedPrice ? _self.discountedPrice : discountedPrice // ignore: cast_nullable_to_non_nullable
as double?,inStock: null == inStock ? _self.inStock : inStock // ignore: cast_nullable_to_non_nullable
as bool,quantity: freezed == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ProductBrandDto {

 String? get name;
/// Create a copy of ProductBrandDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductBrandDtoCopyWith<ProductBrandDto> get copyWith => _$ProductBrandDtoCopyWithImpl<ProductBrandDto>(this as ProductBrandDto, _$identity);

  /// Serializes this ProductBrandDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductBrandDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductBrandDto&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductBrandDto;
  return Object.hash(runtimeType,_this.name);
}

@override
String toString() {
  final _this = this as ProductBrandDto;
  return 'ProductBrandDto(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $ProductBrandDtoCopyWith<$Res>  {
  factory $ProductBrandDtoCopyWith(ProductBrandDto value, $Res Function(ProductBrandDto) _then) = _$ProductBrandDtoCopyWithImpl;
@useResult
$Res call({
 String? name
});




}
/// @nodoc
class _$ProductBrandDtoCopyWithImpl<$Res>
    implements $ProductBrandDtoCopyWith<$Res> {
  _$ProductBrandDtoCopyWithImpl(this._self, this._then);

  final ProductBrandDto _self;
  final $Res Function(ProductBrandDto) _then;

/// Create a copy of ProductBrandDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,}) {
  return _then(ProductBrandDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductBrandDto].
extension ProductBrandDtoPatterns on ProductBrandDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductBrandDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductBrandDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductBrandDto value)  $default,){
final _that = this;
switch (_that) {
case _ProductBrandDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductBrandDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProductBrandDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductBrandDto() when $default != null:
return $default(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name)  $default,) {final _that = this;
switch (_that) {
case _ProductBrandDto():
return $default(_that.name);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name)?  $default,) {final _that = this;
switch (_that) {
case _ProductBrandDto() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductBrandDto implements ProductBrandDto {
  const _ProductBrandDto({this.name});
  factory _ProductBrandDto.fromJson(Map<String, dynamic> json) => _$ProductBrandDtoFromJson(json);

@override final  String? name;

/// Create a copy of ProductBrandDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductBrandDtoCopyWith<_ProductBrandDto> get copyWith => __$ProductBrandDtoCopyWithImpl<_ProductBrandDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductBrandDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductBrandDto&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'ProductBrandDto(name: $name)';
}


}

/// @nodoc
abstract mixin class _$ProductBrandDtoCopyWith<$Res> implements $ProductBrandDtoCopyWith<$Res> {
  factory _$ProductBrandDtoCopyWith(_ProductBrandDto value, $Res Function(_ProductBrandDto) _then) = __$ProductBrandDtoCopyWithImpl;
@override @useResult
$Res call({
 String? name
});




}
/// @nodoc
class __$ProductBrandDtoCopyWithImpl<$Res>
    implements _$ProductBrandDtoCopyWith<$Res> {
  __$ProductBrandDtoCopyWithImpl(this._self, this._then);

  final _ProductBrandDto _self;
  final $Res Function(_ProductBrandDto) _then;

/// Create a copy of ProductBrandDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,}) {
  return _then(_ProductBrandDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProductCategoryDto {

 String? get name;
/// Create a copy of ProductCategoryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductCategoryDtoCopyWith<ProductCategoryDto> get copyWith => _$ProductCategoryDtoCopyWithImpl<ProductCategoryDto>(this as ProductCategoryDto, _$identity);

  /// Serializes this ProductCategoryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductCategoryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductCategoryDto&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductCategoryDto;
  return Object.hash(runtimeType,_this.name);
}

@override
String toString() {
  final _this = this as ProductCategoryDto;
  return 'ProductCategoryDto(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $ProductCategoryDtoCopyWith<$Res>  {
  factory $ProductCategoryDtoCopyWith(ProductCategoryDto value, $Res Function(ProductCategoryDto) _then) = _$ProductCategoryDtoCopyWithImpl;
@useResult
$Res call({
 String? name
});




}
/// @nodoc
class _$ProductCategoryDtoCopyWithImpl<$Res>
    implements $ProductCategoryDtoCopyWith<$Res> {
  _$ProductCategoryDtoCopyWithImpl(this._self, this._then);

  final ProductCategoryDto _self;
  final $Res Function(ProductCategoryDto) _then;

/// Create a copy of ProductCategoryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,}) {
  return _then(ProductCategoryDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductCategoryDto].
extension ProductCategoryDtoPatterns on ProductCategoryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductCategoryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductCategoryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductCategoryDto value)  $default,){
final _that = this;
switch (_that) {
case _ProductCategoryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductCategoryDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProductCategoryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductCategoryDto() when $default != null:
return $default(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name)  $default,) {final _that = this;
switch (_that) {
case _ProductCategoryDto():
return $default(_that.name);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name)?  $default,) {final _that = this;
switch (_that) {
case _ProductCategoryDto() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductCategoryDto implements ProductCategoryDto {
  const _ProductCategoryDto({this.name});
  factory _ProductCategoryDto.fromJson(Map<String, dynamic> json) => _$ProductCategoryDtoFromJson(json);

@override final  String? name;

/// Create a copy of ProductCategoryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductCategoryDtoCopyWith<_ProductCategoryDto> get copyWith => __$ProductCategoryDtoCopyWithImpl<_ProductCategoryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductCategoryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductCategoryDto&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'ProductCategoryDto(name: $name)';
}


}

/// @nodoc
abstract mixin class _$ProductCategoryDtoCopyWith<$Res> implements $ProductCategoryDtoCopyWith<$Res> {
  factory _$ProductCategoryDtoCopyWith(_ProductCategoryDto value, $Res Function(_ProductCategoryDto) _then) = __$ProductCategoryDtoCopyWithImpl;
@override @useResult
$Res call({
 String? name
});




}
/// @nodoc
class __$ProductCategoryDtoCopyWithImpl<$Res>
    implements _$ProductCategoryDtoCopyWith<$Res> {
  __$ProductCategoryDtoCopyWithImpl(this._self, this._then);

  final _ProductCategoryDto _self;
  final $Res Function(_ProductCategoryDto) _then;

/// Create a copy of ProductCategoryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,}) {
  return _then(_ProductCategoryDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProductAttributeDto {

 String? get name; String? get slug; List<ProductAttributeVariantDto> get variants;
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
 String? name, String? slug, List<ProductAttributeVariantDto> variants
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
as List<ProductAttributeVariantDto>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? slug,  List<ProductAttributeVariantDto> variants)?  $default,{required TResult orElse(),}) {final _that = this;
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? slug,  List<ProductAttributeVariantDto> variants)  $default,) {final _that = this;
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? slug,  List<ProductAttributeVariantDto> variants)?  $default,) {final _that = this;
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
  const _ProductAttributeDto({this.name, this.slug,  List<ProductAttributeVariantDto> variants = const []}): _variants = variants;
  factory _ProductAttributeDto.fromJson(Map<String, dynamic> json) => _$ProductAttributeDtoFromJson(json);

@override final  String? name;
@override final  String? slug;
 final  List<ProductAttributeVariantDto> _variants;
@override@JsonKey() List<ProductAttributeVariantDto> get variants {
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
 String? name, String? slug, List<ProductAttributeVariantDto> variants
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
as List<ProductAttributeVariantDto>,
  ));
}


}


/// @nodoc
mixin _$ProductAttributeVariantDto {

 String? get name; ProductAttributeVariantPivotDto? get pivot;
/// Create a copy of ProductAttributeVariantDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductAttributeVariantDtoCopyWith<ProductAttributeVariantDto> get copyWith => _$ProductAttributeVariantDtoCopyWithImpl<ProductAttributeVariantDto>(this as ProductAttributeVariantDto, _$identity);

  /// Serializes this ProductAttributeVariantDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductAttributeVariantDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductAttributeVariantDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.pivot, _this.pivot) || other.pivot == _this.pivot));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductAttributeVariantDto;
  return Object.hash(runtimeType,_this.name,_this.pivot);
}

@override
String toString() {
  final _this = this as ProductAttributeVariantDto;
  return 'ProductAttributeVariantDto(name: ${_this.name}, pivot: ${_this.pivot})';
}


}

/// @nodoc
abstract mixin class $ProductAttributeVariantDtoCopyWith<$Res>  {
  factory $ProductAttributeVariantDtoCopyWith(ProductAttributeVariantDto value, $Res Function(ProductAttributeVariantDto) _then) = _$ProductAttributeVariantDtoCopyWithImpl;
@useResult
$Res call({
 String? name, ProductAttributeVariantPivotDto? pivot
});


$ProductAttributeVariantPivotDtoCopyWith<$Res>? get pivot;

}
/// @nodoc
class _$ProductAttributeVariantDtoCopyWithImpl<$Res>
    implements $ProductAttributeVariantDtoCopyWith<$Res> {
  _$ProductAttributeVariantDtoCopyWithImpl(this._self, this._then);

  final ProductAttributeVariantDto _self;
  final $Res Function(ProductAttributeVariantDto) _then;

/// Create a copy of ProductAttributeVariantDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? pivot = freezed,}) {
  return _then(ProductAttributeVariantDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,pivot: freezed == pivot ? _self.pivot : pivot // ignore: cast_nullable_to_non_nullable
as ProductAttributeVariantPivotDto?,
  ));
}
/// Create a copy of ProductAttributeVariantDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductAttributeVariantPivotDtoCopyWith<$Res>? get pivot {
    if (_self.pivot == null) {
    return null;
  }

  return $ProductAttributeVariantPivotDtoCopyWith<$Res>(_self.pivot!, (value) {
    return _then(_self.copyWith(pivot: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductAttributeVariantDto].
extension ProductAttributeVariantDtoPatterns on ProductAttributeVariantDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductAttributeVariantDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductAttributeVariantDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductAttributeVariantDto value)  $default,){
final _that = this;
switch (_that) {
case _ProductAttributeVariantDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductAttributeVariantDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProductAttributeVariantDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  ProductAttributeVariantPivotDto? pivot)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductAttributeVariantDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  ProductAttributeVariantPivotDto? pivot)  $default,) {final _that = this;
switch (_that) {
case _ProductAttributeVariantDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  ProductAttributeVariantPivotDto? pivot)?  $default,) {final _that = this;
switch (_that) {
case _ProductAttributeVariantDto() when $default != null:
return $default(_that.name,_that.pivot);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductAttributeVariantDto implements ProductAttributeVariantDto {
  const _ProductAttributeVariantDto({this.name, this.pivot});
  factory _ProductAttributeVariantDto.fromJson(Map<String, dynamic> json) => _$ProductAttributeVariantDtoFromJson(json);

@override final  String? name;
@override final  ProductAttributeVariantPivotDto? pivot;

/// Create a copy of ProductAttributeVariantDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductAttributeVariantDtoCopyWith<_ProductAttributeVariantDto> get copyWith => __$ProductAttributeVariantDtoCopyWithImpl<_ProductAttributeVariantDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductAttributeVariantDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductAttributeVariantDto&&(identical(other.name, name) || other.name == name)&&(identical(other.pivot, pivot) || other.pivot == pivot));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,pivot);
}

@override
String toString() {
    return 'ProductAttributeVariantDto(name: $name, pivot: $pivot)';
}


}

/// @nodoc
abstract mixin class _$ProductAttributeVariantDtoCopyWith<$Res> implements $ProductAttributeVariantDtoCopyWith<$Res> {
  factory _$ProductAttributeVariantDtoCopyWith(_ProductAttributeVariantDto value, $Res Function(_ProductAttributeVariantDto) _then) = __$ProductAttributeVariantDtoCopyWithImpl;
@override @useResult
$Res call({
 String? name, ProductAttributeVariantPivotDto? pivot
});


@override $ProductAttributeVariantPivotDtoCopyWith<$Res>? get pivot;

}
/// @nodoc
class __$ProductAttributeVariantDtoCopyWithImpl<$Res>
    implements _$ProductAttributeVariantDtoCopyWith<$Res> {
  __$ProductAttributeVariantDtoCopyWithImpl(this._self, this._then);

  final _ProductAttributeVariantDto _self;
  final $Res Function(_ProductAttributeVariantDto) _then;

/// Create a copy of ProductAttributeVariantDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? pivot = freezed,}) {
  return _then(_ProductAttributeVariantDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,pivot: freezed == pivot ? _self.pivot : pivot // ignore: cast_nullable_to_non_nullable
as ProductAttributeVariantPivotDto?,
  ));
}

/// Create a copy of ProductAttributeVariantDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductAttributeVariantPivotDtoCopyWith<$Res>? get pivot {
    if (_self.pivot == null) {
    return null;
  }

  return $ProductAttributeVariantPivotDtoCopyWith<$Res>(_self.pivot!, (value) {
    return _then(_self.copyWith(pivot: value));
  });
}
}


/// @nodoc
mixin _$ProductAttributeVariantPivotDto {

@JsonKey(name: 'product_id') int? get productId;
/// Create a copy of ProductAttributeVariantPivotDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductAttributeVariantPivotDtoCopyWith<ProductAttributeVariantPivotDto> get copyWith => _$ProductAttributeVariantPivotDtoCopyWithImpl<ProductAttributeVariantPivotDto>(this as ProductAttributeVariantPivotDto, _$identity);

  /// Serializes this ProductAttributeVariantPivotDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductAttributeVariantPivotDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductAttributeVariantPivotDto&&(identical(other.productId, _this.productId) || other.productId == _this.productId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductAttributeVariantPivotDto;
  return Object.hash(runtimeType,_this.productId);
}

@override
String toString() {
  final _this = this as ProductAttributeVariantPivotDto;
  return 'ProductAttributeVariantPivotDto(productId: ${_this.productId})';
}


}

/// @nodoc
abstract mixin class $ProductAttributeVariantPivotDtoCopyWith<$Res>  {
  factory $ProductAttributeVariantPivotDtoCopyWith(ProductAttributeVariantPivotDto value, $Res Function(ProductAttributeVariantPivotDto) _then) = _$ProductAttributeVariantPivotDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'product_id') int? productId
});




}
/// @nodoc
class _$ProductAttributeVariantPivotDtoCopyWithImpl<$Res>
    implements $ProductAttributeVariantPivotDtoCopyWith<$Res> {
  _$ProductAttributeVariantPivotDtoCopyWithImpl(this._self, this._then);

  final ProductAttributeVariantPivotDto _self;
  final $Res Function(ProductAttributeVariantPivotDto) _then;

/// Create a copy of ProductAttributeVariantPivotDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = freezed,}) {
  return _then(ProductAttributeVariantPivotDto(
productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductAttributeVariantPivotDto].
extension ProductAttributeVariantPivotDtoPatterns on ProductAttributeVariantPivotDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductAttributeVariantPivotDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductAttributeVariantPivotDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductAttributeVariantPivotDto value)  $default,){
final _that = this;
switch (_that) {
case _ProductAttributeVariantPivotDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductAttributeVariantPivotDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProductAttributeVariantPivotDto() when $default != null:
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
case _ProductAttributeVariantPivotDto() when $default != null:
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
case _ProductAttributeVariantPivotDto():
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
case _ProductAttributeVariantPivotDto() when $default != null:
return $default(_that.productId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductAttributeVariantPivotDto implements ProductAttributeVariantPivotDto {
  const _ProductAttributeVariantPivotDto({@JsonKey(name: 'product_id') this.productId});
  factory _ProductAttributeVariantPivotDto.fromJson(Map<String, dynamic> json) => _$ProductAttributeVariantPivotDtoFromJson(json);

@override@JsonKey(name: 'product_id') final  int? productId;

/// Create a copy of ProductAttributeVariantPivotDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductAttributeVariantPivotDtoCopyWith<_ProductAttributeVariantPivotDto> get copyWith => __$ProductAttributeVariantPivotDtoCopyWithImpl<_ProductAttributeVariantPivotDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductAttributeVariantPivotDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductAttributeVariantPivotDto&&(identical(other.productId, productId) || other.productId == productId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productId);
}

@override
String toString() {
    return 'ProductAttributeVariantPivotDto(productId: $productId)';
}


}

/// @nodoc
abstract mixin class _$ProductAttributeVariantPivotDtoCopyWith<$Res> implements $ProductAttributeVariantPivotDtoCopyWith<$Res> {
  factory _$ProductAttributeVariantPivotDtoCopyWith(_ProductAttributeVariantPivotDto value, $Res Function(_ProductAttributeVariantPivotDto) _then) = __$ProductAttributeVariantPivotDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'product_id') int? productId
});




}
/// @nodoc
class __$ProductAttributeVariantPivotDtoCopyWithImpl<$Res>
    implements _$ProductAttributeVariantPivotDtoCopyWith<$Res> {
  __$ProductAttributeVariantPivotDtoCopyWithImpl(this._self, this._then);

  final _ProductAttributeVariantPivotDto _self;
  final $Res Function(_ProductAttributeVariantPivotDto) _then;

/// Create a copy of ProductAttributeVariantPivotDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = freezed,}) {
  return _then(_ProductAttributeVariantPivotDto(
productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
