// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_order_comment_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddOrderCommentInput {

 int get ticketId; String get message;
/// Create a copy of AddOrderCommentInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddOrderCommentInputCopyWith<AddOrderCommentInput> get copyWith => _$AddOrderCommentInputCopyWithImpl<AddOrderCommentInput>(this as AddOrderCommentInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AddOrderCommentInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddOrderCommentInput&&(identical(other.ticketId, _this.ticketId) || other.ticketId == _this.ticketId)&&(identical(other.message, _this.message) || other.message == _this.message));
}


@override
int get hashCode {
  final _this = this as AddOrderCommentInput;
  return Object.hash(runtimeType,_this.ticketId,_this.message);
}

@override
String toString() {
  final _this = this as AddOrderCommentInput;
  return 'AddOrderCommentInput(ticketId: ${_this.ticketId}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $AddOrderCommentInputCopyWith<$Res>  {
  factory $AddOrderCommentInputCopyWith(AddOrderCommentInput value, $Res Function(AddOrderCommentInput) _then) = _$AddOrderCommentInputCopyWithImpl;
@useResult
$Res call({
 int ticketId, String message
});




}
/// @nodoc
class _$AddOrderCommentInputCopyWithImpl<$Res>
    implements $AddOrderCommentInputCopyWith<$Res> {
  _$AddOrderCommentInputCopyWithImpl(this._self, this._then);

  final AddOrderCommentInput _self;
  final $Res Function(AddOrderCommentInput) _then;

/// Create a copy of AddOrderCommentInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ticketId = null,Object? message = null,}) {
  return _then(AddOrderCommentInput(
ticketId: null == ticketId ? _self.ticketId : ticketId // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AddOrderCommentInput].
extension AddOrderCommentInputPatterns on AddOrderCommentInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddOrderCommentInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddOrderCommentInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddOrderCommentInput value)  $default,){
final _that = this;
switch (_that) {
case _AddOrderCommentInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddOrderCommentInput value)?  $default,){
final _that = this;
switch (_that) {
case _AddOrderCommentInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int ticketId,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddOrderCommentInput() when $default != null:
return $default(_that.ticketId,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int ticketId,  String message)  $default,) {final _that = this;
switch (_that) {
case _AddOrderCommentInput():
return $default(_that.ticketId,_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int ticketId,  String message)?  $default,) {final _that = this;
switch (_that) {
case _AddOrderCommentInput() when $default != null:
return $default(_that.ticketId,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _AddOrderCommentInput implements AddOrderCommentInput {
  const _AddOrderCommentInput({required this.ticketId, required this.message});
  

@override final  int ticketId;
@override final  String message;

/// Create a copy of AddOrderCommentInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddOrderCommentInputCopyWith<_AddOrderCommentInput> get copyWith => __$AddOrderCommentInputCopyWithImpl<_AddOrderCommentInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddOrderCommentInput&&(identical(other.ticketId, ticketId) || other.ticketId == ticketId)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ticketId,message);
}

@override
String toString() {
    return 'AddOrderCommentInput(ticketId: $ticketId, message: $message)';
}


}

/// @nodoc
abstract mixin class _$AddOrderCommentInputCopyWith<$Res> implements $AddOrderCommentInputCopyWith<$Res> {
  factory _$AddOrderCommentInputCopyWith(_AddOrderCommentInput value, $Res Function(_AddOrderCommentInput) _then) = __$AddOrderCommentInputCopyWithImpl;
@override @useResult
$Res call({
 int ticketId, String message
});




}
/// @nodoc
class __$AddOrderCommentInputCopyWithImpl<$Res>
    implements _$AddOrderCommentInputCopyWith<$Res> {
  __$AddOrderCommentInputCopyWithImpl(this._self, this._then);

  final _AddOrderCommentInput _self;
  final $Res Function(_AddOrderCommentInput) _then;

/// Create a copy of AddOrderCommentInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ticketId = null,Object? message = null,}) {
  return _then(_AddOrderCommentInput(
ticketId: null == ticketId ? _self.ticketId : ticketId // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
