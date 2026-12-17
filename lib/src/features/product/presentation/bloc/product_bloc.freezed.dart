// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductEvent {

 String get slug;
/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductEventCopyWith<ProductEvent> get copyWith => _$ProductEventCopyWithImpl<ProductEvent>(this as ProductEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProductEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductEvent&&(identical(other.slug, _this.slug) || other.slug == _this.slug));
}


@override
int get hashCode {
  final _this = this as ProductEvent;
  return Object.hash(runtimeType,_this.slug);
}

@override
String toString() {
  final _this = this as ProductEvent;
  return 'ProductEvent(slug: ${_this.slug})';
}


}

/// @nodoc
abstract mixin class $ProductEventCopyWith<$Res>  {
  factory $ProductEventCopyWith(ProductEvent value, $Res Function(ProductEvent) _then) = _$ProductEventCopyWithImpl;
@useResult
$Res call({
 String slug
});




}
/// @nodoc
class _$ProductEventCopyWithImpl<$Res>
    implements $ProductEventCopyWith<$Res> {
  _$ProductEventCopyWithImpl(this._self, this._then);

  final ProductEvent _self;
  final $Res Function(ProductEvent) _then;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slug = null,}) {
  return _then(_self.copyWith(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductEvent].
extension ProductEventPatterns on ProductEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadProduct value)?  load,TResult Function( _RetryProduct value)?  retry,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadProduct() when load != null:
return load(_that);case _RetryProduct() when retry != null:
return retry(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadProduct value)  load,required TResult Function( _RetryProduct value)  retry,}){
final _that = this;
switch (_that) {
case _LoadProduct():
return load(_that);case _RetryProduct():
return retry(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadProduct value)?  load,TResult? Function( _RetryProduct value)?  retry,}){
final _that = this;
switch (_that) {
case _LoadProduct() when load != null:
return load(_that);case _RetryProduct() when retry != null:
return retry(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String slug)?  load,TResult Function( String slug)?  retry,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadProduct() when load != null:
return load(_that.slug);case _RetryProduct() when retry != null:
return retry(_that.slug);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String slug)  load,required TResult Function( String slug)  retry,}) {final _that = this;
switch (_that) {
case _LoadProduct():
return load(_that.slug);case _RetryProduct():
return retry(_that.slug);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String slug)?  load,TResult? Function( String slug)?  retry,}) {final _that = this;
switch (_that) {
case _LoadProduct() when load != null:
return load(_that.slug);case _RetryProduct() when retry != null:
return retry(_that.slug);case _:
  return null;

}
}

}

/// @nodoc


class _LoadProduct implements ProductEvent {
  const _LoadProduct(this.slug);
  

@override final  String slug;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadProductCopyWith<_LoadProduct> get copyWith => __$LoadProductCopyWithImpl<_LoadProduct>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadProduct&&(identical(other.slug, slug) || other.slug == slug));
}


@override
int get hashCode {
    return Object.hash(runtimeType,slug);
}

@override
String toString() {
    return 'ProductEvent.load(slug: $slug)';
}


}

/// @nodoc
abstract mixin class _$LoadProductCopyWith<$Res> implements $ProductEventCopyWith<$Res> {
  factory _$LoadProductCopyWith(_LoadProduct value, $Res Function(_LoadProduct) _then) = __$LoadProductCopyWithImpl;
@override @useResult
$Res call({
 String slug
});




}
/// @nodoc
class __$LoadProductCopyWithImpl<$Res>
    implements _$LoadProductCopyWith<$Res> {
  __$LoadProductCopyWithImpl(this._self, this._then);

  final _LoadProduct _self;
  final $Res Function(_LoadProduct) _then;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slug = null,}) {
  return _then(_LoadProduct(
null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RetryProduct implements ProductEvent {
  const _RetryProduct(this.slug);
  

@override final  String slug;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RetryProductCopyWith<_RetryProduct> get copyWith => __$RetryProductCopyWithImpl<_RetryProduct>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RetryProduct&&(identical(other.slug, slug) || other.slug == slug));
}


@override
int get hashCode {
    return Object.hash(runtimeType,slug);
}

@override
String toString() {
    return 'ProductEvent.retry(slug: $slug)';
}


}

/// @nodoc
abstract mixin class _$RetryProductCopyWith<$Res> implements $ProductEventCopyWith<$Res> {
  factory _$RetryProductCopyWith(_RetryProduct value, $Res Function(_RetryProduct) _then) = __$RetryProductCopyWithImpl;
@override @useResult
$Res call({
 String slug
});




}
/// @nodoc
class __$RetryProductCopyWithImpl<$Res>
    implements _$RetryProductCopyWith<$Res> {
  __$RetryProductCopyWithImpl(this._self, this._then);

  final _RetryProduct _self;
  final $Res Function(_RetryProduct) _then;

/// Create a copy of ProductEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slug = null,}) {
  return _then(_RetryProduct(
null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ProductState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProductState()';
}


}

/// @nodoc
class $ProductStateCopyWith<$Res>  {
$ProductStateCopyWith(ProductState _, $Res Function(ProductState) __);
}


/// Adds pattern-matching-related methods to [ProductState].
extension ProductStatePatterns on ProductState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _ProductInitial value)?  initial,TResult Function( _ProductLoading value)?  loading,TResult Function( _ProductLoaded value)?  loaded,TResult Function( _ProductFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductInitial() when initial != null:
return initial(_that);case _ProductLoading() when loading != null:
return loading(_that);case _ProductLoaded() when loaded != null:
return loaded(_that);case _ProductFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _ProductInitial value)  initial,required TResult Function( _ProductLoading value)  loading,required TResult Function( _ProductLoaded value)  loaded,required TResult Function( _ProductFailure value)  failure,}){
final _that = this;
switch (_that) {
case _ProductInitial():
return initial(_that);case _ProductLoading():
return loading(_that);case _ProductLoaded():
return loaded(_that);case _ProductFailure():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _ProductInitial value)?  initial,TResult? Function( _ProductLoading value)?  loading,TResult? Function( _ProductLoaded value)?  loaded,TResult? Function( _ProductFailure value)?  failure,}){
final _that = this;
switch (_that) {
case _ProductInitial() when initial != null:
return initial(_that);case _ProductLoading() when loading != null:
return loading(_that);case _ProductLoaded() when loaded != null:
return loaded(_that);case _ProductFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( ProductDetails product,  double? usdExchangeRate)?  loaded,TResult Function( String message,  String slug)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductInitial() when initial != null:
return initial();case _ProductLoading() when loading != null:
return loading();case _ProductLoaded() when loaded != null:
return loaded(_that.product,_that.usdExchangeRate);case _ProductFailure() when failure != null:
return failure(_that.message,_that.slug);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( ProductDetails product,  double? usdExchangeRate)  loaded,required TResult Function( String message,  String slug)  failure,}) {final _that = this;
switch (_that) {
case _ProductInitial():
return initial();case _ProductLoading():
return loading();case _ProductLoaded():
return loaded(_that.product,_that.usdExchangeRate);case _ProductFailure():
return failure(_that.message,_that.slug);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( ProductDetails product,  double? usdExchangeRate)?  loaded,TResult? Function( String message,  String slug)?  failure,}) {final _that = this;
switch (_that) {
case _ProductInitial() when initial != null:
return initial();case _ProductLoading() when loading != null:
return loading();case _ProductLoaded() when loaded != null:
return loaded(_that.product,_that.usdExchangeRate);case _ProductFailure() when failure != null:
return failure(_that.message,_that.slug);case _:
  return null;

}
}

}

