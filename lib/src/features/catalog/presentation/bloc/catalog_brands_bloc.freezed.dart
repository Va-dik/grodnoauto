// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_brands_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CatalogBrandsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogBrandsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogBrandsEvent()';
}


}

/// @nodoc
class $CatalogBrandsEventCopyWith<$Res>  {
$CatalogBrandsEventCopyWith(CatalogBrandsEvent _, $Res Function(CatalogBrandsEvent) __);
}


/// Adds pattern-matching-related methods to [CatalogBrandsEvent].
extension CatalogBrandsEventPatterns on CatalogBrandsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CatalogBrandsLoad value)?  load,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogBrandsLoad() when load != null:
return load(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CatalogBrandsLoad value)  load,}){
final _that = this;
switch (_that) {
case _CatalogBrandsLoad():
return load(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CatalogBrandsLoad value)?  load,}){
final _that = this;
switch (_that) {
case _CatalogBrandsLoad() when load != null:
return load(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  load,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogBrandsLoad() when load != null:
return load();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  load,}) {final _that = this;
switch (_that) {
case _CatalogBrandsLoad():
return load();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  load,}) {final _that = this;
switch (_that) {
case _CatalogBrandsLoad() when load != null:
return load();case _:
  return null;

}
}

}

/// @nodoc


class _CatalogBrandsLoad implements CatalogBrandsEvent {
  const _CatalogBrandsLoad();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogBrandsLoad);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogBrandsEvent.load()';
}


}




/// @nodoc
mixin _$CatalogBrandsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogBrandsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogBrandsState()';
}


}

/// @nodoc
class $CatalogBrandsStateCopyWith<$Res>  {
$CatalogBrandsStateCopyWith(CatalogBrandsState _, $Res Function(CatalogBrandsState) __);
}


/// Adds pattern-matching-related methods to [CatalogBrandsState].
extension CatalogBrandsStatePatterns on CatalogBrandsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CatalogBrandsInitial value)?  initial,TResult Function( _CatalogBrandsLoading value)?  loading,TResult Function( _CatalogBrandsReady value)?  ready,TResult Function( _CatalogBrandsError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogBrandsInitial() when initial != null:
return initial(_that);case _CatalogBrandsLoading() when loading != null:
return loading(_that);case _CatalogBrandsReady() when ready != null:
return ready(_that);case _CatalogBrandsError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CatalogBrandsInitial value)  initial,required TResult Function( _CatalogBrandsLoading value)  loading,required TResult Function( _CatalogBrandsReady value)  ready,required TResult Function( _CatalogBrandsError value)  error,}){
final _that = this;
switch (_that) {
case _CatalogBrandsInitial():
return initial(_that);case _CatalogBrandsLoading():
return loading(_that);case _CatalogBrandsReady():
return ready(_that);case _CatalogBrandsError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CatalogBrandsInitial value)?  initial,TResult? Function( _CatalogBrandsLoading value)?  loading,TResult? Function( _CatalogBrandsReady value)?  ready,TResult? Function( _CatalogBrandsError value)?  error,}){
final _that = this;
switch (_that) {
case _CatalogBrandsInitial() when initial != null:
return initial(_that);case _CatalogBrandsLoading() when loading != null:
return loading(_that);case _CatalogBrandsReady() when ready != null:
return ready(_that);case _CatalogBrandsError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<CatalogBrand> brands)?  ready,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogBrandsInitial() when initial != null:
return initial();case _CatalogBrandsLoading() when loading != null:
return loading();case _CatalogBrandsReady() when ready != null:
return ready(_that.brands);case _CatalogBrandsError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<CatalogBrand> brands)  ready,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _CatalogBrandsInitial():
return initial();case _CatalogBrandsLoading():
return loading();case _CatalogBrandsReady():
return ready(_that.brands);case _CatalogBrandsError():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<CatalogBrand> brands)?  ready,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _CatalogBrandsInitial() when initial != null:
return initial();case _CatalogBrandsLoading() when loading != null:
return loading();case _CatalogBrandsReady() when ready != null:
return ready(_that.brands);case _CatalogBrandsError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogBrandsInitial implements CatalogBrandsState {
  const _CatalogBrandsInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogBrandsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogBrandsState.initial()';
}


}




/// @nodoc


class _CatalogBrandsLoading implements CatalogBrandsState {
  const _CatalogBrandsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogBrandsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogBrandsState.loading()';
}


}




/// @nodoc


class _CatalogBrandsReady implements CatalogBrandsState {
  const _CatalogBrandsReady( List<CatalogBrand> brands): _brands = brands;
  

 final  List<CatalogBrand> _brands;
 List<CatalogBrand> get brands {
  if (_brands is EqualUnmodifiableListView) return _brands;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_brands);
}


/// Create a copy of CatalogBrandsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogBrandsReadyCopyWith<_CatalogBrandsReady> get copyWith => __$CatalogBrandsReadyCopyWithImpl<_CatalogBrandsReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogBrandsReady&&const DeepCollectionEquality().equals(other.brands, _brands));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_brands));
}

@override
String toString() {
    return 'CatalogBrandsState.ready(brands: $brands)';
}


}

/// @nodoc
abstract mixin class _$CatalogBrandsReadyCopyWith<$Res> implements $CatalogBrandsStateCopyWith<$Res> {
  factory _$CatalogBrandsReadyCopyWith(_CatalogBrandsReady value, $Res Function(_CatalogBrandsReady) _then) = __$CatalogBrandsReadyCopyWithImpl;
@useResult
$Res call({
 List<CatalogBrand> brands
});




}
/// @nodoc
class __$CatalogBrandsReadyCopyWithImpl<$Res>
    implements _$CatalogBrandsReadyCopyWith<$Res> {
  __$CatalogBrandsReadyCopyWithImpl(this._self, this._then);

  final _CatalogBrandsReady _self;
  final $Res Function(_CatalogBrandsReady) _then;

/// Create a copy of CatalogBrandsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? brands = null,}) {
  return _then(_CatalogBrandsReady(
null == brands ? _self._brands : brands // ignore: cast_nullable_to_non_nullable
as List<CatalogBrand>,
  ));
}


}

/// @nodoc


class _CatalogBrandsError implements CatalogBrandsState {
  const _CatalogBrandsError(this.message);
  

 final  String message;

/// Create a copy of CatalogBrandsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogBrandsErrorCopyWith<_CatalogBrandsError> get copyWith => __$CatalogBrandsErrorCopyWithImpl<_CatalogBrandsError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogBrandsError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'CatalogBrandsState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$CatalogBrandsErrorCopyWith<$Res> implements $CatalogBrandsStateCopyWith<$Res> {
  factory _$CatalogBrandsErrorCopyWith(_CatalogBrandsError value, $Res Function(_CatalogBrandsError) _then) = __$CatalogBrandsErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$CatalogBrandsErrorCopyWithImpl<$Res>
    implements _$CatalogBrandsErrorCopyWith<$Res> {
  __$CatalogBrandsErrorCopyWithImpl(this._self, this._then);

  final _CatalogBrandsError _self;
  final $Res Function(_CatalogBrandsError) _then;

/// Create a copy of CatalogBrandsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_CatalogBrandsError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
