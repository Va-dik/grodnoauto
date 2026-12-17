// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'services_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ServicesEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ServicesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ServicesEvent()';
}


}

/// @nodoc
class $ServicesEventCopyWith<$Res>  {
$ServicesEventCopyWith(ServicesEvent _, $Res Function(ServicesEvent) __);
}


/// Adds pattern-matching-related methods to [ServicesEvent].
extension ServicesEventPatterns on ServicesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _ServicesLoad value)?  load,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServicesLoad() when load != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _ServicesLoad value)  load,}){
final _that = this;
switch (_that) {
case _ServicesLoad():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _ServicesLoad value)?  load,}){
final _that = this;
switch (_that) {
case _ServicesLoad() when load != null:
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
case _ServicesLoad() when load != null:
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
case _ServicesLoad():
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
case _ServicesLoad() when load != null:
return load();case _:
  return null;

}
}

}

/// @nodoc


class _ServicesLoad implements ServicesEvent {
  const _ServicesLoad();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServicesLoad);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ServicesEvent.load()';
}


}




/// @nodoc
mixin _$ServicesState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ServicesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ServicesState()';
}


}

/// @nodoc
class $ServicesStateCopyWith<$Res>  {
$ServicesStateCopyWith(ServicesState _, $Res Function(ServicesState) __);
}


/// Adds pattern-matching-related methods to [ServicesState].
extension ServicesStatePatterns on ServicesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _ServicesInitial value)?  initial,TResult Function( _ServicesLoading value)?  loading,TResult Function( _ServicesReady value)?  ready,TResult Function( _ServicesError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServicesInitial() when initial != null:
return initial(_that);case _ServicesLoading() when loading != null:
return loading(_that);case _ServicesReady() when ready != null:
return ready(_that);case _ServicesError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _ServicesInitial value)  initial,required TResult Function( _ServicesLoading value)  loading,required TResult Function( _ServicesReady value)  ready,required TResult Function( _ServicesError value)  error,}){
final _that = this;
switch (_that) {
case _ServicesInitial():
return initial(_that);case _ServicesLoading():
return loading(_that);case _ServicesReady():
return ready(_that);case _ServicesError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _ServicesInitial value)?  initial,TResult? Function( _ServicesLoading value)?  loading,TResult? Function( _ServicesReady value)?  ready,TResult? Function( _ServicesError value)?  error,}){
final _that = this;
switch (_that) {
case _ServicesInitial() when initial != null:
return initial(_that);case _ServicesLoading() when loading != null:
return loading(_that);case _ServicesReady() when ready != null:
return ready(_that);case _ServicesError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<ServiceCenterModel> services)?  ready,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServicesInitial() when initial != null:
return initial();case _ServicesLoading() when loading != null:
return loading();case _ServicesReady() when ready != null:
return ready(_that.services);case _ServicesError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<ServiceCenterModel> services)  ready,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _ServicesInitial():
return initial();case _ServicesLoading():
return loading();case _ServicesReady():
return ready(_that.services);case _ServicesError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<ServiceCenterModel> services)?  ready,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _ServicesInitial() when initial != null:
return initial();case _ServicesLoading() when loading != null:
return loading();case _ServicesReady() when ready != null:
return ready(_that.services);case _ServicesError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _ServicesInitial implements ServicesState {
  const _ServicesInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServicesInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ServicesState.initial()';
}


}




/// @nodoc


class _ServicesLoading implements ServicesState {
  const _ServicesLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServicesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ServicesState.loading()';
}


}




/// @nodoc


class _ServicesReady implements ServicesState {
  const _ServicesReady( List<ServiceCenterModel> services): _services = services;
  

 final  List<ServiceCenterModel> _services;
 List<ServiceCenterModel> get services {
  if (_services is EqualUnmodifiableListView) return _services;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_services);
}


/// Create a copy of ServicesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServicesReadyCopyWith<_ServicesReady> get copyWith => __$ServicesReadyCopyWithImpl<_ServicesReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServicesReady&&const DeepCollectionEquality().equals(other.services, _services));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_services));
}

@override
String toString() {
    return 'ServicesState.ready(services: $services)';
}


}

/// @nodoc
abstract mixin class _$ServicesReadyCopyWith<$Res> implements $ServicesStateCopyWith<$Res> {
  factory _$ServicesReadyCopyWith(_ServicesReady value, $Res Function(_ServicesReady) _then) = __$ServicesReadyCopyWithImpl;
@useResult
$Res call({
 List<ServiceCenterModel> services
});




}
/// @nodoc
class __$ServicesReadyCopyWithImpl<$Res>
    implements _$ServicesReadyCopyWith<$Res> {
  __$ServicesReadyCopyWithImpl(this._self, this._then);

  final _ServicesReady _self;
  final $Res Function(_ServicesReady) _then;

/// Create a copy of ServicesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? services = null,}) {
  return _then(_ServicesReady(
null == services ? _self._services : services // ignore: cast_nullable_to_non_nullable
as List<ServiceCenterModel>,
  ));
}


}

/// @nodoc


class _ServicesError implements ServicesState {
  const _ServicesError(this.message);
  

 final  String message;

/// Create a copy of ServicesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServicesErrorCopyWith<_ServicesError> get copyWith => __$ServicesErrorCopyWithImpl<_ServicesError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServicesError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'ServicesState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ServicesErrorCopyWith<$Res> implements $ServicesStateCopyWith<$Res> {
  factory _$ServicesErrorCopyWith(_ServicesError value, $Res Function(_ServicesError) _then) = __$ServicesErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ServicesErrorCopyWithImpl<$Res>
    implements _$ServicesErrorCopyWith<$Res> {
  __$ServicesErrorCopyWithImpl(this._self, this._then);

  final _ServicesError _self;
  final $Res Function(_ServicesError) _then;

/// Create a copy of ServicesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ServicesError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
