// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_page_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CatalogPageResult {

 List<CatalogProduct> get products; int get currentPage; int get lastPage; CatalogFilterOptions? get filterOptions;
/// Create a copy of CatalogPageResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogPageResultCopyWith<CatalogPageResult> get copyWith => _$CatalogPageResultCopyWithImpl<CatalogPageResult>(this as CatalogPageResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CatalogPageResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogPageResult&&const DeepCollectionEquality().equals(other.products, _this.products)&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.lastPage, _this.lastPage) || other.lastPage == _this.lastPage)&&(identical(other.filterOptions, _this.filterOptions) || other.filterOptions == _this.filterOptions));
}


@override
int get hashCode {
  final _this = this as CatalogPageResult;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.products),_this.currentPage,_this.lastPage,_this.filterOptions);
}

@override
String toString() {
  final _this = this as CatalogPageResult;
  return 'CatalogPageResult(products: ${_this.products}, currentPage: ${_this.currentPage}, lastPage: ${_this.lastPage}, filterOptions: ${_this.filterOptions})';
}


}

/// @nodoc
abstract mixin class $CatalogPageResultCopyWith<$Res>  {
  factory $CatalogPageResultCopyWith(CatalogPageResult value, $Res Function(CatalogPageResult) _then) = _$CatalogPageResultCopyWithImpl;
@useResult
$Res call({
 List<CatalogProduct> products, int currentPage, int lastPage, CatalogFilterOptions? filterOptions
});


$CatalogFilterOptionsCopyWith<$Res>? get filterOptions;

}
/// @nodoc
class _$CatalogPageResultCopyWithImpl<$Res>
    implements $CatalogPageResultCopyWith<$Res> {
  _$CatalogPageResultCopyWithImpl(this._self, this._then);

  final CatalogPageResult _self;
  final $Res Function(CatalogPageResult) _then;

/// Create a copy of CatalogPageResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? products = null,Object? currentPage = null,Object? lastPage = null,Object? filterOptions = freezed,}) {
  return _then(CatalogPageResult(
products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<CatalogProduct>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,filterOptions: freezed == filterOptions ? _self.filterOptions : filterOptions // ignore: cast_nullable_to_non_nullable
as CatalogFilterOptions?,
  ));
}
/// Create a copy of CatalogPageResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogFilterOptionsCopyWith<$Res>? get filterOptions {
    if (_self.filterOptions == null) {
    return null;
  }

  return $CatalogFilterOptionsCopyWith<$Res>(_self.filterOptions!, (value) {
    return _then(_self.copyWith(filterOptions: value));
  });
}
}


/// Adds pattern-matching-related methods to [CatalogPageResult].
extension CatalogPageResultPatterns on CatalogPageResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogPageResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogPageResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogPageResult value)  $default,){
final _that = this;
switch (_that) {
case _CatalogPageResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogPageResult value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogPageResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CatalogProduct> products,  int currentPage,  int lastPage,  CatalogFilterOptions? filterOptions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogPageResult() when $default != null:
return $default(_that.products,_that.currentPage,_that.lastPage,_that.filterOptions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CatalogProduct> products,  int currentPage,  int lastPage,  CatalogFilterOptions? filterOptions)  $default,) {final _that = this;
switch (_that) {
case _CatalogPageResult():
return $default(_that.products,_that.currentPage,_that.lastPage,_that.filterOptions);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CatalogProduct> products,  int currentPage,  int lastPage,  CatalogFilterOptions? filterOptions)?  $default,) {final _that = this;
switch (_that) {
case _CatalogPageResult() when $default != null:
return $default(_that.products,_that.currentPage,_that.lastPage,_that.filterOptions);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogPageResult implements CatalogPageResult {
  const _CatalogPageResult({required  List<CatalogProduct> products, required this.currentPage, required this.lastPage, this.filterOptions}): _products = products;
  

 final  List<CatalogProduct> _products;
@override List<CatalogProduct> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

@override final  int currentPage;
@override final  int lastPage;
@override final  CatalogFilterOptions? filterOptions;

/// Create a copy of CatalogPageResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogPageResultCopyWith<_CatalogPageResult> get copyWith => __$CatalogPageResultCopyWithImpl<_CatalogPageResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogPageResult&&const DeepCollectionEquality().equals(other.products, _products)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage)&&(identical(other.filterOptions, filterOptions) || other.filterOptions == filterOptions));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_products),currentPage,lastPage,filterOptions);
}

@override
String toString() {
    return 'CatalogPageResult(products: $products, currentPage: $currentPage, lastPage: $lastPage, filterOptions: $filterOptions)';
}


}

/// @nodoc
abstract mixin class _$CatalogPageResultCopyWith<$Res> implements $CatalogPageResultCopyWith<$Res> {
  factory _$CatalogPageResultCopyWith(_CatalogPageResult value, $Res Function(_CatalogPageResult) _then) = __$CatalogPageResultCopyWithImpl;
@override @useResult
$Res call({
 List<CatalogProduct> products, int currentPage, int lastPage, CatalogFilterOptions? filterOptions
});


@override $CatalogFilterOptionsCopyWith<$Res>? get filterOptions;

}
/// @nodoc
class __$CatalogPageResultCopyWithImpl<$Res>
    implements _$CatalogPageResultCopyWith<$Res> {
  __$CatalogPageResultCopyWithImpl(this._self, this._then);

  final _CatalogPageResult _self;
  final $Res Function(_CatalogPageResult) _then;

/// Create a copy of CatalogPageResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? products = null,Object? currentPage = null,Object? lastPage = null,Object? filterOptions = freezed,}) {
  return _then(_CatalogPageResult(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<CatalogProduct>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,lastPage: null == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int,filterOptions: freezed == filterOptions ? _self.filterOptions : filterOptions // ignore: cast_nullable_to_non_nullable
as CatalogFilterOptions?,
  ));
}

/// Create a copy of CatalogPageResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogFilterOptionsCopyWith<$Res>? get filterOptions {
    if (_self.filterOptions == null) {
    return null;
  }

  return $CatalogFilterOptionsCopyWith<$Res>(_self.filterOptions!, (value) {
    return _then(_self.copyWith(filterOptions: value));
  });
}
}

// dart format on