/// @nodoc


class _ProductInitial implements ProductState {
  const _ProductInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProductState.initial()';
}


}




/// @nodoc


class _ProductLoading implements ProductState {
  const _ProductLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProductState.loading()';
}


}




/// @nodoc


class _ProductLoaded implements ProductState {
  const _ProductLoaded(this.product, {this.usdExchangeRate});
  

 final  ProductDetails product;
 final  double? usdExchangeRate;

/// Create a copy of ProductState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductLoadedCopyWith<_ProductLoaded> get copyWith => __$ProductLoadedCopyWithImpl<_ProductLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductLoaded&&(identical(other.product, product) || other.product == product)&&(identical(other.usdExchangeRate, usdExchangeRate) || other.usdExchangeRate == usdExchangeRate));
}


@override
int get hashCode {
    return Object.hash(runtimeType,product,usdExchangeRate);
}

@override
String toString() {
    return 'ProductState.loaded(product: $product, usdExchangeRate: $usdExchangeRate)';
}


}

/// @nodoc
abstract mixin class _$ProductLoadedCopyWith<$Res> implements $ProductStateCopyWith<$Res> {
  factory _$ProductLoadedCopyWith(_ProductLoaded value, $Res Function(_ProductLoaded) _then) = __$ProductLoadedCopyWithImpl;
@useResult
$Res call({
 ProductDetails product, double? usdExchangeRate
});


$ProductDetailsCopyWith<$Res> get product;

}
/// @nodoc
class __$ProductLoadedCopyWithImpl<$Res>
    implements _$ProductLoadedCopyWith<$Res> {
  __$ProductLoadedCopyWithImpl(this._self, this._then);

  final _ProductLoaded _self;
  final $Res Function(_ProductLoaded) _then;

/// Create a copy of ProductState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? product = null,Object? usdExchangeRate = freezed,}) {
  return _then(_ProductLoaded(
null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductDetails,usdExchangeRate: freezed == usdExchangeRate ? _self.usdExchangeRate : usdExchangeRate // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of ProductState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductDetailsCopyWith<$Res> get product {
  
  return $ProductDetailsCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}

/// @nodoc


class _ProductFailure implements ProductState {
  const _ProductFailure(this.message, this.slug);
  

 final  String message;
 final  String slug;

/// Create a copy of ProductState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductFailureCopyWith<_ProductFailure> get copyWith => __$ProductFailureCopyWithImpl<_ProductFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductFailure&&(identical(other.message, message) || other.message == message)&&(identical(other.slug, slug) || other.slug == slug));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message,slug);
}

@override
String toString() {
    return 'ProductState.failure(message: $message, slug: $slug)';
}


}

/// @nodoc
abstract mixin class _$ProductFailureCopyWith<$Res> implements $ProductStateCopyWith<$Res> {
  factory _$ProductFailureCopyWith(_ProductFailure value, $Res Function(_ProductFailure) _then) = __$ProductFailureCopyWithImpl;
@useResult
$Res call({
 String message, String slug
});




}
/// @nodoc
class __$ProductFailureCopyWithImpl<$Res>
    implements _$ProductFailureCopyWith<$Res> {
  __$ProductFailureCopyWithImpl(this._self, this._then);

  final _ProductFailure _self;
  final $Res Function(_ProductFailure) _then;

/// Create a copy of ProductState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? slug = null,}) {
  return _then(_ProductFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
