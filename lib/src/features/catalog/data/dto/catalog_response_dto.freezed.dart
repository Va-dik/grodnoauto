// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CatalogResponseDto {

 bool? get success; CatalogDataDto? get data;
/// Create a copy of CatalogResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogResponseDtoCopyWith<CatalogResponseDto> get copyWith => _$CatalogResponseDtoCopyWithImpl<CatalogResponseDto>(this as CatalogResponseDto, _$identity);

  /// Serializes this CatalogResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogResponseDto&&(identical(other.success, _this.success) || other.success == _this.success)&&(identical(other.data, _this.data) || other.data == _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogResponseDto;
  return Object.hash(runtimeType,_this.success,_this.data);
}

@override
String toString() {
  final _this = this as CatalogResponseDto;
  return 'CatalogResponseDto(success: ${_this.success}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $CatalogResponseDtoCopyWith<$Res>  {
  factory $CatalogResponseDtoCopyWith(CatalogResponseDto value, $Res Function(CatalogResponseDto) _then) = _$CatalogResponseDtoCopyWithImpl;
@useResult
$Res call({
 bool? success, CatalogDataDto? data
});


$CatalogDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class _$CatalogResponseDtoCopyWithImpl<$Res>
    implements $CatalogResponseDtoCopyWith<$Res> {
  _$CatalogResponseDtoCopyWithImpl(this._self, this._then);

  final CatalogResponseDto _self;
  final $Res Function(CatalogResponseDto) _then;

/// Create a copy of CatalogResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? success = freezed,Object? data = freezed,}) {
  return _then(CatalogResponseDto(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as CatalogDataDto?,
  ));
}
/// Create a copy of CatalogResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $CatalogDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [CatalogResponseDto].
extension CatalogResponseDtoPatterns on CatalogResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _CatalogResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool? success,  CatalogDataDto? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogResponseDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool? success,  CatalogDataDto? data)  $default,) {final _that = this;
switch (_that) {
case _CatalogResponseDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool? success,  CatalogDataDto? data)?  $default,) {final _that = this;
switch (_that) {
case _CatalogResponseDto() when $default != null:
return $default(_that.success,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogResponseDto implements CatalogResponseDto {
  const _CatalogResponseDto({this.success, this.data});
  factory _CatalogResponseDto.fromJson(Map<String, dynamic> json) => _$CatalogResponseDtoFromJson(json);

@override final  bool? success;
@override final  CatalogDataDto? data;

/// Create a copy of CatalogResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogResponseDtoCopyWith<_CatalogResponseDto> get copyWith => __$CatalogResponseDtoCopyWithImpl<_CatalogResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogResponseDto&&(identical(other.success, success) || other.success == success)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,success,data);
}

@override
String toString() {
    return 'CatalogResponseDto(success: $success, data: $data)';
}


}

/// @nodoc
abstract mixin class _$CatalogResponseDtoCopyWith<$Res> implements $CatalogResponseDtoCopyWith<$Res> {
  factory _$CatalogResponseDtoCopyWith(_CatalogResponseDto value, $Res Function(_CatalogResponseDto) _then) = __$CatalogResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 bool? success, CatalogDataDto? data
});


@override $CatalogDataDtoCopyWith<$Res>? get data;

}
/// @nodoc
class __$CatalogResponseDtoCopyWithImpl<$Res>
    implements _$CatalogResponseDtoCopyWith<$Res> {
  __$CatalogResponseDtoCopyWithImpl(this._self, this._then);

  final _CatalogResponseDto _self;
  final $Res Function(_CatalogResponseDto) _then;

/// Create a copy of CatalogResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? success = freezed,Object? data = freezed,}) {
  return _then(_CatalogResponseDto(
success: freezed == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as CatalogDataDto?,
  ));
}

/// Create a copy of CatalogResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogDataDtoCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $CatalogDataDtoCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$CatalogDataDto {

@JsonKey(fromJson: _productsFromJson) List<ProductDto> get products; CatalogPaginationDto? get pagination; CatalogFiltersDto? get filters;
/// Create a copy of CatalogDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogDataDtoCopyWith<CatalogDataDto> get copyWith => _$CatalogDataDtoCopyWithImpl<CatalogDataDto>(this as CatalogDataDto, _$identity);

  /// Serializes this CatalogDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogDataDto&&const DeepCollectionEquality().equals(other.products, _this.products)&&(identical(other.pagination, _this.pagination) || other.pagination == _this.pagination)&&(identical(other.filters, _this.filters) || other.filters == _this.filters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogDataDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.products),_this.pagination,_this.filters);
}

@override
String toString() {
  final _this = this as CatalogDataDto;
  return 'CatalogDataDto(products: ${_this.products}, pagination: ${_this.pagination}, filters: ${_this.filters})';
}


}

/// @nodoc
abstract mixin class $CatalogDataDtoCopyWith<$Res>  {
  factory $CatalogDataDtoCopyWith(CatalogDataDto value, $Res Function(CatalogDataDto) _then) = _$CatalogDataDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _productsFromJson) List<ProductDto> products, CatalogPaginationDto? pagination, CatalogFiltersDto? filters
});


