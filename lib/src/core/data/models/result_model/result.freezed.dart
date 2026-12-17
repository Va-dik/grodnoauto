// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Result<T> {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Result<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Result<$T>()';
}


}

/// @nodoc
class $ResultCopyWith<T,$Res>  {
$ResultCopyWith(Result<T> _, $Res Function(Result<T>) __);
}


/// Adds pattern-matching-related methods to [Result].
extension ResultPatterns<T> on Result<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _SuccessResult<T> value)?  success,TResult Function( _FailureResult<T> value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SuccessResult() when success != null:
return success(_that);case _FailureResult() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _SuccessResult<T> value)  success,required TResult Function( _FailureResult<T> value)  failure,}){
final _that = this;
switch (_that) {
case _SuccessResult():
return success(_that);case _FailureResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _SuccessResult<T> value)?  success,TResult? Function( _FailureResult<T> value)?  failure,}){
final _that = this;
switch (_that) {
case _SuccessResult() when success != null:
return success(_that);case _FailureResult() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( T data)?  success,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SuccessResult() when success != null:
return success(_that.data);case _FailureResult() when failure != null:
return failure(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( T data)  success,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case _SuccessResult():
return success(_that.data);case _FailureResult():
return failure(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( T data)?  success,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case _SuccessResult() when success != null:
return success(_that.data);case _FailureResult() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _SuccessResult<T> implements Result<T> {
  const _SuccessResult({required this.data});
  

 final  T data;

/// Create a copy of Result
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessResultCopyWith<T, _SuccessResult<T>> get copyWith => __$SuccessResultCopyWithImpl<T, _SuccessResult<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuccessResult<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(data));
}

@override
String toString() {
    return 'Result<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class _$SuccessResultCopyWith<T,$Res> implements $ResultCopyWith<T, $Res> {
  factory _$SuccessResultCopyWith(_SuccessResult<T> value, $Res Function(_SuccessResult<T>) _then) = __$SuccessResultCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class __$SuccessResultCopyWithImpl<T,$Res>
    implements _$SuccessResultCopyWith<T, $Res> {
  __$SuccessResultCopyWithImpl(this._self, this._then);

  final _SuccessResult<T> _self;
  final $Res Function(_SuccessResult<T>) _then;

/// Create a copy of Result
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(_SuccessResult<T>(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class _FailureResult<T> implements Result<T> {
  const _FailureResult({required this.message});
  

 final  String message;

/// Create a copy of Result
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailureResultCopyWith<T, _FailureResult<T>> get copyWith => __$FailureResultCopyWithImpl<T, _FailureResult<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FailureResult<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'Result<$T>.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class _$FailureResultCopyWith<T,$Res> implements $ResultCopyWith<T, $Res> {
  factory _$FailureResultCopyWith(_FailureResult<T> value, $Res Function(_FailureResult<T>) _then) = __$FailureResultCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$FailureResultCopyWithImpl<T,$Res>
    implements _$FailureResultCopyWith<T, $Res> {
  __$FailureResultCopyWithImpl(this._self, this._then);

  final _FailureResult<T> _self;
  final $Res Function(_FailureResult<T>) _then;

/// Create a copy of Result
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_FailureResult<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