$CatalogPaginationDtoCopyWith<$Res>? get pagination;$CatalogFiltersDtoCopyWith<$Res>? get filters;

}
/// @nodoc
class _$CatalogDataDtoCopyWithImpl<$Res>
    implements $CatalogDataDtoCopyWith<$Res> {
  _$CatalogDataDtoCopyWithImpl(this._self, this._then);

  final CatalogDataDto _self;
  final $Res Function(CatalogDataDto) _then;

/// Create a copy of CatalogDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? products = null,Object? pagination = freezed,Object? filters = freezed,}) {
  return _then(CatalogDataDto(
products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<ProductDto>,pagination: freezed == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as CatalogPaginationDto?,filters: freezed == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as CatalogFiltersDto?,
  ));
}
/// Create a copy of CatalogDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogPaginationDtoCopyWith<$Res>? get pagination {
    if (_self.pagination == null) {
    return null;
  }

  return $CatalogPaginationDtoCopyWith<$Res>(_self.pagination!, (value) {
    return _then(_self.copyWith(pagination: value));
  });
}/// Create a copy of CatalogDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogFiltersDtoCopyWith<$Res>? get filters {
    if (_self.filters == null) {
    return null;
  }

  return $CatalogFiltersDtoCopyWith<$Res>(_self.filters!, (value) {
    return _then(_self.copyWith(filters: value));
  });
}
}


/// Adds pattern-matching-related methods to [CatalogDataDto].
extension CatalogDataDtoPatterns on CatalogDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogDataDto value)  $default,){
final _that = this;
switch (_that) {
case _CatalogDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _productsFromJson)  List<ProductDto> products,  CatalogPaginationDto? pagination,  CatalogFiltersDto? filters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogDataDto() when $default != null:
return $default(_that.products,_that.pagination,_that.filters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _productsFromJson)  List<ProductDto> products,  CatalogPaginationDto? pagination,  CatalogFiltersDto? filters)  $default,) {final _that = this;
switch (_that) {
case _CatalogDataDto():
return $default(_that.products,_that.pagination,_that.filters);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _productsFromJson)  List<ProductDto> products,  CatalogPaginationDto? pagination,  CatalogFiltersDto? filters)?  $default,) {final _that = this;
switch (_that) {
case _CatalogDataDto() when $default != null:
return $default(_that.products,_that.pagination,_that.filters);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogDataDto implements CatalogDataDto {
  const _CatalogDataDto({@JsonKey(fromJson: _productsFromJson)  List<ProductDto> products = const [], this.pagination, this.filters}): _products = products;
  factory _CatalogDataDto.fromJson(Map<String, dynamic> json) => _$CatalogDataDtoFromJson(json);

 final  List<ProductDto> _products;
@override@JsonKey(fromJson: _productsFromJson) List<ProductDto> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

@override final  CatalogPaginationDto? pagination;
@override final  CatalogFiltersDto? filters;

/// Create a copy of CatalogDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogDataDtoCopyWith<_CatalogDataDto> get copyWith => __$CatalogDataDtoCopyWithImpl<_CatalogDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogDataDto&&const DeepCollectionEquality().equals(other.products, _products)&&(identical(other.pagination, pagination) || other.pagination == pagination)&&(identical(other.filters, filters) || other.filters == filters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_products),pagination,filters);
}

@override
String toString() {
    return 'CatalogDataDto(products: $products, pagination: $pagination, filters: $filters)';
}


}

/// @nodoc
abstract mixin class _$CatalogDataDtoCopyWith<$Res> implements $CatalogDataDtoCopyWith<$Res> {
  factory _$CatalogDataDtoCopyWith(_CatalogDataDto value, $Res Function(_CatalogDataDto) _then) = __$CatalogDataDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _productsFromJson) List<ProductDto> products, CatalogPaginationDto? pagination, CatalogFiltersDto? filters
});


@override $CatalogPaginationDtoCopyWith<$Res>? get pagination;@override $CatalogFiltersDtoCopyWith<$Res>? get filters;

}
/// @nodoc
class __$CatalogDataDtoCopyWithImpl<$Res>
    implements _$CatalogDataDtoCopyWith<$Res> {
  __$CatalogDataDtoCopyWithImpl(this._self, this._then);

  final _CatalogDataDto _self;
  final $Res Function(_CatalogDataDto) _then;

/// Create a copy of CatalogDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? products = null,Object? pagination = freezed,Object? filters = freezed,}) {
  return _then(_CatalogDataDto(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductDto>,pagination: freezed == pagination ? _self.pagination : pagination // ignore: cast_nullable_to_non_nullable
as CatalogPaginationDto?,filters: freezed == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as CatalogFiltersDto?,
  ));
}

/// Create a copy of CatalogDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogPaginationDtoCopyWith<$Res>? get pagination {
    if (_self.pagination == null) {
    return null;
  }

  return $CatalogPaginationDtoCopyWith<$Res>(_self.pagination!, (value) {
    return _then(_self.copyWith(pagination: value));
  });
}/// Create a copy of CatalogDataDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogFiltersDtoCopyWith<$Res>? get filters {
    if (_self.filters == null) {
    return null;
  }

  return $CatalogFiltersDtoCopyWith<$Res>(_self.filters!, (value) {
    return _then(_self.copyWith(filters: value));
  });
}
}


/// @nodoc
mixin _$CatalogFiltersDto {

 List<CatalogFilterOptionDto> get brands; List<CatalogFilterOptionDto> get metkas; List<CatalogFilterOptionDto> get shops;@JsonKey(fromJson: _attributesFromJson) List<CatalogAttributeFilterDto> get filterAttributeVariant;
/// Create a copy of CatalogFiltersDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogFiltersDtoCopyWith<CatalogFiltersDto> get copyWith => _$CatalogFiltersDtoCopyWithImpl<CatalogFiltersDto>(this as CatalogFiltersDto, _$identity);

  /// Serializes this CatalogFiltersDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogFiltersDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogFiltersDto&&const DeepCollectionEquality().equals(other.brands, _this.brands)&&const DeepCollectionEquality().equals(other.metkas, _this.metkas)&&const DeepCollectionEquality().equals(other.shops, _this.shops)&&const DeepCollectionEquality().equals(other.filterAttributeVariant, _this.filterAttributeVariant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogFiltersDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.brands),const DeepCollectionEquality().hash(_this.metkas),const DeepCollectionEquality().hash(_this.shops),const DeepCollectionEquality().hash(_this.filterAttributeVariant));
}

@override
String toString() {
  final _this = this as CatalogFiltersDto;
  return 'CatalogFiltersDto(brands: ${_this.brands}, metkas: ${_this.metkas}, shops: ${_this.shops}, filterAttributeVariant: ${_this.filterAttributeVariant})';
}


}

/// @nodoc
abstract mixin class $CatalogFiltersDtoCopyWith<$Res>  {
  factory $CatalogFiltersDtoCopyWith(CatalogFiltersDto value, $Res Function(CatalogFiltersDto) _then) = _$CatalogFiltersDtoCopyWithImpl;
@useResult
$Res call({
 List<CatalogFilterOptionDto> brands, List<CatalogFilterOptionDto> metkas, List<CatalogFilterOptionDto> shops,@JsonKey(fromJson: _attributesFromJson) List<CatalogAttributeFilterDto> filterAttributeVariant
});




}
/// @nodoc
class _$CatalogFiltersDtoCopyWithImpl<$Res>
    implements $CatalogFiltersDtoCopyWith<$Res> {
  _$CatalogFiltersDtoCopyWithImpl(this._self, this._then);

  final CatalogFiltersDto _self;
  final $Res Function(CatalogFiltersDto) _then;

/// Create a copy of CatalogFiltersDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? brands = null,Object? metkas = null,Object? shops = null,Object? filterAttributeVariant = null,}) {
  return _then(CatalogFiltersDto(
brands: null == brands ? _self.brands : brands // ignore: cast_nullable_to_non_nullable
as List<CatalogFilterOptionDto>,metkas: null == metkas ? _self.metkas : metkas // ignore: cast_nullable_to_non_nullable
as List<CatalogFilterOptionDto>,shops: null == shops ? _self.shops : shops // ignore: cast_nullable_to_non_nullable
as List<CatalogFilterOptionDto>,filterAttributeVariant: null == filterAttributeVariant ? _self.filterAttributeVariant : filterAttributeVariant // ignore: cast_nullable_to_non_nullable
as List<CatalogAttributeFilterDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogFiltersDto].
extension CatalogFiltersDtoPatterns on CatalogFiltersDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogFiltersDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogFiltersDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogFiltersDto value)  $default,){
final _that = this;
switch (_that) {
case _CatalogFiltersDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogFiltersDto value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogFiltersDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CatalogFilterOptionDto> brands,  List<CatalogFilterOptionDto> metkas,  List<CatalogFilterOptionDto> shops, @JsonKey(fromJson: _attributesFromJson)  List<CatalogAttributeFilterDto> filterAttributeVariant)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogFiltersDto() when $default != null:
return $default(_that.brands,_that.metkas,_that.shops,_that.filterAttributeVariant);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CatalogFilterOptionDto> brands,  List<CatalogFilterOptionDto> metkas,  List<CatalogFilterOptionDto> shops, @JsonKey(fromJson: _attributesFromJson)  List<CatalogAttributeFilterDto> filterAttributeVariant)  $default,) {final _that = this;
switch (_that) {
case _CatalogFiltersDto():
return $default(_that.brands,_that.metkas,_that.shops,_that.filterAttributeVariant);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CatalogFilterOptionDto> brands,  List<CatalogFilterOptionDto> metkas,  List<CatalogFilterOptionDto> shops, @JsonKey(fromJson: _attributesFromJson)  List<CatalogAttributeFilterDto> filterAttributeVariant)?  $default,) {final _that = this;
switch (_that) {
case _CatalogFiltersDto() when $default != null:
return $default(_that.brands,_that.metkas,_that.shops,_that.filterAttributeVariant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogFiltersDto implements CatalogFiltersDto {
  const _CatalogFiltersDto({ List<CatalogFilterOptionDto> brands = const [],  List<CatalogFilterOptionDto> metkas = const [],  List<CatalogFilterOptionDto> shops = const [], @JsonKey(fromJson: _attributesFromJson)  List<CatalogAttributeFilterDto> filterAttributeVariant = const []}): _brands = brands,_metkas = metkas,_shops = shops,_filterAttributeVariant = filterAttributeVariant;
  factory _CatalogFiltersDto.fromJson(Map<String, dynamic> json) => _$CatalogFiltersDtoFromJson(json);

 final  List<CatalogFilterOptionDto> _brands;
@override@JsonKey() List<CatalogFilterOptionDto> get brands {
  if (_brands is EqualUnmodifiableListView) return _brands;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_brands);
}

 final  List<CatalogFilterOptionDto> _metkas;
@override@JsonKey() List<CatalogFilterOptionDto> get metkas {
  if (_metkas is EqualUnmodifiableListView) return _metkas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_metkas);
}

 final  List<CatalogFilterOptionDto> _shops;
@override@JsonKey() List<CatalogFilterOptionDto> get shops {
  if (_shops is EqualUnmodifiableListView) return _shops;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shops);
}

 final  List<CatalogAttributeFilterDto> _filterAttributeVariant;
@override@JsonKey(fromJson: _attributesFromJson) List<CatalogAttributeFilterDto> get filterAttributeVariant {
  if (_filterAttributeVariant is EqualUnmodifiableListView) return _filterAttributeVariant;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filterAttributeVariant);
}


/// Create a copy of CatalogFiltersDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogFiltersDtoCopyWith<_CatalogFiltersDto> get copyWith => __$CatalogFiltersDtoCopyWithImpl<_CatalogFiltersDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogFiltersDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogFiltersDto&&const DeepCollectionEquality().equals(other.brands, _brands)&&const DeepCollectionEquality().equals(other.metkas, _metkas)&&const DeepCollectionEquality().equals(other.shops, _shops)&&const DeepCollectionEquality().equals(other.filterAttributeVariant, _filterAttributeVariant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_brands),const DeepCollectionEquality().hash(_metkas),const DeepCollectionEquality().hash(_shops),const DeepCollectionEquality().hash(_filterAttributeVariant));
}

@override
String toString() {
    return 'CatalogFiltersDto(brands: $brands, metkas: $metkas, shops: $shops, filterAttributeVariant: $filterAttributeVariant)';
}


}

/// @nodoc
abstract mixin class _$CatalogFiltersDtoCopyWith<$Res> implements $CatalogFiltersDtoCopyWith<$Res> {
  factory _$CatalogFiltersDtoCopyWith(_CatalogFiltersDto value, $Res Function(_CatalogFiltersDto) _then) = __$CatalogFiltersDtoCopyWithImpl;
@override @useResult
$Res call({
 List<CatalogFilterOptionDto> brands, List<CatalogFilterOptionDto> metkas, List<CatalogFilterOptionDto> shops,@JsonKey(fromJson: _attributesFromJson) List<CatalogAttributeFilterDto> filterAttributeVariant
});




}
/// @nodoc
class __$CatalogFiltersDtoCopyWithImpl<$Res>
    implements _$CatalogFiltersDtoCopyWith<$Res> {
  __$CatalogFiltersDtoCopyWithImpl(this._self, this._then);

  final _CatalogFiltersDto _self;
  final $Res Function(_CatalogFiltersDto) _then;

/// Create a copy of CatalogFiltersDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? brands = null,Object? metkas = null,Object? shops = null,Object? filterAttributeVariant = null,}) {
  return _then(_CatalogFiltersDto(
brands: null == brands ? _self._brands : brands // ignore: cast_nullable_to_non_nullable
as List<CatalogFilterOptionDto>,metkas: null == metkas ? _self._metkas : metkas // ignore: cast_nullable_to_non_nullable
as List<CatalogFilterOptionDto>,shops: null == shops ? _self._shops : shops // ignore: cast_nullable_to_non_nullable
as List<CatalogFilterOptionDto>,filterAttributeVariant: null == filterAttributeVariant ? _self._filterAttributeVariant : filterAttributeVariant // ignore: cast_nullable_to_non_nullable
as List<CatalogAttributeFilterDto>,
  ));
}


}


/// @nodoc
mixin _$CatalogFilterOptionDto {

 int? get id; String? get name; String? get slug; String? get image;@JsonKey(name: 'colorBackground') String? get colorBackground;@JsonKey(name: 'colorText') String? get colorText; String? get city;
/// Create a copy of CatalogFilterOptionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogFilterOptionDtoCopyWith<CatalogFilterOptionDto> get copyWith => _$CatalogFilterOptionDtoCopyWithImpl<CatalogFilterOptionDto>(this as CatalogFilterOptionDto, _$identity);

  /// Serializes this CatalogFilterOptionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogFilterOptionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogFilterOptionDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.colorBackground, _this.colorBackground) || other.colorBackground == _this.colorBackground)&&(identical(other.colorText, _this.colorText) || other.colorText == _this.colorText)&&(identical(other.city, _this.city) || other.city == _this.city));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogFilterOptionDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.slug,_this.image,_this.colorBackground,_this.colorText,_this.city);
}

@override
String toString() {
  final _this = this as CatalogFilterOptionDto;
  return 'CatalogFilterOptionDto(id: ${_this.id}, name: ${_this.name}, slug: ${_this.slug}, image: ${_this.image}, colorBackground: ${_this.colorBackground}, colorText: ${_this.colorText}, city: ${_this.city})';
}


}

/// @nodoc
abstract mixin class $CatalogFilterOptionDtoCopyWith<$Res>  {
  factory $CatalogFilterOptionDtoCopyWith(CatalogFilterOptionDto value, $Res Function(CatalogFilterOptionDto) _then) = _$CatalogFilterOptionDtoCopyWithImpl;
@useResult
$Res call({
 int? id, String? name, String? slug, String? image,@JsonKey(name: 'colorBackground') String? colorBackground,@JsonKey(name: 'colorText') String? colorText, String? city
});




}
/// @nodoc
class _$CatalogFilterOptionDtoCopyWithImpl<$Res>
    implements $CatalogFilterOptionDtoCopyWith<$Res> {
  _$CatalogFilterOptionDtoCopyWithImpl(this._self, this._then);

  final CatalogFilterOptionDto _self;
  final $Res Function(CatalogFilterOptionDto) _then;

/// Create a copy of CatalogFilterOptionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,Object? image = freezed,Object? colorBackground = freezed,Object? colorText = freezed,Object? city = freezed,}) {
  return _then(CatalogFilterOptionDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,colorBackground: freezed == colorBackground ? _self.colorBackground : colorBackground // ignore: cast_nullable_to_non_nullable
as String?,colorText: freezed == colorText ? _self.colorText : colorText // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogFilterOptionDto].
extension CatalogFilterOptionDtoPatterns on CatalogFilterOptionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogFilterOptionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogFilterOptionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogFilterOptionDto value)  $default,){
final _that = this;
switch (_that) {
case _CatalogFilterOptionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogFilterOptionDto value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogFilterOptionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? name,  String? slug,  String? image, @JsonKey(name: 'colorBackground')  String? colorBackground, @JsonKey(name: 'colorText')  String? colorText,  String? city)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogFilterOptionDto() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.image,_that.colorBackground,_that.colorText,_that.city);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? name,  String? slug,  String? image, @JsonKey(name: 'colorBackground')  String? colorBackground, @JsonKey(name: 'colorText')  String? colorText,  String? city)  $default,) {final _that = this;
switch (_that) {
case _CatalogFilterOptionDto():
return $default(_that.id,_that.name,_that.slug,_that.image,_that.colorBackground,_that.colorText,_that.city);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? name,  String? slug,  String? image, @JsonKey(name: 'colorBackground')  String? colorBackground, @JsonKey(name: 'colorText')  String? colorText,  String? city)?  $default,) {final _that = this;
switch (_that) {
case _CatalogFilterOptionDto() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.image,_that.colorBackground,_that.colorText,_that.city);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogFilterOptionDto implements CatalogFilterOptionDto {
  const _CatalogFilterOptionDto({this.id, this.name, this.slug, this.image, @JsonKey(name: 'colorBackground') this.colorBackground, @JsonKey(name: 'colorText') this.colorText, this.city});
  factory _CatalogFilterOptionDto.fromJson(Map<String, dynamic> json) => _$CatalogFilterOptionDtoFromJson(json);

@override final  int? id;
@override final  String? name;
@override final  String? slug;
@override final  String? image;
@override@JsonKey(name: 'colorBackground') final  String? colorBackground;
@override@JsonKey(name: 'colorText') final  String? colorText;
@override final  String? city;

/// Create a copy of CatalogFilterOptionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogFilterOptionDtoCopyWith<_CatalogFilterOptionDto> get copyWith => __$CatalogFilterOptionDtoCopyWithImpl<_CatalogFilterOptionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogFilterOptionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogFilterOptionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.image, image) || other.image == image)&&(identical(other.colorBackground, colorBackground) || other.colorBackground == colorBackground)&&(identical(other.colorText, colorText) || other.colorText == colorText)&&(identical(other.city, city) || other.city == city));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,slug,image,colorBackground,colorText,city);
}

@override
String toString() {
    return 'CatalogFilterOptionDto(id: $id, name: $name, slug: $slug, image: $image, colorBackground: $colorBackground, colorText: $colorText, city: $city)';
}


}

/// @nodoc
abstract mixin class _$CatalogFilterOptionDtoCopyWith<$Res> implements $CatalogFilterOptionDtoCopyWith<$Res> {
  factory _$CatalogFilterOptionDtoCopyWith(_CatalogFilterOptionDto value, $Res Function(_CatalogFilterOptionDto) _then) = __$CatalogFilterOptionDtoCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? name, String? slug, String? image,@JsonKey(name: 'colorBackground') String? colorBackground,@JsonKey(name: 'colorText') String? colorText, String? city
});




}
/// @nodoc
class __$CatalogFilterOptionDtoCopyWithImpl<$Res>
    implements _$CatalogFilterOptionDtoCopyWith<$Res> {
  __$CatalogFilterOptionDtoCopyWithImpl(this._self, this._then);

  final _CatalogFilterOptionDto _self;
  final $Res Function(_CatalogFilterOptionDto) _then;

/// Create a copy of CatalogFilterOptionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,Object? image = freezed,Object? colorBackground = freezed,Object? colorText = freezed,Object? city = freezed,}) {
  return _then(_CatalogFilterOptionDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,colorBackground: freezed == colorBackground ? _self.colorBackground : colorBackground // ignore: cast_nullable_to_non_nullable
as String?,colorText: freezed == colorText ? _self.colorText : colorText // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CatalogAttributeFilterDto {

 int? get id; String? get name; String? get slug;@JsonKey(fromJson: _filterFlagFromJson) bool? get filter; List<CatalogAttributeVariantDto> get variants;
/// Create a copy of CatalogAttributeFilterDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogAttributeFilterDtoCopyWith<CatalogAttributeFilterDto> get copyWith => _$CatalogAttributeFilterDtoCopyWithImpl<CatalogAttributeFilterDto>(this as CatalogAttributeFilterDto, _$identity);

  /// Serializes this CatalogAttributeFilterDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogAttributeFilterDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogAttributeFilterDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&const DeepCollectionEquality().equals(other.variants, _this.variants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogAttributeFilterDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.slug,_this.filter,const DeepCollectionEquality().hash(_this.variants));
}

@override
String toString() {
  final _this = this as CatalogAttributeFilterDto;
  return 'CatalogAttributeFilterDto(id: ${_this.id}, name: ${_this.name}, slug: ${_this.slug}, filter: ${_this.filter}, variants: ${_this.variants})';
}


}

/// @nodoc
abstract mixin class $CatalogAttributeFilterDtoCopyWith<$Res>  {
  factory $CatalogAttributeFilterDtoCopyWith(CatalogAttributeFilterDto value, $Res Function(CatalogAttributeFilterDto) _then) = _$CatalogAttributeFilterDtoCopyWithImpl;
@useResult
$Res call({
 int? id, String? name, String? slug,@JsonKey(fromJson: _filterFlagFromJson) bool? filter, List<CatalogAttributeVariantDto> variants
});




}
/// @nodoc
class _$CatalogAttributeFilterDtoCopyWithImpl<$Res>
    implements $CatalogAttributeFilterDtoCopyWith<$Res> {
  _$CatalogAttributeFilterDtoCopyWithImpl(this._self, this._then);

  final CatalogAttributeFilterDto _self;
  final $Res Function(CatalogAttributeFilterDto) _then;

/// Create a copy of CatalogAttributeFilterDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,Object? filter = freezed,Object? variants = null,}) {
  return _then(CatalogAttributeFilterDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as bool?,variants: null == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<CatalogAttributeVariantDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogAttributeFilterDto].
extension CatalogAttributeFilterDtoPatterns on CatalogAttributeFilterDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogAttributeFilterDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogAttributeFilterDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogAttributeFilterDto value)  $default,){
final _that = this;
switch (_that) {
case _CatalogAttributeFilterDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogAttributeFilterDto value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogAttributeFilterDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? name,  String? slug, @JsonKey(fromJson: _filterFlagFromJson)  bool? filter,  List<CatalogAttributeVariantDto> variants)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogAttributeFilterDto() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.filter,_that.variants);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? name,  String? slug, @JsonKey(fromJson: _filterFlagFromJson)  bool? filter,  List<CatalogAttributeVariantDto> variants)  $default,) {final _that = this;
switch (_that) {
case _CatalogAttributeFilterDto():
return $default(_that.id,_that.name,_that.slug,_that.filter,_that.variants);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? name,  String? slug, @JsonKey(fromJson: _filterFlagFromJson)  bool? filter,  List<CatalogAttributeVariantDto> variants)?  $default,) {final _that = this;
switch (_that) {
case _CatalogAttributeFilterDto() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.filter,_that.variants);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogAttributeFilterDto implements CatalogAttributeFilterDto {
  const _CatalogAttributeFilterDto({this.id, this.name, this.slug, @JsonKey(fromJson: _filterFlagFromJson) this.filter,  List<CatalogAttributeVariantDto> variants = const []}): _variants = variants;
  factory _CatalogAttributeFilterDto.fromJson(Map<String, dynamic> json) => _$CatalogAttributeFilterDtoFromJson(json);

@override final  int? id;
@override final  String? name;
@override final  String? slug;
@override@JsonKey(fromJson: _filterFlagFromJson) final  bool? filter;
 final  List<CatalogAttributeVariantDto> _variants;
@override@JsonKey() List<CatalogAttributeVariantDto> get variants {
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_variants);
}


/// Create a copy of CatalogAttributeFilterDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogAttributeFilterDtoCopyWith<_CatalogAttributeFilterDto> get copyWith => __$CatalogAttributeFilterDtoCopyWithImpl<_CatalogAttributeFilterDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogAttributeFilterDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogAttributeFilterDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.filter, filter) || other.filter == filter)&&const DeepCollectionEquality().equals(other.variants, _variants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,slug,filter,const DeepCollectionEquality().hash(_variants));
}

@override
String toString() {
    return 'CatalogAttributeFilterDto(id: $id, name: $name, slug: $slug, filter: $filter, variants: $variants)';
}


}

/// @nodoc
abstract mixin class _$CatalogAttributeFilterDtoCopyWith<$Res> implements $CatalogAttributeFilterDtoCopyWith<$Res> {
  factory _$CatalogAttributeFilterDtoCopyWith(_CatalogAttributeFilterDto value, $Res Function(_CatalogAttributeFilterDto) _then) = __$CatalogAttributeFilterDtoCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? name, String? slug,@JsonKey(fromJson: _filterFlagFromJson) bool? filter, List<CatalogAttributeVariantDto> variants
});




}
/// @nodoc
class __$CatalogAttributeFilterDtoCopyWithImpl<$Res>
    implements _$CatalogAttributeFilterDtoCopyWith<$Res> {
  __$CatalogAttributeFilterDtoCopyWithImpl(this._self, this._then);

  final _CatalogAttributeFilterDto _self;
  final $Res Function(_CatalogAttributeFilterDto) _then;

/// Create a copy of CatalogAttributeFilterDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? slug = freezed,Object? filter = freezed,Object? variants = null,}) {
  return _then(_CatalogAttributeFilterDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as bool?,variants: null == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<CatalogAttributeVariantDto>,
  ));
}


}


/// @nodoc
mixin _$CatalogAttributeVariantDto {

 int? get id; String? get name;
/// Create a copy of CatalogAttributeVariantDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogAttributeVariantDtoCopyWith<CatalogAttributeVariantDto> get copyWith => _$CatalogAttributeVariantDtoCopyWithImpl<CatalogAttributeVariantDto>(this as CatalogAttributeVariantDto, _$identity);

  /// Serializes this CatalogAttributeVariantDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogAttributeVariantDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogAttributeVariantDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogAttributeVariantDto;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as CatalogAttributeVariantDto;
  return 'CatalogAttributeVariantDto(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $CatalogAttributeVariantDtoCopyWith<$Res>  {
  factory $CatalogAttributeVariantDtoCopyWith(CatalogAttributeVariantDto value, $Res Function(CatalogAttributeVariantDto) _then) = _$CatalogAttributeVariantDtoCopyWithImpl;
@useResult
$Res call({
 int? id, String? name
});




}
/// @nodoc
class _$CatalogAttributeVariantDtoCopyWithImpl<$Res>
    implements $CatalogAttributeVariantDtoCopyWith<$Res> {
  _$CatalogAttributeVariantDtoCopyWithImpl(this._self, this._then);

  final CatalogAttributeVariantDto _self;
  final $Res Function(CatalogAttributeVariantDto) _then;

/// Create a copy of CatalogAttributeVariantDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(CatalogAttributeVariantDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogAttributeVariantDto].
extension CatalogAttributeVariantDtoPatterns on CatalogAttributeVariantDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogAttributeVariantDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogAttributeVariantDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogAttributeVariantDto value)  $default,){
final _that = this;
switch (_that) {
case _CatalogAttributeVariantDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogAttributeVariantDto value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogAttributeVariantDto() when $default != null:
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
case _CatalogAttributeVariantDto() when $default != null:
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
case _CatalogAttributeVariantDto():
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
case _CatalogAttributeVariantDto() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogAttributeVariantDto implements CatalogAttributeVariantDto {
  const _CatalogAttributeVariantDto({this.id, this.name});
  factory _CatalogAttributeVariantDto.fromJson(Map<String, dynamic> json) => _$CatalogAttributeVariantDtoFromJson(json);

@override final  int? id;
@override final  String? name;

/// Create a copy of CatalogAttributeVariantDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogAttributeVariantDtoCopyWith<_CatalogAttributeVariantDto> get copyWith => __$CatalogAttributeVariantDtoCopyWithImpl<_CatalogAttributeVariantDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogAttributeVariantDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogAttributeVariantDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'CatalogAttributeVariantDto(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$CatalogAttributeVariantDtoCopyWith<$Res> implements $CatalogAttributeVariantDtoCopyWith<$Res> {
  factory _$CatalogAttributeVariantDtoCopyWith(_CatalogAttributeVariantDto value, $Res Function(_CatalogAttributeVariantDto) _then) = __$CatalogAttributeVariantDtoCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? name
});




}
/// @nodoc
class __$CatalogAttributeVariantDtoCopyWithImpl<$Res>
    implements _$CatalogAttributeVariantDtoCopyWith<$Res> {
  __$CatalogAttributeVariantDtoCopyWithImpl(this._self, this._then);

  final _CatalogAttributeVariantDto _self;
  final $Res Function(_CatalogAttributeVariantDto) _then;

/// Create a copy of CatalogAttributeVariantDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,}) {
  return _then(_CatalogAttributeVariantDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CatalogPaginationDto {

@JsonKey(name: 'current_page') int? get currentPage;@JsonKey(name: 'last_page') int? get lastPage;@JsonKey(name: 'per_page') int? get perPage; int? get total;
/// Create a copy of CatalogPaginationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogPaginationDtoCopyWith<CatalogPaginationDto> get copyWith => _$CatalogPaginationDtoCopyWithImpl<CatalogPaginationDto>(this as CatalogPaginationDto, _$identity);

  /// Serializes this CatalogPaginationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogPaginationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogPaginationDto&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.lastPage, _this.lastPage) || other.lastPage == _this.lastPage)&&(identical(other.perPage, _this.perPage) || other.perPage == _this.perPage)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogPaginationDto;
  return Object.hash(runtimeType,_this.currentPage,_this.lastPage,_this.perPage,_this.total);
}

@override
String toString() {
  final _this = this as CatalogPaginationDto;
  return 'CatalogPaginationDto(currentPage: ${_this.currentPage}, lastPage: ${_this.lastPage}, perPage: ${_this.perPage}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $CatalogPaginationDtoCopyWith<$Res>  {
  factory $CatalogPaginationDtoCopyWith(CatalogPaginationDto value, $Res Function(CatalogPaginationDto) _then) = _$CatalogPaginationDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'current_page') int? currentPage,@JsonKey(name: 'last_page') int? lastPage,@JsonKey(name: 'per_page') int? perPage, int? total
});




}
/// @nodoc
class _$CatalogPaginationDtoCopyWithImpl<$Res>
    implements $CatalogPaginationDtoCopyWith<$Res> {
  _$CatalogPaginationDtoCopyWithImpl(this._self, this._then);

  final CatalogPaginationDto _self;
  final $Res Function(CatalogPaginationDto) _then;

/// Create a copy of CatalogPaginationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentPage = freezed,Object? lastPage = freezed,Object? perPage = freezed,Object? total = freezed,}) {
  return _then(CatalogPaginationDto(
currentPage: freezed == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int?,lastPage: freezed == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int?,perPage: freezed == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogPaginationDto].
extension CatalogPaginationDtoPatterns on CatalogPaginationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogPaginationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogPaginationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogPaginationDto value)  $default,){
final _that = this;
switch (_that) {
case _CatalogPaginationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogPaginationDto value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogPaginationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_page')  int? currentPage, @JsonKey(name: 'last_page')  int? lastPage, @JsonKey(name: 'per_page')  int? perPage,  int? total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogPaginationDto() when $default != null:
return $default(_that.currentPage,_that.lastPage,_that.perPage,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_page')  int? currentPage, @JsonKey(name: 'last_page')  int? lastPage, @JsonKey(name: 'per_page')  int? perPage,  int? total)  $default,) {final _that = this;
switch (_that) {
case _CatalogPaginationDto():
return $default(_that.currentPage,_that.lastPage,_that.perPage,_that.total);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'current_page')  int? currentPage, @JsonKey(name: 'last_page')  int? lastPage, @JsonKey(name: 'per_page')  int? perPage,  int? total)?  $default,) {final _that = this;
switch (_that) {
case _CatalogPaginationDto() when $default != null:
return $default(_that.currentPage,_that.lastPage,_that.perPage,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogPaginationDto implements CatalogPaginationDto {
  const _CatalogPaginationDto({@JsonKey(name: 'current_page') this.currentPage, @JsonKey(name: 'last_page') this.lastPage, @JsonKey(name: 'per_page') this.perPage, this.total});
  factory _CatalogPaginationDto.fromJson(Map<String, dynamic> json) => _$CatalogPaginationDtoFromJson(json);

@override@JsonKey(name: 'current_page') final  int? currentPage;
@override@JsonKey(name: 'last_page') final  int? lastPage;
@override@JsonKey(name: 'per_page') final  int? perPage;
@override final  int? total;

/// Create a copy of CatalogPaginationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogPaginationDtoCopyWith<_CatalogPaginationDto> get copyWith => __$CatalogPaginationDtoCopyWithImpl<_CatalogPaginationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogPaginationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogPaginationDto&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,currentPage,lastPage,perPage,total);
}

@override
String toString() {
    return 'CatalogPaginationDto(currentPage: $currentPage, lastPage: $lastPage, perPage: $perPage, total: $total)';
}


}

/// @nodoc
abstract mixin class _$CatalogPaginationDtoCopyWith<$Res> implements $CatalogPaginationDtoCopyWith<$Res> {
  factory _$CatalogPaginationDtoCopyWith(_CatalogPaginationDto value, $Res Function(_CatalogPaginationDto) _then) = __$CatalogPaginationDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'current_page') int? currentPage,@JsonKey(name: 'last_page') int? lastPage,@JsonKey(name: 'per_page') int? perPage, int? total
});




}
/// @nodoc
class __$CatalogPaginationDtoCopyWithImpl<$Res>
    implements _$CatalogPaginationDtoCopyWith<$Res> {
  __$CatalogPaginationDtoCopyWithImpl(this._self, this._then);

  final _CatalogPaginationDto _self;
  final $Res Function(_CatalogPaginationDto) _then;

/// Create a copy of CatalogPaginationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentPage = freezed,Object? lastPage = freezed,Object? perPage = freezed,Object? total = freezed,}) {
  return _then(_CatalogPaginationDto(
currentPage: freezed == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int?,lastPage: freezed == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int?,perPage: freezed == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
